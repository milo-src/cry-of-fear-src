"""Independent original-PE body and semantic-critical instruction pins; no execution."""
from pathlib import Path
import hashlib,importlib.util,json,re,struct
ROOT=Path(__file__).resolve().parents[2]
s=importlib.util.spec_from_file_location('established_pe',ROOT/'analysis/server-stranger-player-effect/capture.py');h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
BODY_TEXT='''100b2b00 92 d0a0ab461d9faf1d9af087a29dba1a06a3e56056aa145b2486839db7e8747071
100b2b60 29 b4b3385be19f2778ab4324b67e914336bf5af59daf6f9124667ccf172d3519bb
100b2b80 269 8f024d0178d2b642f90bdf26632de0c6315e4c6ee01451c63ea7d2b532a0e125
100b2cb0 150 ec9b56291097645a05bd230dafce09d56d3419e1ed7453368357af629618e36f
100b2d50 34 e7aee52d53237227d1c2cc3db5094114cdaf5c04125ba043e4fc18b60ebf95e4
100b2d80 35 7396b12dcd5f1925dbeb5408fb26a97e1ac0996b439161c47966860669b633e2
100b2db0 49 173a7ffed67cca22ed253f467ebca66faa266dc1e20679711bb14b28519c2c67
100b2df0 95 577a57b9749c978c0b6fa526df55a4f8b52b16917909625653e634b228efbc1c
100b2e50 135 d476796a63f3a59e92301a0a9dc1eac63fe351c2fb467b7635d2ace75239df29
100b2ee0 651 611baecedfbaa0d15086cfd42ba7d49693357527e14c7ae8bcc3f5718e76d1e5
100b3170 5 b67e53120e56f20dc2c4bb13b91556778f7cb711e2ab33a8401088dce6631b38'''
PIN_TEXT='''100b2b60|cmp DWORD PTR [ecx+0x18c],0x2
100b2b69|mov eax,0x4
100b2b75|neg eax
100b2b77|sbb eax,eax
100b2b79|and eax,0x2
100b2c62|call 0x1016b55e
100b2c6a|mov DWORD PTR [ebx+0x184],eax
100b2c70|mov DWORD PTR [edi+0xc],0x1
100b2c81|call 0x10102480
100b2cba|jle 0x100b2cea
100b2cea|mov DWORD PTR [esi+0x18c],0x0
100b2cfe|cmp DWORD PTR [esi+0x188],0x0
100b2d05|jne 0x100b2d3d
100b2d09|mov eax,DWORD PTR [eax+0xc0]
100b2d11|call 0x1013df50
100b2d16|mov DWORD PTR [esi+0x184],eax
100b2d1e|jle 0x100b2d3d
100b2d26|cvtdq2ps xmm0,xmm0
100b2d31|call DWORD PTR [edx+0x8]
100b2d34|mov DWORD PTR [esi+0x78],0x100b2d80
100b2d3d|mov DWORD PTR [esi+0x78],0x101028d0
100b2d80|cvttss2si eax,DWORD PTR ds:0x10226870
100b2d88|mov DWORD PTR [ecx+0x188],eax
100b2d91|mov DWORD PTR [eax+0x134],0x0
100b2d9b|mov DWORD PTR [ecx+0x78],0x101028d0
100b2db9|call 0x10017f30
100b2dca|push 0x5
100b2dcc|push 0x102169c8
100b2dd7|call 0x10117010
100b2dfb|call 0x10018000
100b2e0a|mov ecx,DWORD PTR [esi+0x4]
100b2e19|mov edx,DWORD PTR [ecx+0x1d0]
100b2e34|call 0x1011adc0
100b2e44|call 0x1011adc0
100b2e55|call DWORD PTR [eax+0x30]
100b2e5b|mov DWORD PTR [eax+0x10c],0x4
100b2e68|mov DWORD PTR [eax+0x108],0x7
100b2e7a|call 0x10119fe0
100b2e91|call 0x1011a030
100b2eb1|call DWORD PTR ds:0x10222f50
100b2eb7|cvttss2si eax,DWORD PTR ds:0x10226870
100b2ec2|mov DWORD PTR [esi+0x188],eax
100b2f36|jg 0x100b2f60
100b2f47|call 0x100b2cb0
100b2f4c|mov eax,DWORD PTR [edi+0x188]
100b2f63|cmp DWORD PTR [eax+0x16c],0x0
100b2f6a|jge 0x100b3112
100b2f7c|call DWORD PTR [eax+0x8]
100b2f87|mov DWORD PTR [edi+0x78],0x100b2cb0
100b2f93|comiss xmm0,DWORD PTR [eax]
100b2f96|jae 0x100b3164
100b2fa5|call 0x10017740
100b2fac|call 0x100177a0
100b2fb5|call DWORD PTR [edx+0xd0]
100b2fbd|je 0x100b3164
100b2fd6|mov DWORD PTR [edi+0x18c],0x1
100b2ffc|call 0x100fc9f0
100b300d|mov eax,DWORD PTR [edi+0x18c]
100b3016|addsd xmm0,QWORD PTR ds:0x101ced38
100b3038|comiss xmm0,DWORD PTR [edi+0x190]
100b303f|jb 0x100b3079
100b304b|mov DWORD PTR [edi+0x18c],0x2
100b3071|call 0x100fc9f0
100b308b|comiss xmm0,DWORD PTR [eax+0x1c0]
100b3092|jbe 0x100b30eb
100b3094|dec DWORD PTR [edi+0x188]
100b309c|call 0x100177a0
100b30ae|addss xmm0,DWORD PTR ds:0x101a1390
100b30be|call 0x100177a0
100b30ce|comiss xmm0,DWORD PTR ds:0x101a1f1c
100b30d5|jbe 0x100b30eb
100b30d9|call 0x100177a0
100b30e1|mov DWORD PTR [eax+0x1c0],0x42c80000
100b30f7|addsd xmm0,QWORD PTR ds:0x101a1df8
100b3116|comiss xmm0,DWORD PTR [edi+0x190]
100b311d|jb 0x100b3164
100b312c|addsd xmm0,QWORD PTR ds:0x101ced40
100b314e|movss DWORD PTR [edi+0x190],xmm0
100b315c|call 0x100fc9f0
100b3170|jmp 0x100b2b00'''

