"""PASS280 five weapon Save/Restore pairs instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('weapon_persistence_c_vm',ROOT/'analysis/server-customdecal-senders/native_vm.py')
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
EVIDENCE=Path(__file__).with_name('audit-c.json')
if not EVIDENCE.exists():EVIDENCE=Path(__file__).with_name('audit-c.json')
DATA=json.loads(EVIDENCE.read_text(encoding='utf8'))
BOUNDS={int(r['entry'],16):int(r['end_exclusive'],16)for r in DATA['ranges']}
META={int(c[k],16):(k=='restore',int(c['block'],16),int(c['descriptor'],16),c['count'])for c in DATA['classes']for k in ['save','restore']}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
 sections=[struct.unpack_from('<8sIIII',b,nt+24+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 for pin in DATA['raw']:
  d=raw(int(pin['address'],16),pin['size']);assert d.hex()==pin['bytes_hex'] and hashlib.sha256(d).hexdigest()==pin['sha256']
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
  super().__init__();self.obj=0x30000;self.pev=0x20000;self.newpev=0x21000;self.context=0x40000;self.newcontext=0x41000;self.g=0x50000;self.newg=0x51000;self.base_result=1;self.derived_result=1;self.reentrant=False;self.name=0;self.newname=0
  for off in range(0,0x220,4):self.put(self.obj+off,0xa5a50000+off)
  self.put(self.obj+4,self.pev);self.put(self.pev,0x123);self.put(self.pev+0x1d0,0x111)
  self.put(self.newpev,0x456);self.put(self.newpev+0x1d0,0)
  self.put(0x10223188,self.g);self.put(self.g+0x98,0x60000);self.put(self.newg+0x98,0xfffffff0)
  self.put(0x8004,self.context);self.put(0x8008,0x76543210);self.r['ecx']=self.obj
 def call(self,target):
  sp=self.r['esp'];cx=self.r['ecx']
  if target in (0x1011e7a0,0x1011ede0):
   self.events.append(('base',target,cx,self.get(sp)))
   if self.reentrant:
    self.put(0x8004,self.newcontext);self.put(self.obj+4,self.newpev);self.put(0x10223188,self.newg);self.put(self.newpev+0x1d0,self.newname)
   self.r['esp']+=4;self.r['eax']=self.base_result
  elif target==0x10117010:
   self.events.append(('read',cx,*[self.get(sp+4*i)for i in range(4)]));self.r['esp']+=16;self.r['eax']=self.derived_result
  elif target==0x1011adc0:
   self.events.append(('write',cx,*[self.get(sp+4*i)for i in range(5)]));self.r['esp']+=20;self.r['eax']=self.derived_result
  else:raise AssertionError(('unmodeled call',hex(target)))
  self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000

def run():
 prepare();cases=steps=0;covered=set();returns={p for p,t in vm.ins.items()if t=='ret 0x4'}
 for entry,br,dr,name,reentrant,pool in itertools.product(BOUNDS,[0,1,0x80000000,0xffffffff],[0,1,0x80000001,0xffffffff],[0,1,0x80000000,0xffffffff],[False,True],[0,0x60000,0xfffffff0]):
  restore,block,table,count=META[entry];v=VM();v.base_result=br;v.derived_result=dr;v.reentrant=reentrant;v.name=name;v.newname=0 if name else 0xffffffff
  v.put(v.pev+0x1d0,name);v.put(v.g+0x98,pool);v.put(v.newg+0x98,(pool+0x80000010)&0xffffffff)
  initial={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};old=[v.get(v.obj+o)for o in range(8,0x220,4)]
  v.run(entry,returns);assert {r:v.r[r]for r in initial}==initial
  assert vm.ins[v.pc]=='ret 0x4';covered.update(v.trace);covered.add(v.pc)
  retip=v.get(v.r['esp']);v.r['esp']+=8;assert retip==0xdeadbeef and v.r['esp']==0x8008 and v.get(0x8008)==0x76543210
  assert old==[v.get(v.obj+o)for o in range(8,0x220,4)]
  ctx=v.newcontext if reentrant else v.context;assert v.get(0x8004)==ctx
  parent=0x1011e7a0 if restore else 0x1011ede0;expected=[('base',parent,v.obj,v.context)]
  if br:
   if restore:expected.append(('read',ctx,block,v.obj,table,count))
   else:
    h=v.newname if reentrant else name;cl=0x456 if reentrant else 0x123;s=(pool+0x80000010)&0xffffffff if reentrant else pool
    expected.append(('write',v.context,(s+(h or cl))&0xffffffff,block,v.obj,table,count))
  assert v.events==expected and v.r['eax']==(dr if br else 0)
  cases+=1;steps+=v.steps+1
 assert covered==set(vm.ins)
 return dict(result='PASS',cases=cases,steps=steps,bodies=10,bytes=720,covered_instructions=len(covered),total_instructions=len(vm.ins),target_executed=False)
if __name__=='__main__':print(json.dumps(run(),indent=2))
