"""Independent PASS294 structural/native checks only. No interpreted or runtime coverage."""
from pathlib import Path
import hashlib,json,struct,subprocess,re
R=Path(__file__).resolve().parents[2];P=Path(__file__).parent
H=lambda b:hashlib.sha256(b).hexdigest()

def run():
 d=json.loads((P/'native.json').read_text('utf8'));r=d['ranges'][0]
 assert len(d['ranges'])==1 and r['entry']=='0x100e2560'and r['bytes']==1222
 b=Path(d['binary']).read_bytes();assert H(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 pe=int.from_bytes(b[60:64],'little');o=pe+24;ss=o+int.from_bytes(b[pe+20:pe+22],'little');base=int.from_bytes(b[o+28:o+32],'little')
 sections=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(int.from_bytes(b[pe+6:pe+8],'little'))]
 def raw(a,n):
  for _,_,va,size,pos in sections:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise ValueError(hex(a))
 a,e=0x100e2560,0x100e2a26;q=raw(a,e-a)
 assert q.hex()==r['native_hex']and H(q)==r['native_sha256']and int(r['end_exclusive'],16)==e
 src=(R/r['source']).read_bytes();assert H(src)==r['source_sha256'];m=re.search(rb'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',src);assert int(m[1],16)==a and int(m[2],16)+1==e
 text=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={e}',d['binary']],text=True)
 rows=[];pc=a
 for line in text.splitlines():
  m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
  if m:
   at=int(m[1],16);bb=bytes.fromhex(m[2]);assert at==pc and raw(at,len(bb))==bb;pc+=len(bb);rows.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
 assert pc==e and len(rows)==304 and rows==r['instructions'];ins={int(x['address'],16):x['instruction']for x in rows}
 expected={
  0x100e2563:'and esp,0xfffffff8',0x100e256d:'xor bh,bh',0x100e2570:'xor bl,bl',
  0x100e2574:'call DWORD PTR [eax+0xbc]',0x100e2582:'cmp BYTE PTR [esi+0x1f04],bl',0x100e258e:'cmp BYTE PTR [esi+0x1ea4],bl',
  0x100e25a1:'mov DWORD PTR [esp],0x437a0000',0x100e25ab:'call 0x101186b0',
  0x100e25f4:'mov ecx,DWORD PTR [ecx]',0x100e2633:'call DWORD PTR [eax+0x78]',0x100e2640:'lea ecx,[edi+0x184]',0x100e2646:'call 0x10017790',0x100e264b:'cmp eax,esi',
  0x100e2653:'test BYTE PTR [edi+0x180],0x20',0x100e2660:'cmp BYTE PTR [edi+0x9],0x0',0x100e266d:'mov bh,0x1',
  0x100e269e:'addss xmm2,xmm1',0x100e26a5:'addss xmm2,xmm0',0x100e26b0:'ja 0x100e26b8',0x100e26b8:'call 0x1016be90',
  0x100e26d2:'jbe 0x100e276f',0x100e26e3:'jb 0x100e276f',0x100e26f9:'jbe 0x100e2725',
  0x100e2708:'mov BYTE PTR ds:0x10226474,0x1',0x100e2715:'addss xmm0,DWORD PTR ds:0x101a1390',
  0x100e277a:'jbe 0x100e2816',0x100e2783:'jb 0x100e2816',0x100e2799:'jbe 0x100e27cc',0x100e27b8:'addsd xmm0,QWORD PTR ds:0x101a1e60',
  0x100e2821:'jbe 0x100e28bc',0x100e282a:'jb 0x100e28bc',0x100e2840:'jbe 0x100e286f',0x100e2854:'addsd xmm0,QWORD PTR ds:0x101a1e48',
  0x100e28c2:'jbe 0x100e294b',0x100e28cb:'jb 0x100e294b',0x100e28dd:'jbe 0x100e290c',0x100e28f1:'addsd xmm0,QWORD PTR ds:0x101a1e18',
  0x100e2956:'mov DWORD PTR [esp],0x437a0000',0x100e295f:'call 0x101186b0',0x100e2975:'test bh,bh',0x100e2979:'mov BYTE PTR [esi+0x1f04],0x0',
  0x100e2990:'jbe 0x100e29d0',0x100e2992:'cmp BYTE PTR ds:0x10226474,0x0',0x100e29c1:'call 0x100fc9f0',0x100e29c9:'mov BYTE PTR ds:0x10226474,0x0',
  0x100e29d0:'test bl,bl',0x100e29d6:'call DWORD PTR ds:0x1022305c',0x100e29ef:'call DWORD PTR ds:0x1022305c',
  0x100e2a06:'movss xmm0,DWORD PTR ds:0x10226830',0x100e2a0e:'mov eax,DWORD PTR [esi]',0x100e2a1c:'call DWORD PTR [eax+0x64]',0x100e2a25:'ret'}
 for at,want in expected.items():assert ins[at]==want,(hex(at),ins[at],want)
 branch_targets=[]
 for at,t in ins.items():
  if t.split()[0].startswith('j'):
   target=int(t.split()[1],16);assert target in ins;branch_targets.append(dict(address=hex(at),target=hex(target)))
 assert [at for at,t in ins.items()if t=='call 0x10119c00']==[0x100e2759,0x100e2800,0x100e28a6,0x100e2943]
 pins=[]
 def pin(at,n,label):
  q=raw(at,n);pins.append(dict(address=hex(at),size=n,bytes_hex=q.hex(),sha256=H(q),label=label));return q
 values={0x101a1f28:('f',200.),0x101a9730:('f',300.),0x101a1f1c:('f',100.),0x101cac38:('f',75.),0x101a1390:('f',1.),0x101a1e60:('d',.75),0x101a1e48:('d',.5),0x101a1e18:('d',.25)}
 for at,(fmt,x)in values.items():assert struct.unpack('<'+fmt,pin(at,struct.calcsize(fmt),'distance threshold or deadline increment'))[0]==x
 for at,s in [(0x101db3a8,b'monster_stranger\0'),(0x101a8fbc,b'stranger/st_hearbeat.wav\0')]:assert pin(at,len(s),'literal')==s
 return dict(result='PASS',target_executed=False,verification_kind='static original PE, complete disassembly and structural assertions only',primary_bodies=1,primary_bytes=1222,decoded_instruction_count=304,interpreted_instruction_count=0,interpreted_cases=0,semantic_points=[dict(address=hex(k),instruction=v)for k,v in expected.items()],branch_targets=branch_targets,raw=pins,binary_sha256=H(b),source=r['source'],source_sha256=H(src),native_sha256=H(q),script_sha256=H(Path(__file__).read_bytes()),limits=['No original DLL execution or instruction interpretation.','Structural assertions do not prove all state/path behavior or external callback implementations.','Ordinary masked FP branch interpretation; MXCSR/x87 exceptions, aliasing and lifetime remain outside scope.'])

if __name__=='__main__':print(json.dumps(run(),indent=2))
