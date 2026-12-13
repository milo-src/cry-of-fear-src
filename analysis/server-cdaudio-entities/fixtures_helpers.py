"""Full bounded native CDAudio play/remove fixtures; original PE is read/disassembled, never loaded.
External resolver/virtual callbacks explicitly mocked; no game equivalence claim.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,re,struct,subprocess
P=Path(__file__).resolve().parent;R=Path(__file__).resolve().parents[2]
VP=R/'analysis/server-customdecal-senders/native_vm.py';VMSHA='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VP.read_bytes()).hexdigest()==VMSHA
spec=importlib.util.spec_from_file_location('cdaudio_helpers_vm',VP);n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];op=nt+24;base=struct.unpack_from('<I',b,op+28)[0];sh=op+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i) for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,size):
    for s in sections:
        d=a-base-s[2]
        if 0<=d and d+size<=s[3]:return b[s[4]+d:s[4]+d+size]
    raise AssertionError(hex(a))
for start,end,digest in [(0x1010eaa0,0x1010eabf,'fcd23001fc44ce529af847fdbd9f2be48a7e01dbe35682375819d142700125b2'),(0x1010eb60,0x1010eb86,'bac65803e2694133ab7b174d6a09aa10b2eb5c102d5012268b4862bc66a46e19')]:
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
RET={a for a,t in n.ins.items()if t.startswith('ret')}
class VM(n.VM):
 def __init__(self,value,mutation):
  super().__init__();self.M=0x20000;self.V=0x21000;self.r['ecx']=self.M;self.mutation=mutation
  self.put(self.M+4,self.V);self.put(self.V+0x164,n.bits(value));self.put(self.M+0x7c,0x77777777);self.put(0x8004,0xc0ffee)
 def call(self,target):
  arg=self.get(self.r['esp'])
  if target==0x1010eac0:
   self.events.append(('dispatch',arg,self.get(self.M+0x7c)))
   if self.mutation=='dispatch':self.put(self.M+4,0x22000);self.put(0x22164,n.bits(7.));self.put(self.M+0x7c,0x55555555)
  elif target==0x10119900:
   self.events.append(('remove',arg,self.get(self.M+0x7c)))
   if self.mutation=='remove':self.put(self.M+0x7c,0x88888888)
  else:raise AssertionError(hex(target))
  self.r.update(eax=0x13572468,ecx=0xaabbccdd,edx=0x99887766)
 def entry(self,start):
  saved={k:self.r[k]for k in ['esp','ebp','ebx','esi','edi']};self.run(start,RET);self.trace.append(self.pc);self.steps+=1
  assert n.ins[self.pc]=='ret' and {k:self.r[k]for k in saved}==saved
  assert self.get(self.r['esp'])==0xdeadbeef and self.get(0x8004)==0xc0ffee;self.r['esp']+=4
  return self

def run():
 cases=steps=0;covered=set()
 # Hand-selected float32 conversion boundaries, explicit expected signed DWORDs.
 values=[(-1.9,0xffffffff),(-1.,0xffffffff),(-.9,0),(-0.,0),(0.,0),(.9,0),(1.9,1),(29.9,29),(30.9,30),(31.,31),(-2.,0xfffffffe),(2147483520.,0x7fffff80),(2147483648.,0x80000000),(-2147483648.,0x80000000),(-2147483904.,0x80000000),(float('nan'),0x80000000),(float('inf'),0x80000000),(-float('inf'),0x80000000)]
 for start,(value,converted),mutation in itertools.product([0x1010eaa0,0x1010eb60],values,['none','dispatch','remove']):
  v=VM(value,mutation).entry(start);trigger=start==0x1010eb60
  before_remove=0 if trigger else 0x55555555 if mutation=='dispatch'else 0x77777777
  assert v.events==[('dispatch',converted,0x77777777),('remove',v.M,before_remove)]
  assert v.get(v.M+0x7c)==(0x88888888 if mutation=='remove'else before_remove)
  # Return incidental removeEAX retained; no success or invalid-track gate in these wrappers.
  assert v.r['eax']==0x13572468
  cases+=1;steps+=v.steps;covered.update(v.trace)
 assert covered==set(n.ins)
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),primary_bytes=69,target_executed=False,limits='Two native wrappers interpreted with track dispatcher/removal mocked. CVTTSS2SI masked-invalid results and truncation modeled; no unmasked FP traps, actual removal or recursive callback execution.')
if __name__=='__main__':print(json.dumps(run()))
