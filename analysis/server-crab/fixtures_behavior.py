"""Six complete original decoded CCrab wrapper bodies, external calls mocked.
No target DLL execution or whole-game equivalence. FP: nearest, masked exceptions.
The constant-false helper is interpreted at each native direct call, never toggled.
"""
from pathlib import Path
import hashlib
import importlib.util
import itertools
import json
import re

P = Path(__file__).resolve().parent
VM_PATH = P.parent / 'server-customdecal-senders/native_vm.py'
VM_SHA = '7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest() == VM_SHA
spec = importlib.util.spec_from_file_location('crab_behavior_vm', VM_PATH)
n = importlib.util.module_from_spec(spec); spec.loader.exec_module(n)
ENTRIES = [0x1002a940, 0x1002a9a0, 0x1002ad50, 0x1002ad60, 0x1002aed0, 0x1002af30]
for entry in ENTRIES:
    body = {}
    for line in (P / f'{entry:08x}.asm').read_text().splitlines():
        parts = line.split('\t')
        if len(parts) >= 3 and re.fullmatch('[0-9a-f]{8}:', parts[0]):
            body[int(parts[0][:-1], 16)] = ' '.join(parts[2].split())
    order = sorted(body)
    n.ins.update(body); n.nextpc.update(zip(order, order[1:]+[order[-1]+1]))
ENDS = {pc for pc, text in n.ins.items() if text.startswith('ret')} | {0x100c0430}
TABLES = {0x1021209c:[0x101ac3c0,0x101ac3dc], 0x102120a4:[0x101ac3f8,0x101ac414,0x101ac430], 0x102120b0:[0x101ac44c,0x101ac464]}

class VM(n.VM):
    M,V,G,VT,AV,AE,AP,AT,OE,OP,OT = [0x20000,0x21000,0x22000,0x23000,0x40000,0x41000,0x42000,0x43000,0x44000,0x45000,0x46000]
    def __init__(self):
        super().__init__(); self.r['ecx'] = self.M
        self.events = []; self.hook = None; self.isplayer = True
        self.offset_result = 0; self.corpse_health = 2.5; self.random = []
        for at,x in [(self.M,self.VT),(self.M+4,self.V),(0x10223188,self.G),(self.G+0x98,0x50000),
                     (self.M+0x2ec,0),(self.M+0x180,0x20),(self.M+0x200,0),(self.M+0x7c,0x1234),
                     (self.V,0x10),(self.V+0x20c,0x888),(self.V+0x19c,self.OE),(self.V+0x1a8,0),
                     (self.V+0x164,n.bits(-100.)),(self.AV+0x20c,self.AE),(self.AE+0x7c,self.AP),
                     (self.AP,self.AT),(self.AP+0x670,2),(self.AP+0x674,3),(self.AT+0xd0,0x7100d0),
                     (self.OE+0x7c,self.OP),(self.OP,self.OT),(self.OT+0x54,0x710054),
                     (self.VT+0x144,0x710144),(0x101ab020,n.bits(-99.)),
                     (0x1022305c,0x70005c),(0x102230b0,0x7000b0)]: self.put(at,x)
        for table,values in TABLES.items():
            for i,value in enumerate(values): self.put(table+4*i,value)

    def call(self,target):
        arg = lambda i:self.get(self.r['esp']+4*i)
        name,args,cleanup,result = '',[],0,0xabcdef
        if target == 0x1002ad50:
            assert self.r['ecx'] == self.M
            self.invoke(target, {0x1002ad52})
            self.steps += 1; self.trace.append(0x1002ad52)
            assert self.r['eax'] == 0
            return
        if target == 0x7000b0:
            assert self.random, 'unexpected additional RNG'
            name,args,result = 'rng',[arg(0),arg(1)],self.random.pop(0)&n.MASK
        elif target == 0x1000eb70:
            assert self.r['ecx']==self.M and self.fpu_depth==0
            name,args,cleanup = 'controller',[arg(0),arg(1)],8
            self.st0=123.25;self.fpu_depth=1;self.fp_pushes+=1
        elif target == 0x1008ac70:
            # Original direct helper is pinned XOR EAX,EAX; RET4 in server-monster-death.
            name,args,cleanup,result = 'shouldgib',[arg(0)],4,0
        elif target == 0x10087940: raise AssertionError('original false ShouldGib cannot reach GibMonster')
        elif target == 0x70005c: name,args,result = 'offset',[arg(0)],self.offset_result
        elif target == 0x7100d0:
            assert self.r['ecx']==self.AP
            name,result = 'isplayer',int(self.isplayer)
        elif target == 0x100befc0:
            assert self.r['ecx']==self.M
            name,args,cleanup = 'reward',[arg(0),arg(1)],8
        elif target == 0x100fc9f0: name,args = 'sound',[arg(i) for i in range(7)]
        elif target == 0x710054:
            assert self.r['ecx']==self.OP
            name,args,cleanup = 'owner',[arg(0)],4
        elif target == 0x710144:
            assert self.r['ecx']==self.M
            name='corpse';self.put(self.get(self.M+4)+0x164,n.bits(self.corpse_health))
        else: raise AssertionError(('unmodeled external',hex(target)))
        self.events.append((name,*args));self.r['eax']=result
        # Native caller cannot depend on volatile ECX/EDX across external calls.
        self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        if self.hook:self.hook(self,name)
        self.r['esp']+=cleanup

    def entry(self,entry,args=()):
        saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
        for i,x in enumerate(args):self.put(0x8004+4*i,x&n.MASK)
        super().run(entry,ENDS)
        assert {k:self.r[k] for k in saved}==saved
        assert self.get(0x8000)==0xdeadbeef and not self.random
        if self.pc==0x100c0430:
            assert self.r['ecx']==self.M
            self.events.append(('base_think_tail',))
        else:
            assert n.ins[self.pc]==('ret 0x8' if entry==0x1002ad60 else 'ret')
            self.steps+=1;self.trace.append(self.pc)
        return self


