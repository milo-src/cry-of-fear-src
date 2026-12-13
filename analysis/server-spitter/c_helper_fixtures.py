"""PASS292 omitted helper: bounded decoded instructions; stdout-only, original DLL never loaded."""
from pathlib import Path
import hashlib,json,struct,re,subprocess,importlib.util,itertools,math,sys
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
VM_PATH=R/'analysis/server-customdecal-senders/native_vm.py';H=lambda b:hashlib.sha256(b).hexdigest()
assert H(VM_PATH.read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('spitter_helper_vm',VM_PATH);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
ENTRIES={0x100731a0}

def prepare():
 data=json.loads((P/'native.json').read_text('utf8'));support=json.loads((P/'c_support.json').read_text('utf8'));b=Path(data['binary']).read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641';nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];ss=nt+24+struct.unpack_from('<H',b,nt+20)[0];secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 rows=[support['omitted_helper']];assert rows[0]['source']is None and rows[0]['new_review_credit']==0;vm.ins.clear();vm.nextpc.clear()
 for r in rows:
  a=int(r['entry'],16);n=r['bytes'];q=raw(a,n);assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and a+n==int(r['end_exclusive'],16)
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',data['binary']],text=True);pc=a;order=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);order.append(at);vm.ins[at]=' '.join(m[3].split())
  assert pc==a+n and [dict(address=hex(x),instruction=vm.ins[x])for x in order]==r['instructions'];vm.nextpc.update(dict(zip(order,order[1:]+[a+n])))
 for r in support['raw']:q=raw(int(r['address'],16),r['size']);assert q.hex()==r['bytes_hex']and H(q)==r['sha256']
 prior=(P/'c_prior_reviews.txt').read_text('utf8')
 for d in support['dependencies']:
  assert H((R/d['source']).read_bytes())==d['source_sha256']
  if 'review'in d:assert d['review']in prior
 return support,rows

class CPU(vm.VM):
 W,V,V2,VT,G,ED=0x20000,0x21000,0x22000,0x23000,0x24000,0x25000
 def __init__(self,s):
  super().__init__();self.hooks={};self.seen={};self.random=[]
  for a,n in[(self.W,0x378),(self.V,0x300),(self.V2,0x300)]:
   for i in range(n):self.put(a+i,0xa5 if a==self.W else 0,1)
  self.r['ecx']=self.W;self.put(self.W+4,self.V);self.put(self.V+0x20c,self.ED);self.put(self.V2+0x20c,self.ED+0x100)
  for x in s['raw']:
   for i,v in enumerate(bytes.fromhex(x['bytes_hex'])):self.put(int(x['address'],16)+i,v,1)
  self.put(0x102230b0,0x9000b0)
 def objectbytes(self):return bytes(self.mem[self.W+i]for i in range(0x378))
 def call(self,t):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if t==0x9000b0:name='random';ev=(name,vm.signed(arg(0)),vm.signed(arg(1)));res=self.random.pop(0)&0xffffffff
  elif t==0x100fc9f0:name='sound';ev=(name,arg(0),arg(1),arg(2),*[arg(i)for i in range(3,7)]);res=0xffffffff
  else:raise AssertionError(('unmodeled',hex(t)))
  self.events.append(ev);self.seen[name]=self.seen.get(name,0)+1
  if name in self.hooks:self.hooks[name](self,self.seen[name])
  self.r.update(eax=res,ecx=0xcccccccc,edx=0xdddddddd)

def run():
 s,rows=prepare();coverage=set();steps=cases=0;groups={};retpcs={a for a,t in vm.ins.items()if t=='ret'}
 def go(v,key):
  nonlocal steps,cases
  regs={r:v.r[r]for r in['ebp','ebx','esi','edi']};v.run(0x100731a0,retpcs);assert v.r['esp']==0x8000 and v.get(0x8000)==0xdeadbeef and all(v.r[r]==x for r,x in regs.items());assert v.fpu_depth==v.fp_pushes==v.fp_pops==0;coverage.update(v.trace+[v.pc]);steps+=v.steps+1;cases+=1;groups[key]=groups.get(key,0)+1;v.r['esp']+=4
 for pitch,index in itertools.product([-5,0,5,0x7fffffff,0xffffffff],[0,1]):
  v=CPU(s);v.random=[pitch,index];before=v.objectbytes();ptr=v.get(0x10212d68+4*index);go(v,'pitch-index-wrap');assert v.events==[('random',-5,5),('random',0,1),('sound',v.ED,2,ptr,vm.bits(1),vm.bits(.8),0,(pitch+100)&0xffffffff)];assert v.objectbytes()==before
 for when,index in itertools.product([1,2],[0,1]):
  v=CPU(s);v.random=[-5,index];v.hooks['random']=lambda q,k,n=when:q.put(q.W+4,q.V2)if k==n else None;go(v,'fresh-pev');assert v.events[-1][1]==v.ED+0x100
 for index in[0,1]:
  v=CPU(s);v.random=[5,index];v.hooks['random']=lambda q,k,n=index:q.put(0x10212d68+4*n,0x12345678)if k==2 else None;go(v,'fresh-sound-table');assert v.events[-1][3]==0x12345678
 assert coverage==set(vm.ins)and len(coverage)==25
 return dict(result='PASS',target_executed=False,new_review_credit=0,canonical_source_present=False,helper_entry='0x100731a0',helper_bytes=82,cases=cases,decoded_steps=steps,covered_instructions=len(coverage),total_instructions=len(vm.ins),missing=[],groups=groups,script_sha256=H(Path(__file__).read_bytes()),vm_sha256=H(VM_PATH.read_bytes()),limits=['Manual original native helper; both fresh REA lookups unindexed and no canonical C exists.','External RNG and EmitSound are explicit mocks. No audio/DLL execution or normal-game reachability claimed.','Finite decoded cases; no arbitrary invalid index/lifetime or exhaustive state equivalence.'])
if __name__=='__main__':print(json.dumps(run(),indent=2))
