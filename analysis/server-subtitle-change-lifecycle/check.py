"""Independent static lifecycle pins, no target loading or execution."""
from pathlib import Path
import hashlib, importlib.util, json, re, struct
ROOT=Path(__file__).resolve().parents[2]
s=importlib.util.spec_from_file_location('established_pe',ROOT/'analysis/server-stranger-player-effect/capture.py')
h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
BODIES={
0x10076f80:(92,'52134918646f74d57b88569dd8440fcf6bbe14b8833d15d2300eb6dfcdfa5b67'),
0x10077150:(49,'43553bf2487970c707c7cdb03a76f89d8b1065e26444ad0b6765bdc873596d54'),
0x10077190:(95,'9634ef6fc58608b04f20511157068875217fe0ea30239a5faa8c741cb042f0be'),
0x100772d0:(5,'2d3b8317f81d98fb6f49e8a0b9ac08c673e816147b2d443db1ddbf86a84d20b6')}
PINS={
0x10076f84:'mov esi,DWORD PTR [ebp+0x8]',
0x10076f8e:'call DWORD PTR ds:0x10222f9c',
0x10076f96:'je 0x10076f9e',
0x10076f98:'lea esi,[eax+0x80]',
0x10076fa1:'mov ecx,DWORD PTR [esi+0x20c]',
0x10076fa9:'je 0x10076fb2',
0x10076fab:'mov eax,DWORD PTR [ecx+0x7c]',
0x10076fb0:'jne 0x10076fd9',
0x10076fb2:'push 0xe0',
0x10076fb7:'push ecx',
0x10076fb8:'call DWORD PTR ds:0x10223044',
0x10076fc6:'je 0x10076fd4',
0x10076fc8:'mov DWORD PTR [eax],0x101bb148',
0x10076fce:'mov DWORD PTR [eax+0x4],esi',
0x10076fd4:'xor eax,eax',
0x10076fd6:'mov DWORD PTR [eax+0x4],esi',
0x10077154:'push DWORD PTR [ebp+0x8]',
0x10077157:'mov esi,ecx',
0x10077159:'call 0x10017f30',
0x1007715e:'test eax,eax',
0x10077160:'jne 0x10077167',
0x10077167:'mov ecx,DWORD PTR [ebp+0x8]',
0x1007716a:'push 0x1',
0x1007716c:'push 0x10212e18',
0x10077171:'push esi',
0x10077172:'push 0x101bb264',
0x10077177:'call 0x10117010',
0x10077195:'mov edi,DWORD PTR [ebp+0x8]',
0x10077198:'mov esi,ecx',
0x1007719b:'call 0x10018000',
0x100771a0:'test eax,eax',
0x100771a2:'jne 0x100771aa',
0x100771aa:'mov ecx,DWORD PTR [esi+0x4]',
0x100771ad:'mov eax,ds:0x10223188',
0x100771b4:'push 0x10212e18',
0x100771b9:'mov edx,DWORD PTR [ecx+0x1d0]',
0x100771bf:'mov eax,DWORD PTR [eax+0x98]',
0x100771c6:'push 0x101bb264',
0x100771cb:'test edx,edx',
0x100771cd:'je 0x100771df',
0x100771cf:'add eax,edx',
0x100771d1:'mov ecx,edi',
0x100771d4:'call 0x1011adc0',
0x100771df:'add eax,DWORD PTR [ecx]',
0x100771e1:'mov ecx,edi',
0x100771e4:'call 0x1011adc0',
0x100772d0:'jmp 0x10076f80'}

def main():
 p=h.PE();ins={};ranges=[]
 for a,(n,sha) in BODIES.items():
  assert hashlib.sha256(p.raw(a,n)).hexdigest()==sha
  source=ROOT/f'decompiled/server/partial-pass/functions/{a:#x}.c'
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',source.read_text('utf8'))
  assert tuple(int(x,16) for x in m.groups())==(a,a+n-1)
  r=h.disassemble(p,a,n);ranges.append(r)
  ins.update({int(i['address'],16):i['instruction'] for i in r['instructions']})
 for a,expected in PINS.items():assert ins[a]==expected,(hex(a),ins[a],expected)
 for r,expected in zip(ranges,[['ret']*2,['ret 0x4']*2,['ret 0x4']*3,[]]):
  assert [i['instruction'] for i in r['instructions'] if i['instruction'].startswith('ret')]==expected
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 assert p.z(td+8)=='.?AVCSubtitleChange@@'
 assert p.u(vt+0x38)==0x10077190 and p.u(vt+0x3c)==0x10077150
 assert p.z(0x101bb264)=='CSubtitleChange'
 assert p.raw(0x10212e18,16).hex()=='0a00000034b11b10dc00000001000000'
 assert p.z(p.u(0x10212e1c))=='LineToChange'
 # Independent PE export name/ordinal/address traversal.
 nt=struct.unpack_from('<I',p.data,60)[0]
 erva,esz=struct.unpack_from('<II',p.data,nt+120);d=p.base+erva
 labels=[]
 for i in range(p.u(d+24)):
  name=p.z(p.base+p.u(p.base+p.u(d+32)+4*i))
  o=struct.unpack('<H',p.raw(p.base+p.u(d+36)+2*i,2))[0]
  address=p.base+p.u(p.base+p.u(d+28)+4*o)
  if address==0x100772d0:labels.append((name,o+p.u(d+16)))
 assert labels==[('subtitle_linechange',751)]
 assert not erva<=0x100772d0-p.base<erva+esz
 print(json.dumps(dict(status='PASS',binary_sha256=h.EXPECTED,primary_bytes=241,
  primary_instructions=sum(len(r['instructions']) for r in ranges),instruction_pins=len(PINS),
  target_executed=False,interpreted_cases=0,scope='Complete primary identity, selected ABI/control-flow pins, descriptor and exact export; semantic review in review.md.'),indent=2))

if __name__=='__main__':main()
