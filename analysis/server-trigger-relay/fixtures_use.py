"""Bounded instruction fixtures: relay Use + actual native decoder; never loads DLL.
Host simulator, external callbacks mocked. FP nearest/masked; missing %s observed,
never passed to an unsafe formatter. Historical interpreter is immutable/pinned.
"""
from pathlib import Path
import hashlib, importlib.util, itertools, json, math, re, types
P=Path(__file__).resolve().parent
R=P.parents[1]
VM_PATH=R/'analysis/server-customdecal-senders/native_vm.py'
VM_SHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
src=VM_PATH.read_text();assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()==VM_SHA
# This interpreter already has scalar double representations; only the move
# mnemonic was missing. No global/historical module mutation.
assert src.count("('mov','movss','movaps','movd')")==1
n=types.ModuleType('relay_use_local_vm')
exec(compile(src.replace("('mov','movss','movaps','movd')","('mov','movss','movaps','movd','movsd')"),str(VM_PATH),'exec'),n.__dict__)
E=R/'analysis/server-resource-selectors'
e=json.loads((E/'evidence.json').read_text())
assert e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
assert any(q['address']=='0x101168ec' and q['bytes_hex']=='c9681110c2681110e5681110d0681110d7681110e5681110de681110' for q in e['raw'])
for addr in ['10115680','101168b0']:
    f=E/(addr+'.asm');ref=next(q for q in e['ranges'] if q['entry']=='0x'+addr)
    assert hashlib.sha256(f.read_bytes()).hexdigest()==ref['sha256']
    body={}
    for line in f.read_text().splitlines():
        q=line.split('\t')
        if len(q)>=3 and re.fullmatch('[0-9a-f]{8}:',q[0]):body[int(q[0][:-1],16)]=' '.join(q[2].split())
    order=sorted(body);n.ins.update(body);n.nextpc.update(zip(order,order[1:]+[order[-1]+1]))
RET={a for a,t in n.ins.items() if t.startswith('ret')}
DECODER_RET={a for a in RET if 0x101168b0<=a<0x101168ec}
ALERT_ARGS={0x1011571f:5,0x10115767:4,0x101157a9:4,0x101157dc:3,0x101157ee:2,
0x10115820:2,0x1011589c:5,0x101158bd:3,0x10115918:6,0x10115937:4,0x1011597b:5,0x10115994:3,0x101159cd:2}
class VM(n.VM):
    M,V,G,A,AV,S=0x20000,0x21000,0x22000,0x23000,0x24000,0x50000
    def __init__(self):
        super().__init__();self.r['ecx']=self.M;self.master=1;self.hook=None;self.expr=2.25;self.events=[];self.alerts=[]
        for a,x in [(self.M+4,self.V),(0x10223188,self.G),(self.G+0x98,self.S),(0x1022303c,0x70003c),
                    (self.M+0xf0,0x11),(self.M+0xf4,0),(self.M+0xec,3),(self.M+0xe0,0),(self.M+0xdc,0),
                    (self.V+0x1a4,0),(self.V+0x1cc,0x22),(self.V+0x1d0,0x33),(self.V+0x1d8,0),
                    (self.A+4,self.AV),(self.AV+0x1d0,0x44),(self.AV,0x55),(0x101a1370,0)]:self.put(a,x)
        for i,x in enumerate([0x101168c9,0x101168c2,0x101168e5,0x101168d0,0x101168d7,0x101168e5,0x101168de]):self.put(0x101168ec+4*i,x)
        self.uses=[]
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i)
        if target==0x101168b0:
            incoming=arg(0);self.invoke(target,DECODER_RET);self.steps+=1;self.trace.append(self.pc)
            self.events.append(('decode',incoming,self.r['eax']));return
        cleanup=0;result=0xabc123
        if target==0x10119060:name='master';args=[arg(0),arg(1)];result=self.master
        elif target==0x10101ff0:name='alternate';args=[arg(i) for i in range(5)];self.uses.append((name,*args))
        elif target==0x100b81e0:
            name='expression';args=[arg(0),arg(1)];assert self.st0 is None
            self.st0=self.expr;self.fpu_depth+=1;self.fp_pushes+=1
        elif target==0x10102930:
            assert self.r['ecx']==self.M;name='targets';args=[arg(i) for i in range(3)];cleanup=12;self.uses.append((name,*args))
        elif target==0x10119900:name='remove';args=[arg(0)]
        elif target==0x70003c:
            site=self.trace[-1];assert site in ALERT_ARGS
            name='alert';args=[site,*[arg(i) for i in range(ALERT_ARGS[site])]];assert arg(0)==1
            self.alerts.append(tuple(args))
            if site==0x101159cd:
                # Native supplies only two cdecl arguments for a format with %s.
                assert arg(1)==0x101e064c
                assert self.r['esp']==self.entry_sp-24
        else:raise AssertionError(('unmodeled call',hex(target)))
        self.events.append((name,*args));self.r['eax']=result
        self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        for i in range(8):self.r[f'xmm{i}']=0x7fc00000
        if self.hook:self.hook(self,name,args)
        self.r['esp']+=cleanup
    def entry(self,incoming=3,value=1.5,activator=None):
        if activator is None:activator=self.A
        self.entry_sp=self.r['esp'];saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
        for i,x in enumerate([activator,0xc0ffee,incoming&n.MASK,n.bits(value)]):self.put(self.entry_sp+4+4*i,x)
        super().run(0x10115680,RET)
        assert n.ins[self.pc]=='ret 0x10';self.steps+=1;self.trace.append(self.pc)
        assert {k:self.r[k] for k in saved}==saved
        assert self.get(self.entry_sp)==0xdeadbeef and self.st0 is None
        if self.fp_pushes:
            assert self.trace.count(0x10115854)==self.fp_pushes==1
        return self

