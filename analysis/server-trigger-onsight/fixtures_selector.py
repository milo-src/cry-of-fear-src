"""Full bounded native OnSight selector fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,re,struct,subprocess
P=Path(__file__).resolve().parent;R=Path(__file__).resolve().parents[2]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
spec=importlib.util.spec_from_file_location('onsight_selector_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x10115b30,0x10115c2b,'8c8f42ccb729a61ff3b398fc74edd7457c34c8572f24b5879d84c16f2fb9e78d'),(0x10115c30,0x10115c7d,'c95f0726b7e5c06bdbf7b6a455bed663133cca9ef68acca821f4a9243d518511')]:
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
    M,V,G,S,O,T,U=range(0x20000,0x27000,0x1000)
    def __init__(self):
        super().__init__();self.r['ecx']=self.M;self.queue=[];self.hook=None
        for at,x in [(self.M+4,self.V),(0x10223188,self.G),(self.G+0x98,self.S),(self.V+0x1d4,0x11),(self.V+0x1d8,0x22),(0x1022303c,0x70003c)]:self.put(at,x)
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i)
        names={0x10118590:'name',0x10118460:'class',0x10109a20:'visible',0x70003c:'alert'}
        assert target in names;name=names[target];args=[arg(0),arg(1)]
        if name=='visible':args=[self.r['ecx']]+args
        assert self.queue,('unexpected',name,args)
        expected,result=self.queue.pop(0);assert name==expected,(name,expected)
        self.events.append((name,*args));self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        if self.hook:self.hook(self,name,args)
        if name=='visible':self.r['esp']+=8
    def entry(self):
        saved={k:self.r[k]for k in ['esp','ebp','ebx','esi','edi']};self.put(self.r['esp']+4,0xf00dcafe)
        super().run(0x10115b30,RET);self.trace.append(self.pc);self.steps+=1
        assert n.ins[self.pc]=='ret' and {k:self.r[k]for k in saved}==saved
        assert self.get(self.r['esp'])==0xdeadbeef and self.get(self.r['esp']+4)==0xf00dcafe and not self.queue
        self.r['esp']+=4;return self

def run():
    cases=steps=0;covered=set()
    def keep(v,result,events):
        nonlocal cases,steps
        v.entry();assert v.r['eax']==result,(hex(v.r['eax']),hex(result));assert v.events==events,(v.events,events)
        cases+=1;steps+=v.steps;covered.update(v.trace)
    for observer_named in [False,True]:
        oname='name'if observer_named else 'class';oarg=VM.S+0x11 if observer_named else 0x101a2130
        v=VM();v.put(v.V+0x1d4,0x11 if observer_named else 0);v.queue=[(oname,0)]
        ev=[(oname,0,oarg)]
        if not observer_named:v.queue.append(('alert',0xffffffff));ev.append(('alert',4,0x101e3074))
        keep(v,0,ev)
        for direct_return in [0,1,0x100,0x80000000,0xffffffff]:
            v=VM();v.put(v.V+0x1d4,0x11 if observer_named else 0);v.put(v.V+0x1d8,0)
            v.queue=[(oname,v.O),('visible',direct_return)]
            keep(v,direct_return,[(oname,0,oarg),('visible',v.M,v.O,v.M)])
        for mode in ['name','class']:
            for returned in [[],[0],[1],[0x100],[0x80000000],[0,0],[0,1],[0,0x80000000]]:
                v=VM();v.put(v.V+0x1d4,0x11 if observer_named else 0)
                q=[(oname,v.O)];ev=[(oname,0,oarg)];targets=[v.T,v.U]
                if mode=='class':q.append(('name',0));ev.append(('name',0,v.S+0x22))
                q.append((mode,targets[0]if returned else 0));ev.append((mode,0,v.S+0x22))
                if mode=='name' and not returned:q.append(('class',0));ev.append(('class',0,v.S+0x22))
                result=0
                for i,x in enumerate(returned):
                    q.append(('visible',x));ev.append(('visible',v.M,v.O,targets[i]))
                    if x:result=1;break
                    q.append((mode,targets[i+1]if i+1<len(returned)else 0));ev.append((mode,targets[i],v.S+0x22))
                v.queue=q;keep(v,result,ev)
    # First name observer callback can change own pev, message, pool; observer pointer remains saved.
    v=VM();v.put(0x501d8,0);v.queue=[('name',v.O),('visible',0x80000000)]
    def observer(v,name,args):
        if name=='name':v.put(v.M+4,0x50000);v.put(v.G+0x98,0x60000)
    v.hook=observer;keep(v,0x80000000,[('name',0,v.S+0x11),('visible',v.M,v.O,v.M)])
    # First target-name miss changes message/pool before classname fallback; fresh reads even if message now0.
    for newmsg in [0,0x77,0xfffffff0]:
        v=VM();v.queue=[('name',v.O),('name',0),('class',0)]
        def fallback(v,name,args):
            if len(v.events)==2:v.put(v.G+0x98,0xfffffff0);v.put(v.V+0x1d8,newmsg)
        v.hook=fallback;keep(v,0,[('name',0,v.S+0x11),('name',0,v.S+0x22),('class',0,(0xfffffff0+newmsg)&0xffffffff)])
    # Both enumeration loops reread pool/message after predicate; no mode switch when a named list exhausts.
    for mode in ['name','class']:
        v=VM();q=[('name',v.O)];ev=[('name',0,v.S+0x11)]
        if mode=='class':q.append(('name',0));ev.append(('name',0,v.S+0x22))
        q += [(mode,v.T),('visible',0),(mode,v.U),('visible',1)]
        ev += [(mode,0,v.S+0x22),('visible',v.M,v.O,v.T),(mode,v.T,0x60077),('visible',v.M,v.O,v.U)]
        def mutate(v,name,args):
            if name=='visible':v.put(v.M+4,0x50000);v.put(0x501d8,0x77);v.put(v.G+0x98,0x60000)
        v.queue=q;v.hook=mutate;keep(v,1,ev)
    # Aliased observer/target/trigger are accepted without a special exclusion.
    for obs,target in [(VM.M,VM.M),(VM.T,VM.T),(VM.T,VM.M)]:
        v=VM();v.queue=[('name',obs),('name',target),('visible',1)]
        keep(v,1,[('name',0,v.S+0x11),('name',0,v.S+0x22),('visible',v.M,obs,target)])
    assert set(n.ins)<=covered,[hex(a)for a in set(n.ins)-covered]
    return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(n.ins),body_ranges=2,target_executed=False,limits='Original instructions interpreted with resolver, predicate and engine callbacks explicitly mocked; no original DLL execution or whole-game equivalence.')
if __name__=='__main__':print(json.dumps(run()))
