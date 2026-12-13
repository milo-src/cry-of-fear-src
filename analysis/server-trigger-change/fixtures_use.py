"""Full bounded native Use fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,re,struct,subprocess
P=Path(__file__).resolve().parent;R=P.parents[1]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
spec=importlib.util.spec_from_file_location('change_use_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x10114680,0x1011475a,'4569469aed6e126c95188517e771b11e62b5a0e035c35735b5b7b6ad3562d76e'),(0x10114760,0x101147d3,'d55304a1e0b89044c596f49e17918d3653ac11c7d9708eab701868d8ec663706')]:
    assert hashlib.sha256(raw(start,end-start)).hexdigest()==digest
    packet=R/'analysis/server-trigger-change'/f'{start:08x}.asm'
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
    M,V,G,S,A,AV,T,TV,VT,H=0x20000,0x21000,0x22000,0x50000,0x23000,0x24000,0x25000,0x26000,0x27000,0x28000
    def __init__(self):
        super().__init__();self.r['ecx']=self.M;self.found=self.T;self.monster=self.H;self.hook=None;self.events=[];self.poison=0xdeadca11
        for at,x in [(self.M+4,self.V),(0x10223188,self.G),(self.G+0x98,self.S),(self.V+0x1cc,0x11),(self.M+0xec,0x100),
                     (self.V+0x1d0,0x22),(self.V+0x1d4,0x33),(self.A+4,self.AV),(self.AV+0x1d0,0x44),
                     (self.T,self.VT),(self.T+4,self.TV),(self.TV+0x1cc,0x555),(self.H+0xc,0x666),
                     (self.VT+0x78,0x700078),(self.VT+0x34,0x700034),(0x1022303c,0x70003c),(0x7fec,self.poison)]:self.put(at,x)
        self.text(self.S+0x100,'replacement');self.text(0x101a2d8c,'*locus')
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i);cleanup=0;result=0x123abc
        if target==0x10118500:name='find';args=[arg(i) for i in range(3)];result=self.found
        elif target in [0x700078,0x700178]:
            name='monster';args=[self.r['ecx'],target];result=self.monster
        elif target==0x70003c:name='error';args=[arg(i) for i in range(3)]
        elif target==0x700034:
            name='keyvalue';args=[self.r['ecx'],arg(0),*[self.get(arg(0)+4*i) for i in range(4)]];cleanup=4
            assert args[2]==self.poison and args[-1]==0
            # Explicit mock only: record recognized state; native ignores it.
            self.put(arg(0)+12,0xabcdef)
        else:raise AssertionError(('unmodeled',hex(target)))
        self.events.append((name,*args));self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        if self.hook:self.hook(self,name,args)
        self.r['esp']+=cleanup
    def entry(self,start,active=None):
        if active is None:active=self.A
        saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
        self.put(0x8014,0xfaceb00c)
        for i,x in enumerate([active,0xc0ffee,0xffffffff,0x7fc00000]):self.put(0x8004+4*i,x)
        super().run(start,RET);assert n.ins[self.pc]=='ret 0x10';self.trace.append(self.pc);self.steps+=1
        assert {k:self.r[k] for k in saved}==saved
        assert self.get(self.r['esp'])==0xdeadbeef
        # Execute RET16 stack effect after verifying its literal opcode above.
        self.r['esp']+=20
        assert self.r['esp']==saved['esp']+20 and self.get(self.r['esp'])==0xfaceb00c
        return self

def run():
    cases=steps=0;covered=set()
    def keep(v):
        nonlocal cases,steps
        cases+=1;steps+=v.steps;covered.update(v.trace)
    for found,text,active,monster in itertools.product([0,VM.T],['','*locus','*Locus','*locu','*locusx','ordinary','\xff'],[0,VM.A],[0,VM.H]):
        v=VM();v.found=found;v.monster=monster;v.text(v.S+0x100,text);v.entry(0x10114680,active)
        assert v.events[0]==('find',0,v.S+0x11,active)
        if not found:assert len(v.events)==1 and v.get(v.TV+0x1cc)==0x555 and v.get(v.H+12)==0x666
        else:
            expected=0x44 if text=='*locus' and active else 0x555 if text=='*locus' else 0x100
            assert v.get(v.TV+0x1cc)==expected and v.get(v.H+12)==(0 if monster else 0x666)
            assert any(x[0]=='error' for x in v.events)==(text=='*locus' and not active)
            if text=='*locus' and not active:
                assert ('error',4,0x101e3d9c,v.S+v.get(v.V+0x1d0)) in v.events
            assert v.events[-1]==('monster',v.T,0x700078)
            assert v.get(0x8004)==v.S # original activator stack slot reused; EDI was snapshot
        keep(v)
    # Locus with empty targetname copies zero, never classname fallback.
    v=VM();v.text(v.S+0x100,'*locus');v.put(v.AV+0x1d0,0);v.entry(0x10114680);assert v.get(v.TV+0x1cc)==0;keep(v)
    # Lookup is reentrant: replacement/pool/key/pev values read after it.
    for start in [0x10114680,0x10114760]:
        v=VM()
        def swap(v,name,args):
            if name=='find':
                v.put(v.G+0x98,0x60000);v.put(v.M+4,0x61000);v.put(v.M+0xec,0x200)
                v.put(0x61000+0x1d4,0x300);v.text(0x60200,'changed')
        v.hook=swap;v.entry(start)
        if start==0x10114680:assert v.get(v.TV+0x1cc)==0x200
        else:assert v.events[-1][3:]==(v.poison,0x60300,0x60200,0)
        keep(v)
    # Error still reaches a fresh virtual query, with changed vptr after logging.
    v=VM();v.text(v.S+0x100,'*locus');v.put(0x29000+0x78,0x700178)
    v.hook=lambda v,name,args:v.put(v.T,0x29000) if name=='error' else None
    v.entry(0x10114680,0);assert v.events[-1]==('monster',v.T,0x700178) and v.get(v.H+12)==0;keep(v)
    # Query result may differ from T or alias the just-written target DWORD.
    v=VM();v.monster=v.TV+0x1c0;v.entry(0x10114680);assert v.get(v.TV+0x1cc)==0;keep(v)
    # Resolution may return this or activator; no exclusion loop.
    for dest in [VM.M,VM.A]:
        v=VM();v.found=dest;v.put(dest,v.VT);v.entry(0x10114680)
        assert v.get(v.get(dest+4)+0x1cc)==0x100 and v.events[-1][1]==dest;keep(v)
    for found,key,value,active,poison in itertools.product([0,VM.T],[0,0x33],[0,0x100],[0,VM.A],[0,0xdeadca11,0xffffffff]):
        v=VM();v.found=found;v.poison=poison;v.put(0x7fec,poison);v.put(v.V+0x1d4,key);v.put(v.M+0xec,value);v.entry(0x10114760,active)
        assert v.events[0]==('find',0,v.S+0x11,active)
        if found:assert v.events[-1]==('keyvalue',v.T,0x7fec,poison,v.S+key,v.S+value,0)
        else:assert len(v.events)==1
        assert v.get(v.TV+0x1cc)==0x555 and v.get(v.H+12)==0x666;keep(v)
    for dest in [VM.M,VM.A]:
        v=VM();v.found=dest;v.put(dest,v.VT);v.entry(0x10114760);assert v.events[-1][1]==dest;keep(v)
    assert set(n.ins)<=covered,[hex(a) for a in set(n.ins)-covered]
    return dict(result='PASS',cases=cases,steps=steps,full_bodies=2,covered_instructions=len(n.ins),target_executed=False,
                limitations='External lookup and virtual/engine calls mocked; no alias resolver, resource, lifetime or runtime equivalence; uninitialized KVD first DWORD explicitly poisoned')
if __name__=='__main__':print(json.dumps(run()))
