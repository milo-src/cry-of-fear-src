"""PASS268 CVar control instruction fixtures; original DLL is never executed."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util,math
ROOT=Path(__file__).resolve().parents[2]
VM_PATH=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
SPEC=importlib.util.spec_from_file_location('cvar_control_vm',VM_PATH)
vm=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x101128b0:0x1011292b,0x10114550:0x10114678}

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
 M,V,N,G,S=0x30000,0x40000,0x41000,0x50000,0x60000
 def __init__(self,active=False,typ=3,delay=1.,name=True,mut='',old='old'):
  super().__init__();self.mut=mut;self.old=old;self.typ=typ
  self.r['ecx']=self.M;self.put(self.M,0x31000);self.put(0x31008,0x700008);self.put(self.M+4,self.V)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(0x10222fe4,0x700039);self.put(0x10223030,0x700058);self.put(0x1021baf4,0x13572468);self.put(0x101a1370,0)
  for pev,flag,nm,msg in [(self.V,0x80000 if active else 0,0x10 if name else 0,0x30),(self.N,0x55aa55aa,0x50,0x70)]:
   self.put(pev+0x1a4,flag);self.put(pev+0x1d4,nm);self.put(pev+0x1d8,msg);self.put(pev+0x1c0,vm.bits(delay))
  for off,s in [(0,'empty'),(0x10,'cv_old'),(0x30,'new'),(0x50,'cv_fresh'),(0x70,'fresh')]:self.text(self.S+off,s)
  self.text(0x61000,old);self.text(self.M+0xdc,'saved')
  for i in range(len('saved')+1,256):self.put(self.M+0xdc+i,0xa5,1)
  for i,x in enumerate([0xf111,0xf222,typ,0x7fc00000]):self.put(0x8004+4*i,x)
  self.put(0x8014,0x76543210)
 def flags(self):return self.get(self.get(self.M+4)+0x1a4)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)
  while pc not in stops:
   if vm.ins[pc].startswith('jb '):
    self.trace.append(pc);self.steps+=1;pc=int(vm.ins[pc].split()[1],16)if self.c else vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc});pc=self.pc
  self.pc=pc;return self
 def call(self,target):
  sp=self.r['esp'];arg=lambda i:self.get(sp+4*i);stage=''
  if target==0x100183a0:
   stage='gate';t,state=arg(0),arg(1);self.events.append((stage,t,state));self.r['esp']+=8
   self.r['eax']=0 if(t==0 and state==0)or(t==1 and state!=0)else 1
  elif target==0x700058:
   stage='get';self.events.append((stage,arg(0),self.string(arg(0))));self.r['eax']=0x61000
  elif target==0x1016f700:
   stage='copy';dst,src,count=arg(0),arg(1),arg(2);self.events.append((stage,dst,src,count))
   # Explicit strncpy mock: count-bound copy, zero-pad only after an encountered NUL.
   ended=False
   for i in range(count):
    x=0 if ended else self.get(src+i,1);self.put(dst+i,x,1);ended=ended or x==0
   self.r['eax']=dst
  elif target==0x1001f160:
   stage='format';dst,fmt,name,value=[arg(i)for i in range(4)]
   self.events.append((stage,fmt,name,value,self.flags()))
   text=self.string(name)+(' "'+self.string(value)+'"\n'if fmt==0x101e4158 else' '+self.string(value)+'\n')
   assert fmt in(0x101e4158,0x101e4164)and len(text)<256
   self.text(dst,text);self.r['eax']=len(text)
  elif target==0x700008:
   stage='schedule';self.events.append((stage,self.r['ecx'],arg(0),self.flags()));self.r['esp']+=4;self.r['eax']=0x5555
  elif target==0x700039:
   stage='server';self.events.append((stage,self.string(arg(0)),self.flags()));self.r['eax']=0x7777
  elif target==0x1013dbb3:
   stage='cookie';self.events.append((stage,self.r['ecx']));assert self.r['ecx']==0x13572468;self.r['eax']=0x8888
  else:raise AssertionError(('unmodeled',hex(target)))
  if self.mut==stage or (self.mut=='gate_zero' and stage=='gate'):
   self.put(self.M+4,self.N)
   if stage=='gate':
    self.put(self.N+0x1a4,0 if state else 0x80000)
    if self.mut=='gate_zero':self.put(self.N+0x1d4,0)
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set();ret={0x1011292a,0x10114675}
 def go(v,start):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ret)
  assert before=={r:v.r[r]for r in before} and v.get(v.r['esp'])==0xdeadbeef and v.get(0x8014)==0x76543210
  assert vm.ins[v.pc]==('ret'if start==0x101128b0 else'ret 0x10')
  v.r['esp']+=4 if start==0x101128b0 else 20
  assert v.events[-1]==('cookie',0x13572468)
  cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 for active,typ,delay,name in itertools.product([False,True],[0,1,2,3,4,0x80000000,0xffffffff],[-1.,-0.,1.,float('inf'),float('nan')],[False,True]):
  v=go(VM(active,typ,delay,name),0x10114550);names=[x[0]for x in v.events]
  allowed=name and not((typ==0 and not active)or(typ==1 and active))
  if not name:assert names==['cookie']
  elif not allowed:assert names==['gate','cookie']
  elif active:
   assert names==['gate','format','server','cookie'];assert v.events[1][1:4]==(0x101e4158,v.S+0x10,v.M+0xdc)
   assert v.events[2]==('server','cv_old "saved"\n',0)and v.flags()==0
  else:
   scheduled=not math.isnan(delay)and delay>=0
   assert names==['gate','get','copy','format']+(['schedule']if scheduled else[])+['server','cookie']
   assert v.events[2]==('copy',v.M+0xdc,0x61000,256)and v.string(v.M+0xdc)=='old'
   assert v.events[3][1:4]==(0x101e4158,v.S+0x10,v.S+0x30)
   assert v.events[-2]==('server','cv_old "new"\n',0x80000)and v.flags()==0x80000
   if scheduled:assert v.events[4]==('schedule',v.M,vm.bits(delay),0x80000)
 for active in [False,True]:
  v=go(VM(active),0x101128b0)
  assert [x[0]for x in v.events]==(['format','server','cookie']if active else['cookie'])
  if active:assert v.events[0][1:4]==(0x101e4164,v.S+0x10,v.M+0xdc)and v.events[1]==('server','cv_old saved\n',0x80000)
  assert v.flags()==0
 # Mutation after formatter and after server distinguishes Think's late clear from Use's pre-send state write.
 for entry in [0x101128b0,0x10114550]:
  for stage in ['format','server']:
   v=go(VM(True,mut=stage),entry);assert v.get(v.M+4)==v.N
   expected=(0x55aa55aa&~0x80000)if(entry==0x101128b0 or stage=='format')else 0x55aa55aa
   assert v.flags()==expected
 # Activation rereads own fields after get/copy callbacks; scheduling may mutate after the state bit is set.
 for stage in ['get','copy','schedule']:
  v=go(VM(False,mut=stage),0x10114550)
  fmt=next(e for e in v.events if e[0]=='format')
  assert fmt[2:4]==((v.S+0x50,v.S+0x70)if stage!='schedule'else(v.S+0x10,v.S+0x30))
  assert v.flags()==(0x55aa55aa if stage=='schedule'else 0x55aa55aa|0x80000)
 # count256 copy does not add a terminator when input has 256 or more nonzero bytes.
 for length in [0,255,256,300]:
  v=go(VM(False,delay=-1,old='X'*length),0x10114550)
  data=bytes(v.get(v.M+0xdc+i,1)for i in range(256));assert data==b'X'*min(length,256)+b'\0'*max(0,256-length)
 # Gate consumes the initial bit once; fresh pev/bit/name select the subsequent action.
 for active,mutation in itertools.product([False,True],['gate','gate_zero']):
  v=go(VM(active,typ=3,delay=-1,mut=mutation),0x10114550)
  assert v.events[0]==('gate',3,0x80000 if active else 0)
  assert sum(e[0]=='gate'for e in v.events)==1
  fmt=next(e for e in v.events if e[0]=='format')
  assert fmt[2]==v.S+(0 if mutation=='gate_zero'else 0x50)
  assert ('get'in[e[0]for e in v.events])==active
  assert fmt[3]==(v.S+0x70 if active else v.M+0xdc)
  assert v.flags()==(0x80000 if active else 0)
 assert covered==set(vm.ins),sorted(set(vm.ins)-covered)
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),body_sha256=hashes,limits='Two complete native control bodies interpreted with gate, cvar getter, strncpy, formatter, scheduler, ServerCommand and cookie helpers mocked. No command execution, CRT overflow proof, actual scheduler/reentry or game-equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))

