"""Bounded native visibility predicate fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,itertools,json,re,struct,subprocess,types,math
P=Path(__file__).resolve().parent;R=P.parents[1]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
# Isolated opcode extension; immutable historical VM remains unchanged.
n=types.ModuleType('onsight_visibility_vm')
vms=VP.read_text().replace("'jbe','jge'):","'jbe','jge','jae'):").replace("'jge':self.s==self.o}[op]","'jge':self.s==self.o,'jae':not self.c}[op]")
assert vms!=VP.read_text();exec(compile(vms,str(VP),'exec'),n.__dict__)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x10109a20,0x10109c36,'7b9d86a2461a52392b8c61ebc294e26c78ef42bea5a1f57a175b3d0bef830755')]:
    assert hashlib.sha256(raw(start,end-start)).hexdigest()==digest
    packet=R/'analysis/server-trigger-onsight'/f'{start:08x}.asm'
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
    M,V,O,OV,T,TV,G,OT,H,NEWV,NEWOV,NEWTV=range(0x20000,0x2c000,0x1000)
    def __init__(self):
        super().__init__();self.r['ecx']=self.M;self.events=[];self.hook=None
        self.forward=(1.,0.);self.monster=self.H;self.fraction=1.;self.hit=0;self.start=0x50000
        for at,x in [(self.M+4,self.V),(self.O+4,self.OV),(self.T+4,self.TV),(self.O,self.OT),
            (self.OT+0x78,0x700078),(self.OT+0x100,0x700100),(0x10223188,self.G),
            (self.OV+0x20c,0xaabb),(self.TV+0x20c,0xccdd),(self.V+0x1a4,1)]:self.put(at,x)
        for at,x in [(self.V+0x168,0.),(self.V+0x164,0.),(self.V+0x1b4,360.),(self.H+0x208,0.),
            (0x101a1370,0.),(0x101a1390,1.),(0x101a13cc,360.),(0x101a13d0,-1.)]:self.fp(at,x)
        self.vec(self.OV+8,(0.,0.,0.));self.vec(self.TV+8,(1.,0.,0.));self.vec(self.OV+0x50,(0.,0.,0.))
    def fp(self,at,x):self.put(at,n.bits(x))
    def vec(self,at,v):
        for i,x in enumerate(v):self.fp(at+4*i,x)
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i);result=0x123abc;cleanup=0
        if target==0x10119320:
            name='vectors';args=[arg(0)];self.vec(self.G+0x28,(*self.forward,0.))
        elif target==0x700078:
            name='monster';args=[self.r['ecx']];result=self.monster
        elif target in [0x700100,0x700200]:
            name='eye';args=[self.r['ecx'],arg(0),target];cleanup=4;result=self.start
            assert arg(0)==0x7fb4;self.vec(arg(0),(2.,3.,4.))
        elif target==0x1011a820:
            name='trace';args=[arg(i) for i in range(6)]
            assert args[2:4]==[1,1] and args[-1]==0x7fc0
            self.fp(args[-1]+0x10,self.fraction);self.put(args[-1]+0x30,self.hit)
        else:raise AssertionError(('unmodeled call',hex(target)))
        self.events.append((name,*args));self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        for i in range(8):self.r[f'xmm{i}']=n.bits(-876.5)
        if self.hook:self.hook(self,name,args)
        self.r['esp']+=cleanup
    def entry(self):
        saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
        self.put(0x8004,self.O);self.put(0x8008,self.T);self.put(0x800c,0xfaceb00c)
        super().run(0x10109a20,RET);assert n.ins[self.pc]=='ret 0x8';self.trace.append(self.pc);self.steps+=1
        assert {k:self.r[k] for k in saved}==saved and self.get(self.r['esp'])==0xdeadbeef
        self.r['esp']+=12;assert self.r['esp']==0x800c and self.get(self.r['esp'])==0xfaceb00c
        assert self.r['eax'] in [0,1];return self

def run():
    cases=steps=0;covered=set();nan=float('nan');inf=float('inf')
    def keep(v,want):
        nonlocal cases,steps
        v.entry();assert v.r['eax']==want,(v.events,v.r['eax'],want)
        cases+=1;steps+=v.steps;covered.update(v.trace);return v
    # Distance boundary independent hand-derived 3-4-5 and Z-inclusive cases.
    for distance,xyz in [(0.,(0.,0.,0.)),(5.,(3.,4.,0.)),(13.,(3.,4.,12.))]:
        for limit in [-inf,-1.,-0.,0.,1.,5.,13.,inf,nan]:
            v=VM();v.vec(v.TV+8,xyz);v.fp(v.V+0x168,limit)
            keep(v,int(limit==0 or math.isnan(limit) or distance<=limit));assert not v.events
    for xyz,limit,want in [((3.,4.,0.),n.value(n.bits(5.)-1),0),((3.,4.,0.),n.value(n.bits(5.)+1),1),
        ((1e30,0.,0.),1e35,0),((1e30,0.,0.),inf,1),((nan,0.,0.),1.,1),((inf,0.,0.),1.,0),((inf,0.,0.),inf,1)]:
        v=VM();v.vec(v.TV+8,xyz);v.fp(v.V+0x168,limit);keep(v,want)
    # Ordered >=360 and NaN skip FOV without consulting threshold/angles.
    for fov in [360.,361.,inf,nan]:
        v=VM();v.fp(v.V+0x1b4,fov);v.fp(v.V+0x164,inf);keep(v,1);assert not v.events
    # Horizontal direction ignores Z. Dot is exactly -1/0/1/0.5 in these cases.
    for xyz,forward,dot in [((1.,0.,0.),(1.,0.),1.),((-1.,0.,0.),(1.,0.),-1.),
        ((0.,1.,0.),(1.,0.),0.),((0.,0.,999.),(1.,0.),0.),((1.,0.,0.),(.5,0.),.5),
        ((1.,0.,0.),(nan,0.),nan),((nan,0.,0.),(1.,0.),nan)]:
        for fov,threshold in itertools.product([0.,90.,359.,-inf],[-inf,-1.,0.,.5,1.,inf,nan]):
            v=VM();v.fp(v.V+0x1b4,fov);v.fp(v.V+0x164,threshold);v.vec(v.TV+8,xyz);v.forward=forward
            keep(v,int(not(threshold>=dot)));assert v.events==[('vectors',v.OV+0x50)]
    # Strict equality and adjacent float threshold; -1 sentinel queries full EAX.
    for threshold in [n.value(n.bits(1.)-1),1.,n.value(n.bits(1.)+1),nan,-inf,inf]:
        for monster in [0,VM.H]:
            v=VM();v.fp(v.V+0x1b4,-1.);v.fp(v.H+0x208,threshold);v.monster=monster
            keep(v,int(bool(monster) and not(threshold>=1.)))
            assert v.events==[('vectors',v.OV+0x50),('monster',v.O)]
    # Non-exact -1 bit neighbors use configured threshold, never virtualquery.
    for fov in [n.value(n.bits(-1.)-1),n.value(n.bits(-1.)+1)]:
        v=VM();v.fp(v.V+0x1b4,fov);keep(v,1);assert len(v.events)==1
    # Snapshot threshold before MakeVectors, but own FOV field reread afterward.
    for newfield,wantmonster in [(90.,False),(360.,False),(nan,False),(-1.,True)]:
        v=VM();v.fp(v.V+0x1b4,90.);v.fp(v.H+0x208,2.)
        def change(v,name,args):
            if name=='vectors':v.fp(v.V+0x164,2.);v.fp(v.V+0x1b4,newfield)
        v.hook=change;keep(v,int(not wantmonster));assert any(e[0]=='monster' for e in v.events)==wantmonster
    # Replacing own pev preserves threshold snapshot, uses replacement sentinel/flag.
    v=VM();v.fp(v.V+0x1b4,90.);v.fp(v.NEWV+0x1b4,360.);v.put(v.NEWV+0x1a4,1)
    v.hook=lambda v,name,args:v.put(v.M+4,v.NEWV) if name=='vectors' else None
    keep(v,1)
    # Observer/target pev are reread after vectors; MakeVectors takes original angles.
    v=VM();v.fp(v.V+0x1b4,90.);v.vec(v.NEWOV+8,(10.,0.,0.));v.vec(v.NEWTV+8,(9.,0.,0.))
    def origins(v,name,args):
        if name=='vectors':v.put(v.O+4,v.NEWOV);v.put(v.T+4,v.NEWTV)
    v.hook=origins;keep(v,0);assert v.events==[('vectors',v.OV+0x50)]
    # Dot saved across virtualquery; fresh postquery spawnflags bypass trace.
    v=VM();v.fp(v.V+0x1b4,-1.);v.put(v.V+0x1a4,0)
    def monsterchange(v,name,args):
        if name=='monster':v.vec(v.G+0x28,(-1.,0.,0.));v.put(v.V+0x1a4,1)
    v.hook=monsterchange;keep(v,1);assert [e[0] for e in v.events]==['vectors','monster']
    # Bit1 specifically; high bits do not bypass visibility.
    for flags in [0,1,2,0x100,0x101,0xffffffff]:
        v=VM();v.put(v.V+0x1a4,flags);keep(v,1)
        assert bool(v.events)==(not bool(flags&1))
    # Trace gate accepts fraction>=1 or NaN; else exact fresh targetedict match.
    for fraction,hit,edict in itertools.product([-inf,-1.,0.,.5,n.value(n.bits(1.)-1),1.,2.,inf,nan],[0,0xccdd,0x1234],[0,0xccdd]):
        v=VM();v.put(v.V+0x1a4,0);v.put(v.TV+0x20c,edict);v.fraction=fraction;v.hit=hit
        keep(v,int(math.isnan(fraction) or fraction>=1 or hit==edict))
        assert v.events==[('eye',v.O,0x7fb4,0x700100),('trace',v.start,v.TV+8,1,1,0xaabb,0x7fc0)]
    # Eye callback replaces pevs: captured trace endpoint and ignoredict remain old,
    # while posttrace hit comparison sees NEWTV. Returned start differs from scratch.
    for returned in [0x50000,0x7fb4,0]:
        v=VM();v.put(v.V+0x1a4,0);v.start=returned;v.fraction=.5;v.hit=0x8888
        v.put(v.NEWTV+0x20c,0x8888);v.put(v.NEWOV+0x20c,0x9999)
        def eyechange(v,name,args):
            if name=='eye':v.put(v.O+4,v.NEWOV);v.put(v.T+4,v.NEWTV);v.vec(v.TV+8,(17.,18.,19.))
        v.hook=eyechange;keep(v,1)
        assert v.events[-1]==('trace',returned,v.TV+8,1,1,0xaabb,0x7fc0)
    # Trace callback changes target pev; equality observes newly selected edict.
    for changed,want in [(0x8888,1),(0x9999,0)]:
        v=VM();v.put(v.V+0x1a4,0);v.fraction=.5;v.hit=0x8888;v.put(v.NEWTV+0x20c,changed)
        v.hook=lambda v,name,args:v.put(v.T+4,v.NEWTV) if name=='trace' else None
        keep(v,want)
    # Observer's virtual table reread after FOV callback, not cached at entry.
    v=VM();v.fp(v.V+0x1b4,90.);v.put(v.V+0x1a4,0);v.put(0x60100,0x700200)
    v.hook=lambda v,name,args:v.put(v.O,0x60000) if name=='vectors' else None
    keep(v,1);assert v.events[1]==('eye',v.O,0x7fb4,0x700200)
    missing=set(n.ins)-covered
    assert missing=={0x10109a96,0x10109b2b},[hex(a) for a in missing]
    return dict(result='PASS',cases=cases,steps=steps,primary_bytes=534,covered_instructions=len(covered),
        total_instructions=len(n.ins),uncovered_instructions=[f'{a:08x}' for a in sorted(missing)],target_executed=False,
        limitations='Engine/virtual callbacks explicitly mocked; two negative-square-sum libm calls not naturally reached. Scalar FP uses binary32 round-to-nearest and masked NaN comparisons; no MXCSR/trap/library or runtime parity claim.')
if __name__=='__main__':print(json.dumps(run()))
