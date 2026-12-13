"""PASS264 Save/Restore instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2]
SPEC=importlib.util.spec_from_file_location('trigger_change_save_vm',ROOT/'analysis/server-customdecal-senders/native_vm.py')
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1010f770:0x1010f7a1,0x1010f7b0:0x1010f7e1,0x1010ff70:0x1010ffcf,0x1010ffd0:0x1011002f}
META={0x1010f770:(True,0x101e3d84,0x1021a3a0),0x1010ff70:(False,0x101e3d84,0x1021a3a0),0x1010f7b0:(True,0x101e3eec,0x1021a3b0),0x1010ffd0:(False,0x101e3eec,0x1021a3b0)}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 assert raw(0x1021a3a0,32).hex()=='01000000a4fe1d10ec0000000100000001000000b4fe1d10ec00000001000000'
 vm.ins.clear();vm.nextpc.clear()
 for a,end in BOUNDS.items():
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):vm.ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))

class VM(vm.VM):
 def __init__(self):
  super().__init__();self.obj=0x30000;self.pev=0x20000;self.newpev=0x21000;self.context=0x40000;self.newcontext=0x41000;self.g=0x50000;self.newg=0x51000;self.base_result=1;self.derived_result=1;self.reentrant=False;self.name=0
  for off in range(0,0xf8,4):self.put(self.obj+off,0xa5a50000+off)
  self.put(self.obj+4,self.pev);self.put(self.pev,0x123);self.put(self.pev+0x1d0,0x111)
  self.put(self.newpev,0x456);self.put(self.newpev+0x1d0,0)
  self.put(0x10223188,self.g);self.put(self.g+0x98,0x60000);self.put(self.newg+0x98,0xfffffff0)
  self.put(0x8004,self.context);self.put(0x8008,0x76543210);self.r['ecx']=self.obj
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx']
  if target in (0x10102850,0x10102ac0):
   self.events.append(('base',target,cx,self.get(sp)))
   if self.reentrant:
    self.put(0x8004,self.newcontext);self.put(self.obj+4,self.newpev);self.put(0x10223188,self.newg);self.put(self.newpev+0x1d0,self.name)
   self.r['esp']+=4;self.r['eax']=self.base_result
  elif target==0x10117010:
   self.events.append(('read',cx,*[self.get(sp+4*i)for i in range(4)]));self.r['esp']+=16;self.r['eax']=self.derived_result
  elif target==0x1011adc0:
   self.events.append(('write',cx,*[self.get(sp+4*i)for i in range(5)]));self.r['esp']+=20;self.r['eax']=self.derived_result
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000

RETURNS={0x1010f784,0x1010f79e,0x1010f7c4,0x1010f7de,0x1010ff87,0x1010ffbc,0x1010ffcc,0x1010ffe7,0x1011001c,0x1011002c}
def run():
 prepare();cases=steps=0
 for entry,base_result,derived_result,name,reentrant in itertools.product(BOUNDS,[0,1,0x80000000,0xffffffff],[0,1,0x80000001,0xffffffff],[0,1,0x80000000,0xffffffff],[False,True]):
  restore,block,table=META[entry]
  v=VM();v.base_result=base_result;v.derived_result=derived_result;v.reentrant=reentrant;v.name=name;v.put(v.pev+0x1d0,name)
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};oldfields=[v.get(v.obj+o)for o in [0xec]]
  v.run(entry,RETURNS)
  assert {r:v.r[r]for r in before}==before and vm.ins[v.pc]=='ret 0x4' and v.get(v.r['esp'])==0xdeadbeef
  # Apply actual RET4 stack effect after checking its encoded instruction boundary.
  v.r['esp']+=8;assert v.r['esp']==before['esp']+8 and v.get(0x8008)==0x76543210
  expected_context=v.newcontext if reentrant else v.context
  assert v.get(0x8004)==expected_context
  assert [v.get(v.obj+o)for o in [0xec]]==oldfields
  parent=0x10102850 if restore else 0x10102ac0
  assert v.events[0]==('base',parent,v.obj,v.context)
  assert v.r['eax']==(derived_result if base_result else 0)
  if not base_result:assert len(v.events)==1
  elif restore:
   assert v.events==[('base',parent,v.obj,v.context),('read',expected_context,block,v.obj,table,1)]
  else:
   label=((0xfffffff0 if reentrant else 0x60000)+(name or (0x456 if reentrant else 0x123)))&0xffffffff
   assert v.events==[('base',parent,v.obj,v.context),('write',v.context,label,block,v.obj,table,1)]
  cases+=1;steps+=v.steps+1
 return dict(result='PASS',cases=cases,native_subset_steps=steps,limits='Four complete saved native wrappers plus RET4 effect, independent original PE byte matching and exact32 bytes for two one-record descriptor tables. CBaseDelay and generic reader/writer are explicit mocks. Tests establish wrapper order/ABI/full EAX/fresh reads, not full base restoration, serializer internals, save-file validity, or original DLL execution.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
