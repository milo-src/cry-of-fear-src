"""Independent original-PE body and semantic-critical instruction pins; no execution."""
from pathlib import Path
import hashlib,importlib.util,json,re,struct
ROOT=Path(__file__).resolve().parents[2]
s=importlib.util.spec_from_file_location('established_pe',ROOT/'analysis/server-stranger-player-effect/capture.py');h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
BODY_TEXT='''100b4620 173 dc1b28a21f8e6b23801eba15f3e79c9533b13c9b401441d574627b21823583d9
100b4700 149 079402c5b5fdb6a6f07a47bf3ad016429a0faa9803d49647b6efbbee031d6351
100b49c0 52 836902f7a25738c45798a55dd44da5e90a8a2da7fac793a37dbfa97b3c023014
100b3e90 3 4bc724f3b1d0caf4fe369c18cba3102e6c4ea057f63fe1587e3973134a7f755e
100b41f0 243 37ee7734f4c9ae52e4413cef312d2ceb1258a158623d30320df2d64f710892d5
100b4010 95 c66f026ba189ef410df29b3407c3d038d684760a44c0f104db47ed44f64c188c
100b3f50 49 3160b07447da0d63ff5e97b6effdad75183c5bd3efeb02b32eada402b5091f91
100b4440 81 30c4307f4fc7d6fe59d3ed85f449f8bd66418be251b573c7fef00a96f7ee2369
100b42f0 126 653296210e977fbd40e1e50a87029bb37598d254819263520b088f5e4580521d
100b3d90 181 0a91fe36d8592b14f20ec41cf90bce6dbdf10a557a1e628094717d84b8fa6f99'''
PIN_TEXT='''100b3f59|call 0x100c19a0
100b3f5e|test eax,eax
100b3f67|mov ecx,DWORD PTR [ebp+0x8]
100b3f77|call 0x10117010
100b3f7e|ret 0x4
100b401b|call 0x100c1ec0
100b4020|test eax,eax
100b4039|mov edx,DWORD PTR [ecx+0x1d0]
100b4054|call 0x1011adc0
100b4064|call 0x1011adc0
100b470d|call DWORD PTR [eax+0x8]
100b4710|cmp DWORD PTR [esi+0x368],0x0
100b471c|mov DWORD PTR [esp],0x0
100b4723|call 0x1000eda0
100b4728|fstp st(0)
100b472a|cmp DWORD PTR [esi+0xf8],0x0
100b4733|cmp DWORD PTR [esi+0xfc],0x0
100b4746|mov DWORD PTR [ecx+0x138],eax
100b4759|mov DWORD PTR [esi+0xf8],0x0
100b476a|mov DWORD PTR [esi+0xf4],eax
100b4773|mov DWORD PTR [eax+0x134],0x0
100b477d|cmp DWORD PTR [esi+0x368],0x0
100b4789|mov DWORD PTR [eax+0x13c],0x0
100b462f|inc DWORD PTR [eax+0x12c]
100b4635|call 0x1000e9e0
100b4645|ucomiss xmm1,xmm0
100b4649|test ah,0x44
100b464c|jp 0x100b4662
100b465d|call 0x1000e9e0
100b4672|ret 0x10
100b4680|mov DWORD PTR [esp],0x3dcccccd
100b4687|call 0x1000eda0
100b4692|fstp st(0)
100b46be|call DWORD PTR ds:0x1022303c
100b41f3|call 0x1000e8d0
100b4261|call eax
100b4263|movss xmm0,DWORD PTR [esi+0x58]
100b4268|fstp st(0)
100b4286|addsd xmm0,QWORD PTR ds:0x101a1e78
100b4297|call DWORD PTR [eax+0x10]
100b429c|call 0x1000e9e0'''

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
 for vt,name,spawn in [(0x101d03f4,'CCycler',0x100b41f0),(0x101d0644,'CGenericCycler',0x100b4440),(0x101d088c,'CCyclerProbe',0x100b42f0)]:
  td=p.u(p.u(vt-4)+12);assert p.z(td+8)=='.?AV'+name+'@@'
  for off,entry in {0x2c:spawn,0x38:0x100b4010,0x3c:0x100b3f50,0x64:0x100b4620,0xbc:0x100b3e90,0xe0:0x100b4700,0xe8:0x100b49c0,0x130:0x100bcdc0,0x10:0x1000d3b0,8:0x1000e1f0}.items():assert p.u(vt+off)==entry
 t,np,off,count,flags=struct.unpack('<IIIHH',p.raw(0x10216a18,16))
 assert (t,p.z(np),off,count,flags)==(10,'m_animate',0x368,1,0)
 assert p.z(0x101d0638)=='CCycler'
 assert p.z(0x101d0ae4)=='cycler at %.0f %.0f %0.f missing modelname'
 assert p.z(0x101d0ad0)=='models/prdroid.mdl'
 assert p.z(0x101d0b10)=='cycler'
 assert p.z(0x101d0b18)=='sequence: %d, frame %.0f\n'
 assert struct.unpack('<d',p.raw(0x101a1e78,8))[0]==1.0
 assert struct.unpack('<f',p.raw(0x101a1ee4,4))[0]==16.0
 # Complete exit cleanup, independently of saved-C signatures.
 for a,n,sha in (x.split() for x in BODY_TEXT.splitlines()):
  a=int(a,16);end=a+int(n)
  exits=[v for k,v in instructions.items() if a<=k<end and v.startswith('ret')]
  expected='ret 0x1c' if a==0x100b3d90 else 'ret 0x10' if a in (0x100b4620,0x100b49c0) else 'ret 0x4' if a in (0x100b4010,0x100b3f50) else 'ret'
  assert exits and all(x==expected for x in exits),(hex(a),exits)
 # UCOMISS flags, followed by TEST AH,44h / JP: only ordered zero falls through.
 masked={'less':0,'equal':0x40,'greater':0,'unordered':0x44}
 assert [k for k,v in masked.items() if v.bit_count()%2]==['equal']
 assert len(ranges)==10 and sum(r['bytes'] for r in ranges)==1152
 assert sum(len(r['instructions']) for r in ranges)==311
 print(json.dumps(dict(status='PASS',primary_count=10,primary_bytes=1152,primary_instructions=311,instruction_pins=len(PIN_TEXT.splitlines()),target_executed=False,interpreted_cases=0),indent=2))

if __name__=='__main__':main()
