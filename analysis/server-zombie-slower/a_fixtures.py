"""PASS290 A: bounded decoded instructions; stdout-only, original DLL never loaded."""
from pathlib import Path
import hashlib,json,struct,re,subprocess,importlib.util,itertools,math,sys
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=R/'analysis/server-customdecal-senders/native_vm.py';H=lambda b:hashlib.sha256(b).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('zombie_a_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
ENTRIES={0x10071950,0x100719b0,0x10071a10,0x10071a70,0x10071a80,0x10071a90,0x10071dd0,0x10071f40,0x10071f80,0x100727a0,0x100727b0}
def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'a_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];ss=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 rows=[r for r in data['ranges']if int(r['entry'],16)in ENTRIES];assert len(rows)==11;vm.ins.clear();vm.nextpc.clear()
 for r in rows:
  a=int(r['entry'],16);n=r['bytes'];q=raw(a,n);assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and a+n==int(r['end_exclusive'],16);assert H((R/r['source']).read_bytes())==r['source_sha256']
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==a+n and [dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[a+n])))
 for r in support['raw']:q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 prior=(P/'a_prior_reviews.txt').read_text('utf8')
 for d in support['dependencies']:
  assert H((R/d['source']).read_bytes())==d['source_sha256']
  if 'review'in d:assert d['review']in prior
 return support,rows
class NullWrite(Exception):pass
class CPU(vm.VM):
 W,V,V2,VT,G,ED,NEW,STR,A,AT,O,OT,OE,I=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000,0x26000,0x27000,0x28000,0x29000,0x2a000,0x2b000,0x2c000,0x2d000
 def wr(self,x,v):
  if ('['in x or'ds:'in x)and self.address(x)<4096:raise NullWrite(self.address(x))
  super().wr(x,v)
 def __init__(self,support):
  super().__init__();self.hooks={};self.seen={};self.random=[];self.result=0xaabbccdd;self.allocated=self.NEW;self.created=self.ED;self.fallback=0;self.player=1;self.controller_result=42.5
  for a,n in[(self.W,0x36c),(self.V,0x300),(self.V2,0x300),(self.VT,0x244),(self.G,0x100),(self.ED,0x400),(self.NEW,0x36c),(self.A,0x700),(self.AT,0x100),(self.O,0x100),(self.OT,0x100),(self.OE,0x300),(self.I,0x300)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.NEW else 0,1)
  self.r['ecx']=self.W;self.put(self.W,self.VT);self.put(self.W+4,self.V);self.put(self.VT+0x144,0x900144);self.put(0x10223188,self.G);self.put(self.G+0x98,self.STR);self.text(self.STR+0x40,'monster_slower')
  self.put(self.ED+0x80+0x20c,self.ED);self.put(self.ED+0x7c,0);self.put(self.A,self.AT);self.put(self.AT+0xd0,0x9000d0);self.put(self.O,self.OT);self.put(self.OT+0x54,0x900054);self.put(self.OE+0x7c,self.O);self.put(self.I+0x20c,self.ED);self.put(self.W+0x7c,0x1234)
  for v in[self.V,self.V2]:self.put(v+0x20c,self.ED);self.put(v,0x40);self.put(v+0x1a8,32);self.put(v+0x164,vm.bits(100));self.put(v+0x19c,self.OE)
  for r in support['raw']:
   for i,x in enumerate(bytes.fromhex(r['bytes_hex'])):self.put(int(r['address'],16)+i,x,1)
  for a in[0x10222f9c,0x10223044,0x102230b0,0x1022305c]:self.put(a,a-0x10000000)
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i);res=self.result;cx=self.r['ecx'];pop=0
  if t==0x222f9c:name='create';ev=(name,);res=self.created
  elif t==0x223044:name='allocate';ev=(name,arg(0),arg(1));res=self.allocated
  elif t==0x2230b0:name='random';ev=(name,vm.signed(arg(0)),vm.signed(arg(1)));res=self.random.pop(0)&0xffffffff
  elif t==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),self.string(arg(2)),*[arg(i)for i in range(3,7)])
  elif t==0x10071dc0:name='sound-gate-zero';ev=(name,cx);res=0
  elif t==0x1008ac70:name='shouldgib';ev=(name,cx,arg(0));res=0;pop=4
  elif t==0x10087940:raise AssertionError('original exactzero ShouldGib excludes gib action')
  elif t==0x100befc0:name='award';ev=(name,cx,arg(0),arg(1));pop=8
  elif t==0x22305c:name='fallback';ev=(name,arg(0));res=self.fallback
  elif t==0x9000d0:name='isplayer';ev=(name,cx);res=self.player
  elif t==0x900054:name='owner';ev=(name,cx,arg(0));pop=4
  elif t==0x900144:name='death';ev=(name,cx)
  elif t==0x1000eb70:
   name='controller';ev=(name,cx,arg(0),arg(1));pop=8;assert self.fpu_depth==0;self.st0=self.controller_result;self.fpu_depth+=1;self.fp_pushes+=1
  elif t==0x100c0430:name='base-think-tail';ev=(name,cx)
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r['esp']+=pop;self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)
  for i in range(8):self.r['xmm'+str(i)]=0x7fc01234

