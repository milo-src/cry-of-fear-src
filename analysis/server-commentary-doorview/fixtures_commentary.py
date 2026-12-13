"""PASS275 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('commentary275_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1002c780:0x1002c79c,0x1002c7a0:0x1002c7cf,0x1002c850:0x1002c93b}
TABLES={}

def prepare():
 b=BINARY.read_bytes();assert hashlib.sha256(b).hexdigest()=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,opt+28)[0]
 sections=[struct.unpack_from('<8sIIII',b,opt+sz+40*i)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-base-rva
   if 0<=delta and delta+n<=rs:return b[rp+delta:rp+delta+n]
  raise AssertionError(('unmapped',hex(a),n))
 vm.ins.clear();vm.nextpc.clear();hashes={}
 for a,end in BOUNDS.items():
  hashes[f'{a:08x}']=hashlib.sha256(raw(a,end-a)).hexdigest()
  file=P/f'{a:08x}.asm';asm=file.read_text('utf8')if file.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);pos=a
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):vm.ins[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
  order=sorted(pc for pc in vm.ins if a<=pc<end);vm.nextpc.update(dict(zip(order,order[1:]+[end])))
 for a,items in TABLES.items():assert raw(a,4*len(items))==struct.pack('<'+'I'*len(items),*items)
 return hashes


class VM(vm.VM):
 M,V,V2,PARENT,VT,VT2,PVT,G,S=0x30000,0x40000,0x41000,0x50000,0x60000,0x61000,0x62000,0x63000,0x64000
 def __init__(self,parent=False,caps=0,model=0,clock=0x41200000,mutation='',precache_result=3):
  super().__init__();self.caps=caps;self.clock=clock;self.mutation=mutation;self.precache_result=precache_result
  for a,n in [(self.M,0x110),(self.V,0x300),(self.V2,0x300)]:
   for i in range(n):self.put(a+i,0xa5,1)
  self.put(self.M,self.VT);self.put(self.VT+0x30,0x1002c7a0);self.put(self.VT+8,0x770008);self.put(self.VT2+8,0x770108)
  self.put(self.M+4,self.V);self.put(self.M+0x14,self.PARENT if parent else 0);self.put(self.PARENT,self.PVT);self.put(self.PVT+0x40,0x770040)
  for v,id in [(self.V,model),(self.V2,0x200)]:self.put(v+0xb8,id);self.put(v+0x20c,v+0x1000)
  self.put(0x10223188,self.G);self.put(self.G+0x98,self.S);self.put(self.G,clock);self.put(0x10222f50,0x770050);self.put(0x8004,0xabcdef98)
  self.text(0x101acb64,'models/developer_commentary.mdl')
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  result=0x12345678;clean=0
  if target==0x770040:
   assert self.r['ecx']==self.PARENT;self.events.append(('caps',self.r['ecx']));result=self.caps
   if self.mutation=='parent':self.put(self.M+0x14,0)
  elif target==0x1002c7a0:
   assert self.r['ecx']==self.M;self.events.append(('precache_dispatch',));self.invoke(target,{0x1002c7c1,0x1002c7ce});self.steps+=1;self.trace.append(self.pc);return
  elif target==0x10116990:
   self.events.append(('model_precache',arg(0)));result=self.precache_result
   if self.mutation=='precache':self.put(self.M+4,self.V2)
  elif target==0x770050:
   self.events.append(('setmodel',arg(0),arg(1)))
   if self.mutation=='setmodel':self.put(self.M+4,self.V2)
  elif target==0x10119fe0:
   assert arg(0)==self.M and arg(1)==self.get(self.M+4)+8;self.events.append(('origin',arg(0),arg(1)))
   if self.mutation=='origin':self.put(self.M+4,self.V2)
  elif target==0x1011a030:
   v,mins,maxs=arg(0),arg(1),arg(2);lo=tuple(self.get(mins+4*j)for j in range(3));hi=tuple(self.get(maxs+4*j)for j in range(3))
   assert v==self.get(self.M+4) and self.get(v+0x10c)==0 and lo==(vm.bits(-13),vm.bits(-13),0) and hi==(vm.bits(13),vm.bits(13),vm.bits(19));self.events.append(('bounds',v,lo,hi))
   if self.mutation=='bounds':self.put(self.M,self.VT2);self.put(self.M+4,self.V2)
  elif target in [0x770008,0x770108]:
   assert self.r['ecx']==self.M and arg(0)==0 and self.get(self.M+0x78)==0x1002c2a0
   self.events.append(('schedule',target,arg(0),self.get(self.M+0x80)));clean=4
   if self.mutation=='schedule':self.put(self.M+4,self.V2);self.put(self.G,0x7fc02345);self.put(self.M+0x78,0x11112222);self.put(self.M+0x80,0x33334444)
  elif target==0x1000e9e0:
   assert self.r['ecx']==self.M;v=self.get(self.M+4);assert self.get(v+0x12c)==0 and self.get(v+0x134)==0 and self.get(v+0x264)==self.get(self.G) and self.get(self.M+0x80)==0x1002c4b0
   self.events.append(('reset',v,self.get(v+0x264)))
   if self.mutation=='reset':self.put(self.M+0x78,0x99990000);self.put(self.M+0x80,0x99990001)
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['eax']=result;self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd;self.r['esp']+=clean

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(entry,v):
  nonlocal cases,steps
  v.r['ecx']=v.M;before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};ret={pc for pc in vm.ins if entry<=pc<BOUNDS[entry]and vm.ins[pc]=='ret'};v.run(entry,ret)
  assert before=={r:v.r[r]for r in before};assert v.get(0x8000)==0xdeadbeef and v.get(0x8004)==0xabcdef98;v.return_ip=v.get(v.r['esp']);v.r['esp']+=4
  assert v.return_ip==0xdeadbeef and v.r['esp']==0x8004 and v.get(v.r['esp'])==0xabcdef98
  cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 for parent,caps,mutation in itertools.product([False,True],[0,1,2,3,8,10,0x80000000,0xffffffff],['','parent']):
  v=go(0x1002c780,VM(parent=parent,caps=caps,mutation=mutation));assert v.r['eax']==((caps&2)|8 if parent else 10);assert v.events==([('caps',v.PARENT)]if parent else[])
 for model,result in itertools.product([0,1,0x100,0x80000000,0xffffffff],[0,1,0xffffffff]):
  v=go(0x1002c7a0,VM(model=model,precache_result=result));assert v.events==[('model_precache',((v.S+model)&0xffffffff)if model else 0x101acb64)];assert v.r['eax']==result
 for model,time,result,mutation in itertools.product([0,0x100],[0,0x80000000,0x41200000,0x7f800000,0x7fc02345],[0,5],['','precache','setmodel','origin','bounds','schedule','reset']):
  v=go(0x1002c850,VM(model=model,clock=time,precache_result=result,mutation=mutation));assert [x[0]for x in v.events]==['precache_dispatch','model_precache','setmodel','origin','bounds','schedule','reset']
  precache=v.events[1];assert precache==('model_precache',v.S+model if model else 0x101acb64)
  v_set=v.V2 if mutation=='precache'else v.V;assert v.events[2]==('setmodel',v_set+0x1000,v.S+0x200 if mutation=='precache'else v.S+model if model else 0x101acb64)
  v_origin=v.V2 if mutation in ['precache','setmodel']else v.V;assert v.events[3]==('origin',v.M,v_origin+8)
  v_bounds=v.V2 if mutation in ['precache','setmodel','origin']else v.V;assert v.events[4][1]==v_bounds
  assert v.events[5][1]==(0x770108 if mutation=='bounds'else 0x770008) and v.events[5][3]==0xa5a5a5a5
  v_final=v.V2 if mutation in ['precache','setmodel','origin','bounds','schedule']else v.V;assert v.events[6][1:]==(v_final,0x7fc02345 if mutation=='schedule'else time)
  assert v.get(v.M+0x78)==(0x99990000 if mutation=='reset'else 0x11112222 if mutation=='schedule'else 0x1002c2a0)
  assert v.get(v.M+0x80)==(0x99990001 if mutation=='reset'else 0x1002c4b0)
  assert v.get(v_final+0x108)==0xa5a5a5a5 and v.get(v_final+0x118)==0xa5a5a5a5
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(a)for a in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=3,primary_bytes=310,body_sha256=hashes,limits='Original instructions of three bodies, nested actual Precache; explicit parentcaps, precache wrapper, SetModel/SetOrigin/SetSize/scheduler/ResetSequenceInfo mocks. No DLL execution or actual spatial/audio/scheduler/animation/lifetime behavior; instruction coverage not runtime equivalence.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