def run():
    cases=steps=0
    def keep(v):
        nonlocal cases,steps
        cases+=1;steps+=v.steps
    # Full constant body ignores arbitrary inputs and returns full zero, not just AL.
    for eax in [0,1,0x80000000,0xffffffff]:
        v=VM();v.r['eax']=eax;before=dict(v.mem);v.entry(0x1002ad50)
        assert v.r['eax']==0 and v.mem==before and not v.events and v.z and not v.c
        keep(v)
    # All valid pitch/sample outputs: exact two-arg RNG and seven-arg emitter ABI.
    for entry,lo,hi,add,table in [(0x1002a940,0,9,95,0x102120a4),(0x1002a9a0,-5,5,100,0x1021209c)]:
        for pitch,index in itertools.product(range(lo,hi+1),range(len(TABLES[table]))):
            v=VM();v.random=[pitch,index];v.entry(entry)
            assert v.events==[('rng',lo&n.MASK,hi),('rng',0,len(TABLES[table])-1),('sound',0x888,2,TABLES[table][index],n.bits(1.),n.bits(.8),0,pitch+add)]
            assert v.trace.count(0x1002ad50)==1
            keep(v)
        # Counterfactual out-of-contract pitch values prove machine wrap, not valid RNG distribution.
        for pitch in [0x7fffffff,0xffffffff,0xffffffb0]:
            v=VM();v.random=[pitch,0];v.entry(entry)
            assert v.events[-1][-1]==(pitch+add)&n.MASK
            keep(v)
        # The final RNG can replace pev; source edict is resolved afterwards.
        v=VM();v.random=[0,0]
        def move_pev(v,name):
            if name=='rng' and len(v.events)==2:
                v.put(v.M+4,0x60000);v.put(0x6020c,0x999)
        v.hook=move_pev;v.entry(entry);assert v.events[-1][1]==0x999
        keep(v)
    # All valid pain gates: consumes first pitch RNG even when second gate rejects.
    for pitch,gate,index in itertools.product(range(10),range(6),range(2)):
        v=VM();v.random=[pitch,gate]+([index] if gate<2 else []);v.entry(0x1002af30)
        expected=[('rng',0,9),('rng',0,5)]
        if gate<2:expected+=[('rng',0,1),('sound',0x888,2,TABLES[0x102120b0][index],n.bits(1.),n.bits(.8),0,pitch+95)]
        assert v.events==expected
        keep(v)
    # Signed JGE confirmed even for external mock outputs outside the requested range.
    for gate in [-2147483648,-1,0,1,2,2147483647]:
        v=VM();v.random=[9,gate]+([1] if gate<2 else []);v.entry(0x1002af30)
        assert len(v.events)==(4 if gate<2 else 2)
        keep(v)
    # Full MonsterThink body: each x87 helper result is popped before next call and base tail.
    for outputs in itertools.product([-10,0,10],repeat=3):
        v=VM();v.random=list(outputs);v.entry(0x1002aed0)
        expected=[]
        for i,value in enumerate(outputs):expected += [('rng',(-10)&n.MASK,10),('controller',i,n.bits(float(value)))]
        assert v.events==expected+[('base_think_tail',)]
        assert v.fp_pushes==v.fp_pops==3 and v.fpu_depth==0 and v.st0 is None
        keep(v)
    for value in [-2147483648,-16777217,16777217,2147483647]:
        v=VM();v.random=[value]*3;v.entry(0x1002aed0)
        assert [e[2] for e in v.events if e[0]=='controller']==[n.bits(float(value))]*3
        keep(v)
    nullsound=('sound',0x888,1,0x101a4068,n.bits(1.),n.bits(.8),0,100)
    for policy in [0,1,2,-1]:
        v=VM();v.put(v.M+0x2ec,0x180);v.entry(0x1002ad60,[0,policy])
        assert v.events==[('shouldgib',policy&n.MASK)]
        keep(v)
    for mode,rewardbit,health,policy in itertools.product(['valid','noedict','noprivate','notplayer'],[0,0x4000000],[-100.,-99.,0.,float('nan'),float('inf'),float('-inf')],[0,2]):
        v=VM();v.put(v.M+0x200,rewardbit);v.put(v.V+0x164,n.bits(health))
        if mode=='noedict':v.put(v.AV+0x20c,0)
        elif mode=='noprivate':v.put(v.AE+0x7c,0)
        elif mode=='notplayer':v.isplayer=False
        v.entry(0x1002ad60,[v.AV,policy])
        prefix=[('isplayer',),('reward',0x50010,v.AP)] if mode=='valid' else [('offset',0)] if mode=='noedict' else [('isplayer',)] if mode=='notplayer' else []
        assert v.events==prefix+[nullsound,('owner',v.V),('shouldgib',policy)]
        assert v.get(v.AP+0x670)==2+int(mode=='valid' and rewardbit!=0)
        assert v.get(v.AP+0x674)==3+int(mode=='valid' and rewardbit==0)
        assert v.get(v.M+0x2ec)==0x80 and v.get(v.M+0x180)==0x120 and v.get(v.M+0x228)==8
        assert v.get(v.V+0x164)==(0 if health < -99 else n.bits(health)) and v.get(v.M+0x7c)==0x1234
        keep(v)
    for bit,counter in [(0,0x674),(0x4000000,0x670)]:
        v=VM();v.put(v.M+0x200,bit);v.put(v.AP+counter,0xffffffff);v.put(v.V+0x1a8,0x20)
        def credit_hook(v,name):
            if name=='reward':assert v.get(v.M+0x2ec)==0 and v.get(v.AP+counter)==0
            if name=='sound':assert v.get(v.M+0x2ec)==0x80
            if name=='corpse':assert v.get(v.M+0x7c)==0
        v.hook=credit_hook;v.entry(0x1002ad60,[v.AV,1])
        assert v.get(v.V+0x164)==n.bits(2.5) and v.get(v.M+0x7c)==0
        keep(v)
    # Owner NULL fallback and private-pointer rejection; no fabricated owner notification.
    for mode in ['fallback_null','private_null','fallback_valid']:
        v=VM();v.put(v.V+0x19c,0)
        if mode!='fallback_null':v.offset_result=v.OE
        if mode=='private_null':v.put(v.OE+0x7c,0)
        v.entry(0x1002ad60,[v.AV,0])
        assert ('owner',v.V) in v.events if mode=='fallback_valid' else not any(e[0]=='owner' for e in v.events)
        assert ('offset',0) in v.events
        keep(v)
    # Callback changes health/pev: native rereads after owner and after BecomeDead.
    for replacement in [-100.,-99.,float('nan'),2.5]:
        v=VM();v.put(v.V+0x1a8,0x20);v.corpse_health=replacement
        v.entry(0x1002ad60,[v.AV,0])
        assert v.get(v.V+0x164)==(0 if replacement < -99 else n.bits(replacement))
        keep(v)
    v=VM()
    def owner_swap(v,name):
        if name=='owner':
            v.put(v.M+4,0x60000);v.put(0x601a8,0);v.put(0x60164,n.bits(-98.))
    v.hook=owner_swap;v.entry(0x1002ad60,[v.AV,0])
    assert v.get(v.V+0x164)==n.bits(-100.) and v.get(0x60164)==n.bits(-98.)
    keep(v)
    return dict(cases=cases,steps=steps,full_bodies=6,scope='six full CCrab wrappers; external callbacks mocked; no DLL execution',vm_sha256=VM_SHA)

if __name__=='__main__':
    result=run();(P/'fixtures_behavior_result.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result))
