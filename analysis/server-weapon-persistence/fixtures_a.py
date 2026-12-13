"""PASS280 group A: bounded actual-instruction fixtures; explicit external mocks."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('p280_a_immutable_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
def prepare():
 e=json.loads((P/'audit-a.json').read_text('utf8'));b=Path(e['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==e['binary_sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0';o=nt+24;assert struct.unpack_from('<H',b,o)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0];secs=[struct.unpack_from('<8sIIII',b,o+sz+i*40)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in secs:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 vm.ins.clear();vm.nextpc.clear()
 for r in e['ranges']:
  a=int(r['entry'],16);end=int(r['end_exclusive'],16);data=raw(a,end-a);assert data.hex()==r['native_hex'] and hashlib.sha256(data).hexdigest()==r['native_sha256']
  assert hashlib.sha256((ROOT/r['source']).read_bytes()).hexdigest()==r['source_sha256']
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',e['binary']],text=True);actual=[];pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):actual.append({'address':hex(int(fs[0][:-1],16)),'instruction':' '.join(fs[2].split())})
  assert pos==end and actual==r['instructions'];order=[]
  for x in actual:at=int(x['address'],16);vm.ins[at]=x['instruction'];order.append(at)
  vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for x in e['raw']:
  data=bytes.fromhex(x['bytes_hex']);assert raw(int(x['address'],16),len(data))==data and hashlib.sha256(data).hexdigest()==x['sha256']
 return e
class VM(vm.VM):
 M,V,V2,C,C2,G,G2=0x30000,0x40000,0x41000,0x50000,0x51000,0x60000,0x61000
 def __init__(self,body,base_result,derived_result,name,classname,mutations):
  super().__init__();self.body=body;self.base_result=base_result;self.derived_result=derived_result;self.name=name;self.classname=classname;self.mutations=mutations;self.reads=[];self.writes=[];self.in_mock=False;self.record=False
  for a,v in[(self.M+4,self.V),(self.V,classname),(self.V+0x1d0,name),(self.V2,classname^0x456),(self.V2+0x1d0,name),(0x10223188,self.G),(self.G+0x98,0x70000),(self.G2+0x98,0xfffffff0),(0x8004,self.C),(0x8008,0x76543210)]:self.put(a,v)
  self.r['ecx']=self.M;self.record=True
 def get(self,a,n=4):
  if getattr(self,'record',False) and not self.in_mock:self.reads.append((a,n))
  return super().get(a,n)
 def put(self,a,v,n=4):
  if getattr(self,'record',False) and not self.in_mock:self.writes.append((a,v&((1<<(8*n))-1),n))
  super().put(a,v,n)
 def call(self,target):
  self.in_mock=True
  try:
   sp=self.r['esp'];cx=self.r['ecx'];arg=lambda i:self.get(sp+4*i)
   if target in[0x1011e7a0,0x1011ede0]:
    self.events.append(('base',target,cx,arg(0)))
    if self.mutations&1:self.put(0x8004,self.C2)
    if self.mutations&2:self.put(self.M+4,self.V2)
    if self.mutations&4:self.put(0x10223188,self.G2)
    self.r['esp']+=4;result=self.base_result
   elif target==0x10117010:self.events.append(('read',cx,*[arg(i)for i in range(4)]));self.r['esp']+=16;result=self.derived_result
   elif target==0x1011adc0:self.events.append(('write',cx,*[arg(i)for i in range(5)]));self.r['esp']+=20;result=self.derived_result
   else:raise AssertionError(('unknown external',hex(target)))
   self.r['eax']=result;self.r['ecx']=0xabcd0000;self.r['edx']=0xdcba0000
  finally:self.in_mock=False

def run():
 e=prepare();cases=steps=0;covered=set();counts={r['entry']:0 for r in e['ranges']}
 def go(r,v):
  nonlocal cases,steps
  entry=int(r['entry'],16);end=int(r['end_exclusive'],16);rets={pc for pc in vm.ins if entry<=pc<end and vm.ins[pc].startswith('ret')};before={x:v.r[x]for x in ['esp','ebp','ebx','esi','edi']};v.run(entry,rets)
  assert all(v.r[x]==y for x,y in before.items());assert vm.ins[v.pc]=='ret 0x4' and v.get(v.r['esp'])==0xdeadbeef
  v.r['esp']+=8;assert v.r['esp']==before['esp']+8 and v.get(v.r['esp'])==0x76543210
  # Only the entry's own stack area may be written by native wrapper instructions.
  assert all(0x7f00<=a<0x8000 for a,_,_ in v.writes)
  parent=0x1011e7a0 if r['kind']=='Restore' else 0x1011ede0
  first=('base',parent,v.M,v.C);assert v.events[0]==first
  assert v.r['eax']==(v.derived_result if v.base_result else 0)
  block,table,count=int(r['block_pointer'],16),int(r['table'],16),r['count']
  if not v.base_result:assert v.events==[first] and not any(a in[v.M+4,0x10223188]for a,_ in v.reads)
  elif r['kind']=='Restore':
   reader=v.C2 if v.mutations&1 else v.C
   assert v.events==[first,('read',reader,block,v.M,table,count)]
   assert not any(a in[v.M+4,0x10223188]for a,_ in v.reads)
  else:
   pev=v.V2 if v.mutations&2 else v.V;pool=0xfffffff0 if v.mutations&4 else 0x70000;classname=v.classname^0x456 if v.mutations&2 else v.classname
   label=(pool+(v.name if v.name else classname))&0xffffffff
   assert v.events==[first,('write',v.C,label,block,v.M,table,count)]
   # These native reads occur in the proved order; fallback classname read occurs only for zero targetname.
   selected=[a for a,n in v.reads if a in[v.M+4,0x10223188,pev+0x1d0,v.G+0x98,v.G2+0x98,pev]]
   expected=[v.M+4,0x10223188,pev+0x1d0,(v.G2 if v.mutations&4 else v.G)+0x98]+([]if v.name else[pev]);assert selected==expected
  counts[r['entry']]+=1;cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc])
 for r,base_result,derived_result,name,classname,mutations in itertools.product(e['ranges'],[0,1,0x80000000,0xffffffff],[0,1,0x80000001,0xffffffff],[0,1,0x80000000,0xffffffff],[0,0x123],range(8)):
  go(r,VM(r,base_result,derived_result,name,classname,mutations))
 # Unmapped object/pev/pool are untouched on base failure; Restore doesn't access those on successful continuation either.
 for r in e['ranges']:
  for base_result in([0,1]if r['kind']=='Restore'else[0]):
   v=VM(r,base_result,0xabcdef01,0,0,0)
   for a in list(v.mem):
    if v.M<=a<v.M+0x1000 or v.V<=a<v.V2+0x1000 or v.G<=a<v.G2+0x1000 or 0x10223188<=a<0x1022318c:del v.mem[a]
   go(r,v)
 assert covered==set(vm.ins)
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),per_body_cases=counts,primary_bodies=10,primary_bytes=720,target_executed=False,limits='Complete wrapper instruction model only; base Save/Restore and generic serializers mocked. No whole serializer or game equivalence.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
