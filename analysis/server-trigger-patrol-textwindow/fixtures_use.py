"""Full bounded native Use fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,re,struct,subprocess
P=Path(__file__).resolve().parent;R=P.parents[1]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
spec=importlib.util.spec_from_file_location('patrol_text_use_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x101159f0,0x10115a5c,'1376c5ba399a521ec939b2bc9c974557cbfcd35df3911aae64cd1a7ed2330689'),(0x10115a60,0x10115ae3,'83f2161ff6d749b920cabda37fa05a9f8f3fa64050146f9b8da48d3062d4d872')]:
    assert hashlib.sha256(raw(start,end-start)).hexdigest()==digest
    packet=R/'analysis/server-trigger-patrol-textwindow'/f'{start:08x}.asm'
    asm=packet.read_text() if packet.exists() else subprocess.check_output(['objdump','-d','-Mintel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)],text=True)
    pos=start;body={}
    for line in asm.splitlines():
        m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
        if m:
            a=int(m[1],16);code=bytes.fromhex(m[2]);assert a==pos and raw(a,len(code))==code;pos+=len(code)
        q=line.split('\t')
        if len(q)>=3 and re.fullmatch('[0-9a-f]{8}:',q[0]):body[int(q[0][:-1],16)]=' '.join(q[2].split())
    assert pos==end;order=sorted(body);n.ins.update(body);n.nextpc.update(zip(order,order[1:]+[end]))
RET={a for a,t in n.ins.items() if t.startswith('ret')}
class VM(n.VM):
    M,V,G,S,A,AV,AT,X,XT,Y,H,FE,FP,FV,FVT=range(0x20000,0x2f000,0x1000)
    def __init__(self):
        super().__init__();self.r['ecx']=self.M;self.found=[self.X,self.Y];self.monster=self.H;self.hook=None
        self.isplayer=1;self.index_result=self.FE;self.offset_result=0;self.events=[]
        for at,x in [(self.M+4,self.V),(0x10223188,self.G),(self.G+0x98,self.S),(self.V+0x1cc,0x11),(self.M+0xec,0x22),
                     (self.V+0x1d8,0x33),(self.A,self.AT),(self.A+4,self.AV),(self.AV+0x20c,0xaabb),
                     (self.AT+0xd0,0x7000d0),(self.X,self.XT),(self.XT+0x78,0x700078),
                     (self.FE+0x7c,self.FP),(self.FP+4,self.FV),(self.FV+0x20c,0xccdd),(self.FP,self.FVT),
                     (self.FVT+0xd0,0x700bad),(0x10226540,0x177),
                     (0x10223068,0x700068),(0x1022305c,0x70005c),(0x10223000,0x700000),
                     (0x10223020,0x700020),(0x10223004,0x700004)]:self.put(at,x)
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i);cleanup=0;result=0x123abc
        if target==0x10118500:
            name='find';args=[arg(i) for i in range(3)];assert self.found;result=self.found.pop(0)
        elif target in [0x700078,0x700178]:name='monster';args=[self.r['ecx'],target];result=self.monster
        elif target==0x100c2650:name='ready';args=[self.r['ecx'],arg(0)];cleanup=4
        elif target==0x7000d0:name='player';args=[self.r['ecx']];result=self.isplayer
        elif target==0x700068:name='index';args=[arg(0)];result=self.index_result
        elif target==0x70005c:name='offset';args=[arg(0)];result=self.offset_result
        elif target==0x700000:name='begin';args=[arg(i) for i in range(4)]
        elif target==0x700020:
            name='string';args=[arg(0)]
            assert self.r['esp']==self.entry_sp-32 # four deferred Begin args plus string
        elif target==0x700004:
            name='end';args=[];assert self.r['esp']==self.entry_sp-12
        else:raise AssertionError(('unmodeled call',hex(target)))
        self.events.append((name,*args));self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        if self.hook:self.hook(self,name,args)
        self.r['esp']+=cleanup
    def entry(self,start,active=None,fault=False):
        if active is None:active=self.A
        self.entry_sp=self.r['esp'];saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']};self.put(0x8014,0xfaceb00c)
        for i,x in enumerate([active,0xc0ffee,0xffffffff,0x7fc00000]):self.put(0x8004+4*i,x)
        if fault:
            try:super().run(start,RET)
            except KeyError as exc:
                assert exc.args==(4,) and self.trace[-1]==0x10115aa0
                assert not any(e[0] in ('begin','string','end') for e in self.events)
                self.events.append(('invalid_read',4));return self
            raise AssertionError('missing expected invalid access')
        super().run(start,RET);assert n.ins[self.pc]=='ret 0x10';self.trace.append(self.pc);self.steps+=1
        assert {k:self.r[k] for k in saved}==saved and self.get(self.r['esp'])==0xdeadbeef
        self.r['esp']+=20;assert self.r['esp']==self.entry_sp+20 and self.get(self.r['esp'])==0xfaceb00c
        return self

def run():
    cases=steps=0;covered=set()
    def keep(v):
        nonlocal cases,steps
        cases+=1;steps+=v.steps;covered.update(v.trace)
    for first,second,monster,active in itertools.product([0,VM.X],[0,VM.Y],[0,VM.H],[0,VM.A]):
        v=VM();v.found=[first,second];v.monster=monster;v.entry(0x101159f0,active)
        expected=[('find',0,v.S+0x11,active),('find',0,v.S+0x22,active)]
        if first and second:
            expected+=[('monster',v.X,0x700078)]
            if monster:expected+=[('ready',monster,second)]
        assert v.events==expected and not v.found;keep(v)
    # First lookup reentrancy: second lookup receives new pool+field, snapshot A.
    v=VM();v.found=[0,v.Y]
    def fresh(v,name,args):
        if name=='find' and len(v.events)==1:v.put(v.G+0x98,0x50000);v.put(v.M+0xec,0x77);v.put(0x8004,0x9876)
    v.hook=fresh;v.entry(0x101159f0)
    assert v.events==[('find',0,v.S+0x11,v.A),('find',0,0x50077,v.A)];keep(v)
    # Second resolver can change first result's virtual table before query.
    v=VM();v.put(0x60078,0x700178)
    v.hook=lambda v,name,args:v.put(v.X,0x60000) if name=='find' and len(v.events)==2 else None
    v.entry(0x101159f0);assert ('monster',v.X,0x700178) in v.events;keep(v)
    # Concrete receiver is query result, including aliases; saved goal remains.
    for first,second,monster in [(VM.X,VM.X,VM.X),(VM.M,VM.A,VM.Y),(VM.A,VM.M,VM.M)]:
        v=VM();v.put(first,v.XT);v.found=[first,second];v.monster=monster;v.entry(0x101159f0)
        assert v.events[-1]==('ready',monster,second);keep(v)
    # Full-EAX player return, not AL test or strict1; fallback never rechecks player.
    for active,player,index,offset,private in itertools.product([0,VM.A],[0,1,0x100,0x80000000],[0,VM.FE],[0,VM.FE],[0,VM.FP]):
        v=VM();v.isplayer=player;v.index_result=index;v.offset_result=offset;v.put(v.FE+0x7c,private)
        direct=bool(active and player);bad=not direct and (not(index or offset) or not private)
        v.entry(0x10115a60,active,bad)
        expected=[]
        if active:expected+=[('player',v.A)]
        if not direct:
            expected+=[('index',1)]
            if not index:expected+=[('offset',0)]
        if bad:expected+=[('invalid_read',4)]
        else:expected+=[('begin',1,0x177,0,0xaabb if direct else 0xccdd),('string',v.S+0x33),('end',)]
        assert v.events==expected;keep(v)
    # IsPlayer callback can replace accepted activator's pev before edict fetch.
    v=VM();v.put(0x6020c,0xf00d)
    v.hook=lambda v,name,args:v.put(v.A+4,0x60000) if name=='player' else None
    v.entry(0x10115a60);assert ('begin',1,0x177,0,0xf00d) in v.events;keep(v)
    # Begin callback changes own pev+pool+message: string is read only afterwards.
    v=VM();v.put(0x601d8,0x88)
    def begin(v,name,args):
        if name=='begin':v.put(v.M+4,0x60000);v.put(v.G+0x98,0x70000);v.put(0x10226540,0)
    v.hook=begin;v.entry(0x10115a60)
    assert v.events[-3:]==[('begin',1,0x177,0,0xaabb),('string',0x70088),('end',)];keep(v)
    # No ID or selected-containingedict guards; fields passed as raw DWORDs.
    for msg,ed in itertools.product([0,0xffffffff],[0,0xffffffff]):
        v=VM();v.put(0x10226540,msg);v.put(v.AV+0x20c,ed);v.put(v.V+0x1d8,0);v.entry(0x10115a60)
        assert v.events[-3:]==[('begin',1,msg,0,ed),('string',v.S),('end',)];keep(v)
    # Resolver query callback cannot cause a second goal lookup or replacement.
    v=VM()
    v.hook=lambda v,name,args:v.put(v.M+0xec,0xdead) if name=='monster' else None
    v.entry(0x101159f0);assert v.events[-1]==('ready',v.H,v.Y) and not v.found;keep(v)
    # Engine recipient lookup can replace private before native reads edict+7c.
    for callback in ['index','offset']:
        v=VM();v.isplayer=0;v.index_result=v.FE if callback=='index' else 0;v.offset_result=v.FE
        v.put(0x60004,0x61000);v.put(0x6120c,0x8888)
        v.hook=lambda v,name,args:v.put(v.FE+0x7c,0x60000) if name==callback else None
        v.entry(0x10115a60);assert ('begin',1,0x177,0,0x8888) in v.events;keep(v)
    assert set(n.ins)<=covered,[hex(a) for a in set(n.ins)-covered]
    return dict(result='PASS',cases=cases,steps=steps,full_bodies=2,covered_instructions=len(n.ins),target_executed=False,
                limitations='Resolver, ReadyMonster and engine calls mocked; invalid dereferences stop before address4; no original DLL or client UI execution')
if __name__=='__main__':print(json.dumps(run()))
