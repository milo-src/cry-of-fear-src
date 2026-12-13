"""Bounded native CDAudio dispatch fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,re,struct,subprocess
P=Path(__file__).resolve().parent;R=P.parents[1]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
spec=importlib.util.spec_from_file_location('cdaudio_dispatch_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x1010eac0,0x1010eb5b,'cea860077d38c600211d0251bd344c57a086b655109e7d2efac0ed9eff589fcf')]:
    assert hashlib.sha256(raw(start,end-start)).hexdigest()==digest
    packet=R/'analysis/server-cdaudio-entities'/f'{start:08x}.asm'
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
    ED=0x20000;COOKIE=0x97865432
    def __init__(self):
        super().__init__();self.edict=self.ED;self.events=[];self.hook=None;self.formatresult=123
        self.put(0x1021baf4,self.COOKIE)
        for cell,func in [(0x10223068,0x700068),(0x1022303c,0x70003c),(0x10222fec,0x7000ec)]:self.put(cell,func)
        for at in [0x101e1c44,0x101e1c6c,0x101e1c78]:
            value=raw(at,80).split(b'\0')[0].decode('ascii');self.text(at,value)
        assert self.string(0x101e1c44)=='TriggerCDAudio - Track %d out of range\n'
        assert self.string(0x101e1c6c)=='cd pause\n' and self.string(0x101e1c78)=='cd play %3d\n'
    def call(self,target):
        arg=lambda i:self.get(self.r['esp']+4*i);result=0x123abc
        if target==0x700068:name='index';args=[arg(0)];result=self.edict
        elif target==0x1001f160:
            name='format';args=[arg(i) for i in range(3)];assert args[0]==0x7fb8 and args[1]==0x101e1c78
            self.text(args[0],'cd play %3d\n'%n.signed(args[2]));result=self.formatresult
        elif target in [0x7000ec,0x7001ec]:
            name='command';args=[arg(0),self.string(arg(1)),target]
            assert self.r['esp']==(0x7fac if arg(1)==0x101e1c6c else 0x7fa0)
        elif target==0x70003c:
            name='alert';args=[arg(0),arg(1)]
            assert self.r['esp']==0x7fac and arg(2)==0x33334444 # saved ESI, NOT supplied track vararg
        elif target==0x1013dbb3:
            name='cookie';args=[self.r['ecx']];assert args==[self.COOKIE] and self.r['esp']==0x7fb8
        else:raise AssertionError(('unmodeled call',hex(target)))
        self.events.append((name,*args));self.r['eax']=result;self.r['ecx']=0xaabbccdd;self.r['edx']=0x11223344
        if self.hook:self.hook(self,name,args)
    def entry(self,track):
        saved={k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']};self.put(0x8004,track&0xffffffff);self.put(0x8008,0xfaceb00c)
        super().run(0x1010eac0,RET);assert n.ins[self.pc]=='ret';self.trace.append(self.pc);self.steps+=1
        assert {k:self.r[k] for k in saved}==saved and self.get(0x8000)==0xdeadbeef
        self.r['esp']+=4;assert self.r['esp']==0x8004;self.r['esp']+=4;assert self.get(self.r['esp'])==0xfaceb00c
        return self

def run():
    cases=steps=0;covered=set()
    def keep(v,track):
        nonlocal cases,steps
        v.entry(track);cases+=1;steps+=v.steps;covered.update(v.trace);return v
    values=list(range(-3,34))+[-2147483648,2147483647,0x80000001,0xfffffffe,0xffffffff]
    for track,edict in itertools.product(values,[0,VM.ED,0xffffffff]):
        v=VM();v.edict=edict;keep(v,track);signed=n.signed(track&0xffffffff)
        expected=[('index',1)]
        if edict:
            if signed==-1:expected+=[('command',edict,'cd pause\n',0x7000ec)]
            elif 0<=signed<=30:expected+=[('format',0x7fb8,0x101e1c78,track&0xffffffff),('command',edict,'cd play %3d\n'%signed,0x7000ec)]
            else:expected+=[('alert',1,0x101e1c44)]
        assert v.events==expected+[('cookie',v.COOKIE)]
    # Argument is read only after recipient lookup, so engine callback can alter it.
    for original,replacement in [(99,0),(-1,30),(0,-1),(0,31)]:
        v=VM();v.hook=lambda v,name,args:v.put(0x8004,replacement&0xffffffff) if name=='index' else None
        keep(v,original);assert v.events[1][0]==('alert' if replacement==31 else 'command' if replacement==-1 else 'format')
        if replacement==30:assert v.events[2][2]=='cd play  30\n'
    # Recipient is preserved across formatter; fresh ClientCommand cell is fetched later.
    v=VM()
    def swap(v,name,args):
        if name=='format':v.edict=0;v.put(0x10222fec,0x7001ec);v.put(0x8004,7)
    v.hook=swap;keep(v,12);assert v.events[-2]==('command',v.ED,'cd play  12\n',0x7001ec)
    # Formatter return value is ignored; command call follows even negative return.
    for result in [0,-1,0x80000000]:
        v=VM();v.formatresult=result&0xffffffff;keep(v,3)
        assert v.events[-2]==('command',v.ED,'cd play   3\n',0x7000ec)
    assert covered==set(n.ins),[hex(a) for a in set(n.ins)-covered]
    return dict(result='PASS',cases=cases,steps=steps,primary_bytes=155,covered_instructions=len(covered),target_executed=False,
        limitations='Engine callbacks, known formatter and security-cookie routine mocked; missing diagnostic %d vararg observed as saved ESI, not evaluated. No original DLL, network, command execution or audio playback.')
if __name__=='__main__':print(json.dumps(run()))
