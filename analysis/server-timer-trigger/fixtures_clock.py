"""PASS272 CRT clock instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('crt_clock_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x10174f1b:0x10174f37,0x10174da4:0x10174e52}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))

 return hashes

class VM(vm.VM):
 BUF,ERR,COOKIE=0x30000,0x40000,0x76543210
 def __init__(self,hms=(0,0,0),buffer=True,size=9):
  super().__init__();self.hms=hms
  self.put(0x1021baf4,self.COOKIE);self.put(0x101a1104,0x770004)
  self.put(0x8004,self.BUF if buffer else 0);self.put(0x8008,size);self.put(0x800c,0x12345678)
  for i in range(16):self.put(self.BUF+i,0xa5,1)
  self.put(self.ERR,0xf00d)
 def run(self,pc,stop):
  allpcs=set(vm.ins)
  while pc not in stop:
   text=vm.ins[pc];op,_,tail=text.partition(' ')
   if op in ('div','not','leave','jae','neg'):
    self.trace.append(pc);self.steps+=1;nxt=vm.nextpc[pc]
    if op=='div':
     dividend=(self.r['edx']<<32)|self.r['eax'];divisor=self.rd(tail);assert divisor
     q,r=divmod(dividend,divisor);assert q<=0xffffffff
     self.r['eax']=q;self.r['edx']=r
    elif op=='not':self.wr(tail,~self.rd(tail))
    elif op=='neg':
     x=self.rd(tail);self.wr(tail,-x);self.flag(0,x,self.width(tail))
    elif op=='leave':self.r['esp']=self.r['ebp'];self.r['ebp']=self.get(self.r['esp']);self.r['esp']+=4
    elif op=='jae' and not self.c:nxt=int(tail,16)
    pc=nxt
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def finish(self):
  assert vm.ins[self.pc]=='ret';self.trace.append(self.pc);self.steps+=1
  ip=self.get(self.r['esp']);self.r['esp']+=4;assert ip==0xdeadbeef
 def call(self,target):
  if target==0x10174da4:
   before=self.r['esp'];self.invoke(target,{0x10174e51});assert self.r['esp']==before
   # Historical invoke applies RET stack effects; retain explicit RET coverage and return-IP assertion.
   assert self.get(before-4)==0xdeadbeef
   self.trace.append(0x10174e51);self.steps+=1
   return
  if target==0x770004:
   p=self.get(self.r['esp']);self.events.append(('GetLocalTime',p));self.r['esp']+=4
   words=[2001,12,3,31,*self.hms,987]
   for i,x in enumerate(words):self.put(p+2*i,x,2)
   self.r['eax']=0xabcdef01
  elif target==0x10175fa9:self.events.append(('errno',));self.r['eax']=self.ERR
  elif target==0x1016fa52:self.events.append(('invalid',self.get(self.ERR)));self.r['eax']=0xfedcba98
  elif target==0x1013dbb3:
   assert self.r['ecx']==self.COOKIE;return
  else:raise AssertionError(('unmodeled',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};args=[v.get(0x8004+4*i)for i in range(3)]
  v.run(start,{0x10174f36,0x10174e51});assert before=={r:v.r[r]for r in before}
  v.finish();assert v.r['esp']==0x8004 and args==[v.get(0x8004+4*i)for i in range(3)]
  covered.update(v.trace);cases+=1;steps+=v.steps;return v
 for hms in itertools.product([0,1,9,10,12,19,23],[0,1,9,10,30,59],[0,1,9,10,30,59]):
  for entry in BOUNDS:
   v=go(VM(hms),entry);assert v.string(v.BUF)=='%02d:%02d:%02d'%hms
   assert v.r['eax']==(v.BUF if entry==0x10174f1b else 0)
   assert v.get(v.ERR)==0xf00d and [x[0]for x in v.events]==['GetLocalTime']
   assert all(v.get(v.BUF+i,1)==0xa5 for i in range(9,16))
 for buffer,size in itertools.product([False,True],[0,1,2,8,9,10,0x7fffffff,0xffffffff]):
  v=go(VM((23,59,59),buffer,size),0x10174da4)
  if buffer and size>=9:
   assert v.r['eax']==0 and v.string(v.BUF)=='23:59:59' and v.get(v.ERR)==0xf00d
  else:
   err=34 if buffer and size else 22
   assert v.r['eax']==err and v.get(v.ERR)==err and v.events==[('errno',),('invalid',err)]
   assert v.get(v.BUF,1)==(0 if buffer and size else 0xa5)
   assert all(v.get(v.BUF+i,1)==0xa5 for i in range(1,16))
 v=go(VM(buffer=False),0x10174f1b);assert v.r['eax']==0 and v.get(v.ERR)==22
 assert covered==set(vm.ins),[hex(x)for x in set(vm.ins)-covered]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),body_sha256=hashes,limits='Two full native CRT support bodies interpreted; GetLocalTime, errno storage, invalid-parameter and cookie helpers mocked. No target execution, OS time zone validation, CRT source reconstruction or new catalog credit.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