def main():
 p=h.PE();instructions={};ranges=[]
 for row in BODY_TEXT.splitlines():
  a,n,sha=row.split();a=int(a,16);n=int(n)
  assert h.H(p.raw(a,n))==sha
  source=ROOT/f'decompiled/server/partial-pass/functions/{a:#x}.c'
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',source.read_text('utf8'))
  assert tuple(int(x,16) for x in m.groups())==(a,a+n-1)
  r=h.disassemble(p,a,n);ranges.append(r)
  instructions.update({int(i['address'],16):i['instruction'] for i in r['instructions']})
 for row in PIN_TEXT.splitlines():
  a,expected=row.split('|');assert instructions[int(a,16)]==expected,(a,instructions[int(a,16)],expected)
 vt=0x101cebb8;td=p.u(p.u(vt-4)+12);assert p.z(td+8)=='.?AVCRecharge@@'
 for off,entry in {0x2c:0x100b2e50,0x30:0x100b2d50,0x34:0x100b2b80,0x38:0x100b2df0,0x3c:0x100b2db0,0x5c:0x100b2b60,0xe8:0x100b2ee0}.items():assert p.u(vt+off)==entry
 descriptors=[(15,'m_flNextCharge',0x180),(10,'m_iReactivate',0x184),(10,'m_iJuice',0x188),(10,'m_iOn',0x18c),(15,'m_flSoundTime',0x190)]
 for i,(t,name,off) in enumerate(descriptors):
  rt,n,ro,c,f=struct.unpack('<IIIHH',p.raw(0x102169c8+16*i,16));assert (rt,p.z(n),ro,c,f)==(t,name,off,1,0)
 for a,value in {0x101ced38:0.56,0x101ced40:0.62,0x101a1df8:0.1}.items():assert struct.unpack('<d',p.raw(a,8))[0]==value
 # Independent PE export lookup for the three exact named entrypoints.
 nt=struct.unpack_from('<I',p.data,60)[0];d=p.base+struct.unpack_from('<I',p.data,nt+120)[0]
 exports={}
 for i in range(p.u(d+24)):
  name=p.z(p.base+p.u(p.base+p.u(d+32)+4*i));o=struct.unpack('<H',p.raw(p.base+p.u(d+36)+2*i,2))[0]
  address=p.base+p.u(p.base+p.u(d+28)+4*o)
  if address in (0x100b2cb0,0x100b2d80,0x100b3170):exports[address]=(name,o+p.u(d+16))
 assert exports[0x100b2cb0]==('?Off@CRecharge@@QAEXXZ',217)
 assert exports[0x100b2d80]==('?Recharge@CRecharge@@QAEXXZ',236)
 assert exports[0x100b3170][0]=='func_recharge'
 # Distinct COMISS branch behavior when masked unordered flags are ZF/PF/CF=1.
 flags={'less':(0,1),'equal':(1,0),'greater':(0,0),'unordered':(1,1)}
 assert {k for k,(z,c) in flags.items() if not c}=={'equal','greater'} # JAE
 assert {k for k,(z,c) in flags.items() if c}=={'less','unordered'} # JB
 assert {k for k,(z,c) in flags.items() if c or z}=={'less','equal','unordered'} # JBE
 print(json.dumps(dict(status='PASS',binary_sha256=h.EXPECTED,primary_count=len(ranges),primary_bytes=sum(r['bytes'] for r in ranges),primary_instructions=sum(len(r['instructions']) for r in ranges),instruction_pins=len(PIN_TEXT.splitlines()),target_executed=False,interpreted_cases=0,scope='Full body identity, selected ABI/control-flow/callback pins and descriptor/vslots; branch truth table is arithmetic checking, not execution.'),indent=2))

if __name__=='__main__':main()
