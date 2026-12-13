"""PASS271 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('state_watcher271_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1010a930:0x1010aa79,0x1010b5b0:0x1010b5c6,0x1010b5d0:0x1010b5df,0x1010e9d0:0x1010e9df,0x10110ab0:0x10110ad7,0x10112750:0x101127f7}
TABLES={0x1010aa7c:[0x1010a9c0,0x1010a9ce,0x1010a998,0x1010a9ce,0x1010a9dc],0x1010aa90:[0x1010aa45,0x1010aa1a,0x1010aa6e,0x1010a9f0,0x1010aa00],0x1010aaa4:[0x1010aa45,0x1010aa6e,0x1010aa6e,0x1010aa45,0x1010aa53,0x1010aa5e]}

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
 M,V,V2,G,S,T,VT=0x30000,0x42000,0x43000,0x50000,0x60000,0x70000,0x31000
 def __init__(self,states=(),mode=0,flags=0,mutation='',duplicate=False):
  super().__init__();self.states=list(states);self.mutation=mutation;self.duplicate=duplicate;self.lookups=0;self.state_calls=0
  self.r['ecx']=self.M;self.put(self.M,self.VT);self.put(self.VT+8,0x770008);self.put(self.M+4,self.V);self.put(self.M+0x14,0)
  for v in [self.V,self.V2]:self.put(v+0x1a4,flags);self.put(v+0x1cc,1);self.put(v+0x10c,99)
  self.put(self.M+0x180,mode);self.put(self.M+0x184,len(states));self.put(0x10223188,self.G);self.put(self.G+0x98,self.S)
  self.put(0x8004,0x76543210);self.put(0x8008,0xabcdef98)
  for i,state in enumerate(states):
   self.put(self.M+0x188+4*i,0x100+i*0x10);self.put(self.T+0x100*i,0x72000);self.put(0x7205c,0x77005c)
  for a,ts in TABLES.items():
   for i,t in enumerate(ts):self.put(a+4*i,t)
 def run(self,pc,stop):
  stops=stop if isinstance(stop,set)else{stop};allpcs=set(vm.ins)
  while pc not in stops:
   t=vm.ins[pc];op,_,tail=t.partition(' ')
   if op in ['not','sete','neg','inc','dec']:
    self.trace.append(pc);self.steps+=1
    if op=='not':self.wr(tail,~self.rd(tail))
    elif op=='sete':self.wr(tail,int(self.z))
    elif op=='neg':x=self.rd(tail);self.wr(tail,-x);self.flag(0,x,self.width(tail))
    else:
     x=self.rd(tail);w=self.width(tail);mask=(1<<w)-1;v=(x+(1 if op=='inc'else-1))&mask;carry=self.c
     self.wr(tail,v);self.z=v==0;self.p=(v&255).bit_count()%2==0;self.s=bool(v&(1<<(w-1)));self.o=(x==((1<<(w-1))-1)if op=='inc'else x==(1<<(w-1)));self.c=carry
    pc=vm.nextpc[pc]
   else:super().run(pc,allpcs-{pc}|stops);pc=self.pc
  self.pc=pc;return self
 def invoke_eval(self):
  old=self.r['esp'];self.r['esp']-=4;self.put(self.r['esp'],0xface2710)
  ends={pc for pc,t in vm.ins.items()if 0x1010a930<=pc<0x1010aa79 and t.startswith('ret')}
  self.run(0x1010a930,ends);assert self.r['esp']==old-4 and self.get(old-4)==0xface2710 and vm.ins[self.pc]=='ret 0x4'
  self.trace.append(self.pc);self.steps+=1;self.r['esp']+=8;assert self.r['esp']==old+4
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x1010a930:self.invoke_eval();return
  if target==0x10118500:
   self.events.append(('lookup',arg(0),arg(1),arg(2)));i=self.lookups;self.lookups+=1
   assert i<len(self.states),'unbounded/unconfigured lookup';self.current=i;state=self.states[i]
   self.r['eax']=0 if state is None else self.T+(0 if self.duplicate else 0x100*i)
   if self.mutation=='lookup_flags':self.put(self.V+0x1a4,0x10)
   if self.mutation=='context'and i==0:self.put(0x8004,0x12345678)
  elif target==0x77005c:
   expected=self.T+(0 if self.duplicate else 0x100*self.current);assert self.r['ecx']==expected
   self.events.append(('state',expected));self.state_calls+=1;self.r['eax']=self.states[self.current]&0xffffffff
   if self.current==0:
    if self.mutation=='state_flags':self.put(self.M+4,self.V2);self.put(self.V2+0x1a4,0x10)
    if self.mutation=='shorten':self.put(self.M+0x184,1)
    if self.mutation=='extend':self.put(self.M+0x184,2)
    if self.mutation=='logic':self.put(self.M+0x180,1)
    if self.mutation=='later_name':self.put(self.M+0x18c,0x999)
    if self.mutation=='think_pev':self.put(self.M+4,self.V2)
  elif target==0x770008:
   assert self.r['ecx']==self.M;self.events.append(('schedule',self.M,arg(0)));self.r['esp']+=4;self.r['eax']=0x12345678
   if self.mutation=='schedule_old':self.put(self.V+0x1a4,self.get(self.V+0x1a4)|0x200)
  elif target==0x10102930:
   assert self.r['ecx']==self.M;self.events.append(('dispatch',self.M,arg(0),arg(1),arg(2),self.get(self.get(self.M+4)+0x1a4)));self.r['esp']+=12;self.r['eax']=0xfedcba98
  elif target==0x770040:
   assert self.r['ecx']==self.T;self.events.append(('attached_caps',self.T));self.r['eax']=0xffffffff;self.put(self.V+0x10c,0xabc)
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def expected(mode,states,flags):
 bools=[({0:bool(flags&0x10),1:bool(flags&0x20),2:not bool(flags&8),3:bool(flags&0x20),4:bool(flags&0x80)}.get(s,False))for s in states if s is not None]
 n=sum(bools)
 return int({0:all(bools),1:any(bools),2:not all(bools),3:not any(bools),4:n==1,5:n!=1}.get(mode,False))

def run():
 hashes=prepare();cases=steps=0;covered=set()
 ends={pc for pc,t in vm.ins.items()if t.startswith('ret')}
 def go(v,start=0x1010a930):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(start,ends)
  assert {r:v.r[r]for r in before}==before and v.get(0x8000)==0xdeadbeef and v.get(0x8008)==0xabcdef98
  cleanup=4 if start in [0x1010a930,0x1010b5b0]else 0
  assert vm.ins[v.pc]==('ret 0x4'if cleanup else'ret');v.return_ip=v.get(v.r['esp']);v.r['esp']+=4+cleanup
  assert v.return_ip==0xdeadbeef and v.r['esp']==0x8004+cleanup and v.get(v.r['esp'])==(0xabcdef98 if cleanup else v.get(0x8004))
  cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 # Each state mapping, independent flags, all supported and unsupported logic selectors.
 for mode,state,mask in itertools.product(range(7),[0,1,2,3,4,5,-1,0x100],range(16)):
  flags=sum(bit for i,bit in enumerate([8,16,32,128])if mask&(1<<i))
  v=go(VM([state],mode,flags));assert v.r['eax']==expected(mode,[state],flags) and v.lookups==v.state_calls==1
 # Truth/cardinality and short-circuit lengths. Missing entries are skipped; duplicate targets remain entries.
 for length in range(5):
  for states in itertools.product([None,0,2],repeat=length):
   for mode in range(7):
    v=go(VM(states,mode,duplicate=True));assert v.r['eax']==expected(mode,states,0)
    prefix=length
    for n in range(1,length+1):
     seen=[s for s in states[:n]if s is not None];true=seen.count(2);false=seen.count(0)
     if (mode in [0,2]and false)or(mode in [1,3]and true)or(mode in [4,5]and true>=2):prefix=n;break
    assert v.lookups==prefix and v.state_calls==sum(s is not None for s in states[:prefix])
 # Signed empty counts and unsupported logic extremes.
 for mode,count in itertools.product([0,1,2,3,4,5,0xffffffff,0x80000000],[0,0xffffffff,0x80000000]):
  v=VM((),mode);v.put(v.M+0x184,count);go(v);assert v.r['eax']==expected(mode,[],0)and not v.events
 # Caller argument and per-callback fresh fields.
 v=go(VM([0],1,mutation='lookup_flags'));assert v.r['eax']==1
 v=go(VM([0],1,mutation='state_flags'));assert v.r['eax']==1 and v.get(v.M+4)==v.V2
 v=go(VM([2,0],0,mutation='shorten'));assert v.r['eax']==1 and v.lookups==1
 v=VM([2,0],0,mutation='extend');v.put(v.M+0x184,1);go(v);assert v.r['eax']==0 and v.lookups==2
 v=go(VM([2,0],0,mutation='logic'));assert v.r['eax']==1 and v.lookups==1
 v=go(VM([None,None],6,mutation='context'));assert [e[3]for e in v.events if e[0]=='lookup']==[0x76543210,0x12345678]
 v=go(VM([0,0],1,mutation='later_name'));assert [e[2]for e in v.events if e[0]=='lookup']==[v.S+0x100,v.S+0x999]
 # Getters run actual evaluator and convert its return, irrespective of remembered bit200.
 for start,mode,state,old in itertools.product([0x1010b5b0,0x1010b5d0],[0,1,4,5],[0,2],[0,0x200]):
  v=go(VM([state],mode,old),start);assert v.r['eax']==2*expected(mode,[state],old)
  look=next(e for e in v.events if e[0]=='lookup');assert look[3]==(0 if start==0x1010b5d0 else 0x76543210)
 # Actual Think includes native evaluator; controls tested independently of logic state.
 for old,new,control in itertools.product([0,0x200],[False,True],range(8)):
  v=go(VM([2 if new else 0],1,old|control),0x10112750)
  final=(old|control)&~0x200|(0x200 if new else 0)
  assert v.get(v.V+0x1a4)==final and v.events[0]==('schedule',v.M,0x3dcccccd)
  assert next(e for e in v.events if e[0]=='lookup')[3]==0
  dispatch=[e for e in v.events if e[0]=='dispatch'];fire=bool(old)!=new and not(control&(4 if old else 2))
  assert dispatch==([('dispatch',v.M,v.M,3 if control&1 else(1 if new else 0),0,final)]if fire else[])
 v=go(VM([2],1,0,mutation='schedule_old'),0x10112750);assert not any(e[0]=='dispatch'for e in v.events)
 v=VM([2],1,0,mutation='think_pev');v.put(v.V2+0x1a4,1);go(v,0x10112750);assert v.get(v.V+0x1a4)==0 and v.get(v.V2+0x1a4)==0x201 and v.events[-1]==('dispatch',v.M,v.M,3,0,0x201)
 # Spawn and caps: effects and callback arguments retained.
 for target in [0,1,0xffffffff]:
  v=VM();v.put(v.V+0x1cc,target);go(v,0x10110ab0);assert v.get(v.V+0x10c)==0 and v.events==([('schedule',v.M,0x3f000000)]if target else[])
 for attached in [False,True]:
  v=VM()
  if attached:v.put(v.M+0x14,v.T);v.put(v.T,0x72000);v.put(0x72040,0x770040)
  go(v,0x1010e9d0);assert v.r['eax']==0 and v.events==([('attached_caps',v.T)]if attached else[])and v.get(v.V+0x10c)==(0xabc if attached else 99)
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(x)for x in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=6,primary_bytes=587,body_sha256=hashes,limits='Six native instruction bodies interpreted with explicit target lookup/GetState/scheduler/dispatch/attached-caps mocks. KeyValue and CRT are static only. Callback mutation probes are adversarial, not claims about actual engine side effects. No DLL/game execution or runtime equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