def run():
 support,rows=prepare();cases=steps=0;coverage=set();groups={};faults=[]
 retpcs={a for a,t in vm.ins.items()if t.startswith('ret')}
 def go(v,start,args=(),group=None,fault=None):
  nonlocal cases,steps
  for i,x in enumerate(args):v.put(0x8004+4*i,x)
  regs={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.r['ecx']=v.W
  try:
   v.run(start,retpcs|{0x100c0430});assert fault is None;assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef;assert all(v.r[r]==x for r,x in regs.items());assert v.fpu_depth==0 and v.fp_pushes==v.fp_pops
   if start==0x10071f40:assert v.pc==0x100c0430;v.call(v.pc)
   else:
    ret=vm.ins[v.pc].split();clean=int(ret[1],0)if len(ret)>1 else 0;assert clean==(8 if start in[0x10071a70,0x10071a80,0x10071dd0]else 0);v.trace.append(v.pc);v.steps+=1;v.r['esp']+=4+clean
  except(NullWrite,KeyError)as ex:
   assert fault is not None and ex.args[0]==fault,(ex.args,fault);faults.append(dict(entry=hex(start),pc=hex(v.trace[-1]),address=hex(fault)))
  cases+=1;steps+=v.steps;coverage.update(v.trace);key=group or hex(start);groups[key]=groups.get(key,0)+1
 def names(v):return[e[0]for e in v.events]
 def eq(a,f):assert a==vm.bits(f)or(math.isnan(vm.value(a))and math.isnan(f)),(hex(a),f)
 for start,provided,edict,existing in itertools.product([0x10071950,0x100727a0,0x100727b0],[0,1],[0,1],[0,1]):
  v=CPU(support);v.put(v.V+0x20c,v.ED if edict else 0);v.put(v.ED+0x7c,0x12345000 if existing else 0);before=bytes(v.mem[v.NEW+i]for i in range(0x36c));go(v,start,[v.V if provided else 0],'factory')
  reused=existing and(edict or not provided);assert v.r['eax']==(0x12345000 if reused else v.NEW)
  if not reused:assert v.get(v.NEW)==0x101b9b74 and v.get(v.NEW+4)==(v.V if provided else v.ED+0x80)and bytes(v.mem[v.NEW+i]for i in range(8,0x36c))==before[8:];assert v.events[-1][2]==0x36c
 for start,mode in itertools.product([0x10071950,0x100727a0,0x100727b0],['create','allocate']):
  v=CPU(support);v.created=0;v.allocated=0;v.put(v.V+0x20c,0);go(v,start,[0 if mode=='create'else v.V],'factory-null-'+mode,0x20c if mode=='create'else 4)
 for start,table,pitchlo,pitchhi,indexhi,add in[(0x100719b0,0x10212cd8,0,9,2,95),(0x10071a10,0x10212cd0,-5,5,1,100)]:
  for pitch,index in itertools.product([pitchlo,pitchhi,0x7fffffff,0xffffffff],range(indexhi+1)):
   v=CPU(support);v.random=[pitch,index];go(v,start,group='alert-attack');assert v.events==[('sound-gate-zero',v.W),('random',pitchlo,pitchhi),('random',0,indexhi),('sound',v.ED,2,v.string(v.get(table+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+add)&0xffffffff)]
 for pitch,gate,index in itertools.product([0,9,0x7fffffff],[0,1,2,5,0xffffffff,0x80000000,0x7fffffff],[0,1]):
  v=CPU(support);v.random=[pitch,gate,index];go(v,0x10071f80,group='pain');yes=vm.signed(gate)<2;assert ('sound'in v.seen)==yes;assert v.events[:3]==[('sound-gate-zero',v.W),('random',0,9),('random',0,5)]
  if yes:assert v.events[3:]==[('random',0,1),('sound',v.ED,2,v.string(v.get(0x10212ce4+index*4)),vm.bits(1),vm.bits(.8),0,(pitch+95)&0xffffffff)]
 for start,random in[(0x100719b0,[9,2]),(0x10071a10,[-5,1]),(0x10071f80,[9,1,1])]:
  v=CPU(support);v.random=random;v.put(v.V2+0x20c,0x12345678);v.hooks['random']=lambda s,n:s.put(s.W+4,s.V2);go(v,start,group='sound-fresh-pev');assert v.events[-1][1]==0x12345678
 for a in[0x10071a70,0x10071a80]:
  for args in[(0,0),(0xffffffff,0x7fc00000),(0x7f800000,0x12345678)]:
   v=CPU(support);go(v,a,args);assert v.r['eax']==0 and not v.events
 for x in[0,1,7,0xffffffff,0x80000000]:
  v=CPU(support);v.put(v.W+0x350,x);go(v,0x10071a90);assert v.r['eax']==(x or 7)
 for latched,attacker,owner,flags,health,counter in itertools.product([0,0x80,0x80000000],[0,1,2],[0,1],[0,32,0x2000],[-math.inf,-100.,-99.,math.nan],[0,1]):
  v=CPU(support);v.put(v.W+0x2ec,latched);v.put(v.W+0x200,0x4000000 if counter else 0);v.put(v.I+0x20c,v.ED if attacker else 0);v.put(v.ED+0x7c,v.A if attacker==2 else 0);v.put(v.OE+0x7c,v.O if owner else 0);v.put(v.V+0x1a8,flags);v.put(v.V+0x164,vm.bits(health));v.put(v.A+0x670,0xffffffff);v.put(v.A+0x674,0xffffffff);go(v,0x10071dd0,[v.I,7]);assert names(v).count('shouldgib')==1
  if latched&128:assert names(v)==['shouldgib'];continue
  assert v.get(v.W+0x2ec)==latched|128 and v.get(v.W+0x180)&256 and v.get(v.W+0x228)==8;assert v.get(v.W+0x7c)==(0 if flags&32 else 0x1234);eq(v.get(v.V+0x164),0 if health< -99 else health);assert names(v).count('award')==int(attacker==2);assert names(v).count('owner')==owner
  assert [e for e in v.events if e[0]=='sound']==[('sound',v.ED,1,'common/null.wav',vm.bits(1),vm.bits(.8),0,100)]
  if attacker==2:assert v.get(v.A+(0x670 if counter else 0x674))==0
 # Both fallback lookups and full-EAX player predicate are callback boundaries.
 for which,available,player in itertools.product(['attacker','owner'],[0,1],[0,0x100]):
  v=CPU(support);v.player=player;v.put(v.ED+0x7c,v.A)
  if which=='attacker':v.put(v.I+0x20c,0);v.fallback=v.ED if available else 0
  else:v.put(v.V+0x19c,0);v.fallback=v.OE if available else 0
  go(v,0x10071dd0,[v.I,0]);assert ('award'in names(v))==bool(player and(available or which=='owner'));assert ('owner'in names(v))==bool(available or which=='attacker')
 v=CPU(support);go(v,0x10071dd0,[0,0],'killed-null-attacker',0x20c)
 v=CPU(support);seen=[];v.hooks['sound']=lambda q,n:(seen.append(q.get(q.W+0x2ec)),q.put(q.W+4,q.V2));v.hooks['owner']=lambda q,n:seen.append(q.events[-1][-1]);go(v,0x10071dd0,[v.I,0],'death-fresh-sound');assert seen==[128,v.V2]
 v=CPU(support);v.hooks['death']=lambda q,n:(q.put(q.W+4,q.V2),q.put(q.V2+0x164,vm.bits(-150)));go(v,0x10071dd0,[v.I,0],'death-fresh-health');assert v.get(v.V2+0x164)==0 and v.get(v.V+0x164)==vm.bits(100)
 v=CPU(support);v.put(v.ED+0x7c,v.A);v.hooks['award']=lambda q,n:q.put(q.W+4,q.V2);v.put(v.V2+0x20c,0x12345678);go(v,0x10071dd0,[v.I,0],'death-fresh-award');assert next(e for e in v.events if e[0]=='sound')[1]==0x12345678
 sequences=list(itertools.product([-10,0,10],repeat=3))+[(0x80000000,0x7fffffff,0xffffffff)]
 for seq,result in itertools.product(sequences,[0.,math.nan,math.inf]):
  v=CPU(support);v.random=list(seq);v.controller_result=result;go(v,0x10071f40,group='think-controllers');expected=[]
  for i,x in enumerate(seq):expected.extend([('random',-10,10),('controller',v.W,i,vm.bits(float(vm.signed(x&0xffffffff))))])
  expected.append(('base-think-tail',v.W));assert v.events==expected and v.fp_pushes==v.fp_pops==3
 missing=sorted(set(vm.ins)-coverage);assert missing==[0x10071def,0x10071df1,0x10071df6,0x10071df7,0x10071df8],missing
 return dict(result='PASS',target_executed=False,primary_bodies=11,primary_bytes=sum(r['bytes']for r in rows),cases=cases,completed_cases=cases-len(faults),symbolic_faults=faults,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[hex(x)for x in missing],groups=groups,vm_sha256=H(VM_PATH.read_bytes()),script_sha256=H(Path(__file__).read_bytes()),limits=['Instruction-address coverage is not exhaustive state/path equivalence.','Five Killed gib-action instructions statically excluded by pinned original exactzero ShouldGib.','Calls are explicit mocks including exactzero sound gate; no target DLL execution.','Masked ordinary FP behavior; no arbitrary malformed-pointer/lifetime model.'])
if __name__=='__main__':print(json.dumps(run(),ensure_ascii=False,indent=2))