def run():
    cases=steps=0;coverage=set()
    def keep(v):
        nonlocal cases,steps
        cases+=1;steps+=v.steps;coverage.update(v.trace)
    # Normal dispatch: accepted same preserves incoming; ratio preserves value;
    # other configured values force +0, independently of their diagnostic names.
    for typ,inc,flags,delay,val in itertools.product([0,1,2,3,4,5,6,0xffffffff],[0,2,6,0x80000000],[0,1,2,3],[0.,-0.,.5,-1.,float('nan')],[-0.,1.25]):
        v=VM();v.put(v.M+0xec,typ);v.put(v.V+0x1a4,flags);v.put(v.M+0xdc,n.bits(delay));v.entry(inc,val)
        assert v.uses==[('targets',v.A,inc if typ==5 else typ,n.bits(val) if typ in(2,5) else 0)]
        assert any(z[0]=='remove' for z in v.events)==bool(flags&1)
        assert v.events[0]==('master',0x11,v.A)
        keep(v)
    # Locked alternate: sign bit picks input; configured5 has no same-mode here.
    for typ,inc,flags in itertools.product([0,2,5,6,0xffffffff],[1,3,0x80000000],[0,1,2,3,0x7fffffff,0x80000000,0x80000003,0xffffffff]):
        v=VM();v.master=0;v.put(v.M+0xf4,0x77);v.put(v.M+0xec,typ);v.put(v.V+0x1a4,flags);v.entry(inc,7.25)
        assert v.uses==[('alternate',v.S+0x77,v.A,v.M,inc if flags&0x80000000 else typ,0)]
        assert not any(z[0] in ('decode','expression') for z in v.events)
        assert any(z[0]=='remove' for z in v.events)==bool(flags&1);keep(v)
    # Locked/no alternate and accepted/no target+killtarget never remove, even bit1.
    for master,flags,active in itertools.product([0,1],[0,1,2,3],[0,VM.A]):
        v=VM();v.master=master;v.put(v.V+0x1a4,flags);v.put(v.V+0x1cc,0);v.entry(3,3.,active)
        assert not v.uses and not any(z[0]=='remove' for z in v.events);keep(v)
    # Killtarget alone admits normal path, and locus label falls back to classname.
    for active,tag in [(0,0),(VM.A,0),(VM.A,0x44)]:
        v=VM();v.put(v.V+0x1cc,0);v.put(v.M+0xe0,0x88);v.put(v.V+0x1a4,2);v.put(v.AV+0x1d0,tag);v.entry(3,1.,active)
        assert len(v.uses)==1
        if active:assert next(a for a in v.alerts if a[0]==0x101157dc)[-1]==v.S+(tag or 0x55)
        else:assert any(a[0]==0x101157ee for a in v.alerts)
        keep(v)
    # Expression returns x87 value then original instruction FSTP narrows to f32.
    for typ,expr in itertools.product([2,5,3],[1+2**-24,1+3*2**-24,-0.,1e100,float('inf'),float('nan')]):
        v=VM();v.expr=expr;v.put(v.V+0x1d8,0x99);v.put(v.M+0xec,typ);v.entry(6,123.)
        assert v.get(v.entry_sp+16)==n.bits(expr)
        assert v.uses==[('targets',v.A,6 if typ==5 else typ,n.bits(expr) if typ in(2,5) else 0)]
        assert ('expression',v.A,v.S+0x99) in v.events;keep(v)
    # Diagnostic mutation: non-same rereads configured type, same retains input.
    for typ in [2,3,5]:
        v=VM();v.put(v.M+0xec,typ);v.put(v.V+0x1a4,2)
        def hook(v,name,args):
            if name=='alert' and args[0] in (0x10115937,0x10115994,0x101158bd):v.put(v.M+0xec,6)
        v.hook=hook;v.entry(1,2.25)
        assert v.uses==[('targets',v.A,1 if typ==5 else 6,n.bits(2.25) if typ in(2,5) else 0)];keep(v)
    # First diagnostic callback can replace pev before target/message checks.
    v=VM();v.put(v.V+0x1a4,2)
    def replace(v,name,args):
        if name=='alert' and args[0]==0x101157a9:
            v.put(v.M+4,0x60000)
            for off,x in [(0x1a4,1),(0x1cc,0),(0x1d8,0)]:v.put(0x60000+off,x)
    v.hook=replace;v.entry();assert not v.uses and not any(e[0]=='remove' for e in v.events);keep(v)
    # Dispatch callback determines final removal flags; initial once flag is stale.
    for master,initial,final in itertools.product([0,1],[0,1],[0,1]):
        v=VM();v.master=master;v.put(v.M+0xf4,0x77);v.put(v.V+0x1a4,initial)
        v.hook=lambda v,name,args: v.put(v.V+0x1a4,final) if name in ('targets','alternate') else None
        v.entry();assert any(e[0]=='remove' for e in v.events)==bool(final);keep(v)
    # Exact diagnostic varargs: doubles occupy two DWORDs; NaN selects delayed.
    for typ,delay in itertools.product([2,3,5],[0.,-0.,.5,-1.,float('inf'),float('nan')]):
        v=VM();v.put(v.M+0xec,typ);v.put(v.V+0x1a4,2);v.put(v.M+0xdc,n.bits(delay));v.entry(6,1.25)
        immediate=delay==0
        site=({2:0x10115937,3:0x10115994,5:0x101158bd} if immediate else {2:0x10115918,3:0x1011597b,5:0x1011589c})[typ]
        a=next(x for x in v.alerts if x[0]==site)
        if typ==2:
            assert a[3] | (a[4]<<32)==n.doublebits(1.25)
            if not immediate:assert a[5] | (a[6]<<32)==n.doublebits(n.value(n.bits(delay)))
        else:
            assert a[3]==(0x101e588c if typ==5 else 0x101e5874)
            if not immediate:assert a[4] | (a[5]<<32)==n.doublebits(n.value(n.bits(delay)))
        keep(v)
    # Expression callback changes mode before branch selection and value narrowing.
    v=VM();v.put(v.V+0x1d8,0x99);v.expr=1+3*2**-24
    v.hook=lambda v,name,args:v.put(v.M+0xec,5) if name=='expression' else None
    v.entry(4,77.);assert v.uses==[('targets',v.A,4,n.bits(v.expr))];keep(v)
    # Prepared delay is a stack snapshot; subsequent diagnostic can alter object
    # fields/value but same-mode type remains original, non-same type is reread.
    for typ in [2,3,5]:
        v=VM();v.put(v.M+0xec,typ);v.put(v.V+0x1a4,2);v.put(v.M+0xdc,n.bits(.5))
        def mutate(v,name,args):
            if name=='alert' and args[0] in [0x10115918,0x1011597b,0x1011589c]:
                v.put(v.M+0xec,0xffffffff);v.put(v.entry_sp+16,n.bits(9.5));v.put(v.M+0xdc,n.bits(7.))
        v.hook=mutate;v.entry(6,1.25)
        assert v.uses==[('targets',v.A,6 if typ==5 else 0xffffffff,n.bits(9.5) if typ in [2,5] else 0)];keep(v)
    # Removal decision is not reconsidered after its malformed diagnostic.
    v=VM();v.put(v.V+0x1a4,3)
    v.hook=lambda v,name,args:v.put(v.V+0x1a4,0) if name=='alert' and args[0]==0x101159cd else None
    v.entry();assert ('remove',v.M) in v.events
    assert next(a for a in v.alerts if a[0]==0x101159cd)==(0x101159cd,1,0x101e064c);keep(v)
    expected={a for a in n.ins if 0x10115680<=a<0x101159e6}
    assert expected<=coverage,sorted(hex(a) for a in expected-coverage)
    return dict(result='PASS',cases=cases,steps=steps,full_bodies=1,covered_use_instructions=len(expected),decoder_native=True,
                target_executed=False,scope='Full saved Use instructions; explicit external callbacks, static decoder, nearest/masked FP only')

if __name__=='__main__':print(json.dumps(run()))
