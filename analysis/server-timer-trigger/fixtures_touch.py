"""PASS272 bounded original-instruction fixtures; never loads or executes hl.dll."""
from pathlib import Path
import hashlib,struct,re,subprocess,shutil,itertools,json,importlib.util
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
VP=ROOT/'analysis/server-customdecal-senders/native_vm.py'
assert hashlib.sha256(VP.read_bytes()).hexdigest()=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
spec=importlib.util.spec_from_file_location('timer_touch272_native_vm',VP);vm=importlib.util.module_from_spec(spec);spec.loader.exec_module(vm)
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
BOUNDS={0x1010eb90:0x1010ec58}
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
 M,V,V2,P,VT=0x30000,0x42000,0x43000,0x70000,0x71000
 COOKIE=0x97531acf
 def __init__(self,player=True,gate=1,mode=0,clock_result=1,format_result=32,mutation=''):
  super().__init__();self.gate=gate;self.mode=mode;self.clock_result=clock_result;self.format_result=format_result;self.mutation=mutation
  self.r['ecx']=self.M;self.put(self.M+4,self.V);self.put(self.V+0x248,mode);self.put(self.V2+0x248,1)
  self.put(self.P,self.VT);self.put(self.VT+0xd0,0x7700d0);self.put(0x1022303c,0x77003c);self.put(0x1021baf4,self.COOKIE)
  self.put(0x8004,self.P if player else 0);self.put(0x8008,0xabcdef98)
  for a,t in [(0x101e4ba4,'STARTING TIMER AT %s - SAVED IN CONSOLE'),(0x101e4bcc,'Start time was %s\n'),(0x101e4be0,'ENDING TIMER AT %s - SAVED IN CONSOLE'),(0x101e4c08,'End time was %s\n')]:self.text(a,t)
 def call(self,target):
  arg=lambda i:self.get(self.r['esp']+4*i)
  if target==0x7700d0:
   assert self.r['ecx']==self.P;self.events.append(('isplayer',self.P));self.r['eax']=self.gate
   if self.mutation=='argument':self.put(0x8004,0)
   if self.mutation=='isplayer_pev':self.put(self.M+4,self.V2)
  elif target==0x10174f1b:
   assert arg(0)==self.r['ebp']-0x10;self.time_buffer=arg(0);self.text(arg(0),'23:59:58');self.events.append(('clock',arg(0)));self.r['eax']=self.clock_result
   if self.mutation=='clock_mode':self.put(self.V+0x248,1)
   if self.mutation=='clock_pev':self.put(self.M+4,self.V2)
  elif target==0x1001f160:
   out,fmt,time=arg(0),arg(1),arg(2);assert out==self.r['ebp']-0x90 and time==self.time_buffer
   self.events.append(('format',out,fmt,time));self.text(out,self.string(fmt)%self.string(time));self.r['eax']=self.format_result
   if self.mutation=='format_mode':self.put(self.get(self.M+4)+0x248,1-self.mode)
  elif target==0x10119810:
   p,text,style,broadcast=[arg(i)for i in range(4)];assert p==self.P and text==self.r['ebp']-0x90 and(style,broadcast)==(2,0)
   self.events.append(('profont',p,self.string(text),style,broadcast));self.r['eax']=0
   if self.mutation=='profont_mode':self.put(self.get(self.M+4)+0x248,1-self.mode)
   if self.mutation=='profont_alertcell':self.put(0x1022303c,0x77013c)
  elif target in [0x77003c,0x77013c]:
   assert arg(0)==1 and arg(2)==self.time_buffer
   self.events.append(('alert',target,arg(0),arg(1),arg(2),self.string(arg(1))%self.string(arg(2))))
   self.r['eax']=0xffffffff
   if self.mutation=='alert_pev':self.put(self.M+4,self.V2)
  elif target==0x10119900:
   assert arg(0)==self.M;self.events.append(('remove',arg(0),self.get(self.M+4)));self.r['eax']=0x11223344
  elif target==0x1013dbb3:
   assert self.r['ecx']==self.COOKIE;self.events.append(('cookie',self.r['ecx']))
  else:raise AssertionError(('unmodeled external',hex(target)))
  self.r['ecx']=0xcccccccc;self.r['edx']=0xdddddddd

def run():
 hashes=prepare();cases=steps=0;covered=set()
 def go(v):
  nonlocal cases,steps
  before={r:v.r[r]for r in ['esp','ebp','ebx','esi','edi']};v.run(0x1010eb90,{0x1010ec55})
  assert before=={r:v.r[r]for r in before} and v.get(0x8000)==0xdeadbeef and v.get(0x8008)==0xabcdef98
  assert vm.ins[v.pc]=='ret 0x4';v.return_ip=v.get(v.r['esp']);v.r['esp']+=8
  assert v.return_ip==0xdeadbeef and v.r['esp']==0x8008 and v.get(v.r['esp'])==0xabcdef98
  cases+=1;steps+=v.steps+1;covered.update(v.trace+[v.pc]);return v
 for player,gate in itertools.product([False,True],[0,1,2,0x80000000,0xffffffff]):
  if player and gate:continue
  v=go(VM(player,gate));assert v.events==([('isplayer',v.P)]if player else[])+[('cookie',v.COOKIE)]
 for gate,mode,clock_result,fmt_result in itertools.product([1,2,0x80000000,0xffffffff],[0,1,2,0x80000000,0xffffffff],[0,0xffffffff],[0,0xffffffff]):
  v=go(VM(gate=gate,mode=mode,clock_result=clock_result,format_result=fmt_result));start=mode==0
  assert [e[0]for e in v.events]==['isplayer','clock','format','profont','alert','remove','cookie']
  assert v.events[2][2]==(0x101e4ba4 if start else 0x101e4be0)
  assert v.events[3]==('profont',v.P,('STARTING'if start else'ENDING')+' TIMER AT 23:59:58 - SAVED IN CONSOLE',2,0)
  assert v.events[4][3]==(0x101e4bcc if start else 0x101e4c08) and v.events[4][-1]==('Start'if start else'End')+' time was 23:59:58\n'
  assert v.events[5]==('remove',v.M,v.V)
 for mutation in ['argument','isplayer_pev','clock_mode','clock_pev','format_mode','profont_mode','profont_alertcell','alert_pev']:
  v=go(VM(mutation=mutation));end=mutation in ['isplayer_pev','clock_mode','clock_pev']
  assert v.events[2][2]==(0x101e4be0 if end else 0x101e4ba4) and v.events[4][3]==(0x101e4c08 if end else 0x101e4bcc)
  assert v.events[3][1]==v.P and v.events[5][1]==v.M
  assert v.events[4][1]==(0x77013c if mutation=='profont_alertcell'else 0x77003c)
  assert v.events[5][2]==(v.V2 if mutation in ['isplayer_pev','clock_pev','alert_pev']else v.V)
 gaps=sorted(set(vm.ins)-covered);assert not gaps,[hex(a)for a in gaps]
 return dict(result='PASS',cases=cases,steps=steps,covered_instructions=len(covered),total_instructions=len(vm.ins),primary_bodies=1,primary_bytes=200,body_sha256=hashes,limits='Original instructions interpreted with explicit IsPlayer, clock string, formatter, ProFont, Alert, removal and successful-cookie mocks. Mock clock writes23:59:58 regardless of return and does not model real CRT failure. Formatter writes a valid fixed-format result regardless of return to prove ignored EAX. No original DLL/game execution, actual clock/network/removal or runtime equivalence claim.')
if __name__=='__main__':print(json.dumps(run(),indent=2))
