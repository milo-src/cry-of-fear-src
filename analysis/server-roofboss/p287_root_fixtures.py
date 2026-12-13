"""Bounded interpretation of PASS287 root x86 bodies; external calls mocked, no DLL execution."""
from pathlib import Path
import hashlib,json,struct,subprocess,re,importlib.util,itertools
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).parent
vp=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(vp.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('p287_root_vm',vp);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
e=json.loads((P/'p287_root.json').read_text('utf8'));b=Path(e['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==e['binary_sha256']
nt=struct.unpack_from('<I',b,60)[0];o=nt+24;sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0];secs=[struct.unpack_from('<8sIIII',b,o+sz+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for _,vs,rva,rs,rp in secs:
  d=a-base-rva
  if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
 raise ValueError(hex(a))
for f in e['ranges']:
 a=int(f['entry'],16);n=f['bytes'];assert raw(a,n).hex()==f['native_hex'] and hashlib.sha256(raw(a,n)).hexdigest()==f['native_sha256'];assert hashlib.sha256((ROOT/f['source']).read_bytes()).hexdigest()==f['source_sha256']
 asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',e['binary']],text=True);actual=[];pos=a
 for l in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',l)
  if m:at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
  p=l.split('\t')
  if len(p)>=3 and re.fullmatch('[0-9a-f]{8}:',p[0]):actual.append(dict(address='0x'+p[0][:-1],instruction=' '.join(p[2].split())))
 assert pos==a+n and actual==f['instructions'];order=[]
 for i in actual:at=int(i['address'],16);vm.ins[at]=i['instruction'];order.append(at)
 vm.nextpc.update(dict(zip(order,order[1:]+[a+n])))
for p in e['raw']:
 d=bytes.fromhex(p['bytes_hex']);assert raw(int(p['address'],16),len(d))==d and hashlib.sha256(d).hexdigest()==p['sha256']
class NullWrite(Exception):pass
class VM(vm.VM):
 W,V,E,NEW,OWN,READER,G,S=0x20000,0x21080,0x21000,0x30000,0x40000,0x50000,0x60000,0x70000
 def __init__(self):
  super().__init__();self.base_result=1;self.fields_result=0x81234567;self.alloc_result=self.NEW;self.create_result=self.E;self.onbase=None;self.r['ecx']=self.W
  for a,n in[(self.W,0x3a0),(self.V,0x300),(self.NEW,0x3a0),(self.OWN,0x300)]:
   for i in range(n):self.put(a+i,0xa5,1)
  for a,v in[(self.W+4,self.V),(self.V+0x20c,self.E),(self.E+0x7c,0),(self.V+0x19c,0),(self.V+0x1d0,0),(self.V,0x44),(self.G+0x98,self.S),(0x10223188,self.G),(0x10222f9c,0x772f9c),(0x10223044,0x773044)]:self.put(a,v)
 def wr(self,x,v):
  if ('['in x or'ds:'in x) and self.address(x)<0x1000:raise NullWrite(self.address(x))
  super().wr(x,v)
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);result=0xdeadca11;pop=0
  if t==0x772f9c:self.events.append(('create',));result=self.create_result
  elif t==0x773044:self.events.append(('allocate',arg(0),arg(1)));result=self.alloc_result
  elif t in[0x100c19a0,0x100c1ec0]:
   self.events.append(('base',t,self.r['ecx'],arg(0)));assert self.r['ecx']==self.W and arg(0)==self.READER;result=self.base_result;pop=4
   if self.onbase:self.onbase(self)
  elif t in[0x10117010,0x1011adc0]:
   count=4 if t==0x10117010 else 5;self.events.append(('fields',t,self.r['ecx'],*[arg(i)for i in range(count)]));assert self.r['ecx']==self.READER;result=self.fields_result;pop=4*count
  else:raise AssertionError(hex(t))
  self.r.update(eax=result,ecx=0xcccccccc,edx=0xdddddddd);self.r['esp']+=pop
 def execute(self,start):
  self.run(start,{a for a,t in vm.ins.items()if t.startswith('ret')});t=vm.ins[self.pc].split();self.trace.append(self.pc);self.steps+=1;assert self.get(self.r['esp'])==0xdeadbeef;self.r['esp']+=4+(int(t[1],0)if len(t)>1 else 0)

coverage=set();cases=steps=0;counts={}
def record(v,label):
 global cases,steps
 cases+=1;steps+=v.steps;coverage.update(v.trace);counts[label]=counts.get(label,0)+1
 assert (v.r['ebx'],v.r['esi'],v.r['edi'],v.r['ebp'])==(0x11112222,0x33334444,0x55556666,0x9000)

for factory,export,size,vptr in [(0x100685d0,0x1006a290,0xdc,0x101b8184),(0x10068630,0x1006a2a0,0x3a0,0x101b7e08),(0x10068690,0x1006a2b0,0x370,0x101b7adc)]:
 for start,provided,edict,existing,allocok in itertools.product([factory,export],[False,True],[0,VM.E],[0,0x88123456],[False,True]):
  if not edict and existing:continue
  v=VM();v.put(0x8004,v.V if provided else 0);v.put(v.V+0x20c,edict);v.put(v.E+0x7c,existing);v.alloc_result=v.NEW if allocok else 0
  old=bytes(v.mem[v.NEW+i]for i in range(0x3a0));fault=not existing and not allocok
  try:v.execute(start);assert not fault
  except NullWrite as err:assert fault and err.args==(4,)
  assert (v.events[:1]==[('create',)])==(not provided)
  if existing:
   assert not any(x[0]=='allocate'for x in v.events)and v.r['eax']==existing and v.get(0x8004)==v.V
  else:
   assert v.events[-1]==('allocate',edict,size) and v.get(0x8004)==v.alloc_result
   if allocok:assert v.get(v.NEW)==vptr and v.get(v.NEW+4)==v.V and bytes(v.mem[v.NEW+i]for i in range(8,0x3a0))==old[8:]
  if fault:cases+=1;steps+=v.steps;coverage.update(v.trace);counts['factory-null-write']=counts.get('factory-null-write',0)+1
  else:assert v.r['esp']==0x8004;record(v,'factory')
 for start in [factory,export]:
  v=VM();v.put(0x8004,0);v.create_result=0
  try:v.execute(start);raise AssertionError('missing null dereference')
  except KeyError as err:assert err.args==(0x20c,) and v.events==[('create',)]
  cases+=1;steps+=v.steps;coverage.update(v.trace);counts['factory-null-read']=counts.get('factory-null-read',0)+1

for start,kind,label,table,count in [(0x10069660,'restore',0x101b804c,0x10212b30,12),(0x100696a0,'restore',0x101b7d20,0x10212b10,2),(0x100696e0,'save',0x101b804c,0x10212b30,12),(0x10069740,'save',0x101b7d20,0x10212b10,2)]:
 for base_result,fields_result,target,mutate in itertools.product([0,1,0x80000000],[0,1,0xfedcba98],[0,0x88],[False,True]):
  v=VM();v.put(0x8004,v.READER);v.base_result=base_result;v.fields_result=fields_result;v.put(v.V+0x1d0,target)
  if mutate:
   def hook(v):v.put(v.G+0x98,0xfffffff0);v.put(v.V+0x1d0,target+0x20)
   v.onbase=hook
  v.execute(start);assert v.r['esp']==0x8008 and v.r['eax']==(fields_result if base_result else 0)
  if not base_result:assert len(v.events)==1
  elif kind=='restore':assert v.events[1]==('fields',0x10117010,v.READER,label,v.W,table,count)
  else:
   t=target+0x20 if mutate else target;s=0xfffffff0 if mutate else v.S;owner=(s+(t if t else 0x44))&0xffffffff
   assert v.events[1]==('fields',0x1011adc0,v.READER,owner,label,v.W,table,count)
  record(v,kind)
for custom in [0,1,7,12,13,0x80000000,0xffffffff]:
 v=VM();v.put(v.W+0x350,custom);v.execute(0x100686f0);assert v.r['eax']==(custom or 7)and v.r['esp']==0x8004;record(v,'boss-classify')
for owner,flags in itertools.product([0,VM.OWN],[0,8,7,0x100,0x80000008,0xffffffff]):
 v=VM();v.put(v.V+0x19c,owner);v.put(v.OWN+0x228,flags);v.execute(0x10068710);assert v.r['eax']==(12 if owner and flags&8 else 13)and v.r['esp']==0x8004;record(v,'head-classify')
for old in [0,0x7fc01234,0xffffffff]:
 v=VM();v.put(v.V+0xb0,old);v.execute(0x100697a0);assert v.get(v.V+0xb0)==0x42b40000 and v.r['esp']==0x8004;record(v,'yaw')
missing=set(vm.ins)-coverage
assert not missing,[hex(a)for a in sorted(missing)]
report=dict(result='PASS',cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),groups=counts,target_executed=False,limits=['External allocator/create/base serializer/field serializer calls are mocked.','Null accesses are symbolic faults, not real process faults.','Instruction coverage is not original game runtime equivalence.'])
(P/'p287_root_fixtures.md').write_text('# PASS287 root decoded fixtures\n\n```json\n'+json.dumps(report,indent=2)+'\n```\n',encoding='utf8');print(json.dumps(report))

