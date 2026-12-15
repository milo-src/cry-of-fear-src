"""Independent selected-instruction and identity audit; read-only original PE."""
from pathlib import Path
import hashlib, importlib.util, json, re
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('established_pe', ROOT/'analysis/server-stranger-player-effect/capture.py')
h=importlib.util.module_from_spec(spec);spec.loader.exec_module(h)
BODIES={
0x10076fe0:(339,'f17e3e4d24460a8d20a6b9c2958138a2d3204c240f4a0b98b07b90c0d4497221'),
0x100771f0:(71,'15429dd88c3bfac8b1668498c701185930e89bd0753c4201211e32dc2cc712b7'),
0x10077240:(129,'520904f705bc803910aaa154edd27d84cbb5fcd900c4b7937a5e9e9b87ba9215')}
PINS={
0x10076fe6:'mov edi,DWORD PTR [ebp+0x8]',
0x10076fe9:'mov ebx,ecx',
0x10077021:'call 0x1016b55e',
0x10077029:'mov DWORD PTR [ebx+0xdc],eax',
0x1007702f:'mov DWORD PTR [edi+0xc],0x1',
0x10077070:'call DWORD PTR ds:0x10223054',
0x10077079:'mov DWORD PTR [ebx+0x18],eax',
0x100770bd:'call 0x1016b55e',
0x100770c5:'mov DWORD PTR [ebx+0x60],eax',
0x1007710c:'call 0x1016b55e',
0x10077114:'mov DWORD PTR [ebx+0x64],eax',
0x10077125:'mov DWORD PTR [edi+0xc],0x0',
0x100771f1:'mov esi,ecx',
0x100771f6:'add eax,0x8',
0x100771f9:'push eax',
0x100771fa:'push esi',
0x100771fb:'call 0x10119fe0',
0x10077200:'mov eax,DWORD PTR [esi+0x4]',
0x10077206:'mov DWORD PTR [eax+0x10c],0x0',
0x10077210:'mov eax,DWORD PTR [esi+0x4]',
0x10077213:'mov DWORD PTR [eax+0x118],0x80',
0x1007721d:'mov ecx,DWORD PTR [esi+0x4]',
0x10077220:'movq xmm0,QWORD PTR ds:0x10222f34',
0x10077229:'movq QWORD PTR [ecx+0x74],xmm0',
0x1007722e:'mov eax,ds:0x10222f3c',
0x10077233:'mov DWORD PTR [ecx+0x7c],eax',
0x1007724b:'call 0x10118460',
0x10077250:'mov esi,eax',
0x10077257:'je 0x100772bc',
0x10077261:'call 0x10118460',
0x10077266:'mov edi,eax',
0x1007726d:'je 0x100772bb',
0x1007726f:'mov ebx,DWORD PTR [ebx+0xdc]',
0x10077275:'test ebx,ebx',
0x10077277:'je 0x100772ab',
0x10077279:'push DWORD PTR [esi+0x4]',
0x1007727c:'call 0x1005fbc0',
0x10077281:'movd xmm0,ebx',
0x10077285:'mov ecx,esi',
0x10077287:'cvtdq2ps xmm0,xmm0',
0x1007728a:'mov DWORD PTR [esp],0x0',
0x10077291:'push 0x3',
0x10077293:'push edi',
0x10077294:'push edi',
0x10077295:'movss DWORD PTR [eax+0xdc],xmm0',
0x1007729d:'mov eax,DWORD PTR [esi]',
0x1007729f:'call DWORD PTR [eax+0xe8]',
0x100772b0:'push 0x1',
0x100772b2:'call DWORD PTR ds:0x1022303c'}

def main():
 p=h.PE(); ins={};ranges=[]
 for a,(n,sha) in BODIES.items():
  assert hashlib.sha256(p.raw(a,n)).hexdigest()==sha
  source=ROOT/f'decompiled/server/partial-pass/functions/{a:#x}.c'
  match=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',source.read_text('utf8'))
  assert tuple(int(x,16) for x in match.groups())==(a,a+n-1)
  r=h.disassemble(p,a,n);ranges.append(r)
  ins.update({int(i['address'],16):i['instruction'] for i in r['instructions']})
 for a,expected in PINS.items():assert ins[a]==expected,(hex(a),ins[a],expected)
 assert [i['instruction'] for i in ranges[0]['instructions'] if i['instruction'].startswith('ret')]==['ret 0x4']*5
 assert [i['instruction'] for i in ranges[1]['instructions'] if i['instruction'].startswith('ret')]==['ret']
 assert [i['instruction'] for i in ranges[2]['instructions'] if i['instruction'].startswith('ret')]==['ret 0x10']*2
 for a,expected in {0x101bb274:'linechange',0x101a247c:'movewith',0x101a2488:'skill',0x101a2490:'style',0x101b5fb4:'subtitle_main',0x101a2130:'player',0x101b5fc4:'SUBTITLE CHANGE: Could not change number!\n'}.items():assert p.z(a)==expected,(hex(a),p.z(a))
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 assert p.z(td+8)=='.?AVCSubtitleChange@@'
 assert {off:p.u(vt+off) for off in (0x2c,0x34,0xe8)}=={0x2c:0x100771f0,0x34:0x10076fe0,0xe8:0x10077240}
 assert p.raw(0x10212e18,16).hex()=='0a00000034b11b10dc00000001000000'
 assert p.z(p.u(0x10212e1c))=='LineToChange'
 # Shared vector is virtual-tail storage, not pinned live zero values.
 vector=0x10222f34-p.base
 section=[s for s in p.sections if s[2]<=vector and vector+12<=s[2]+s[1]]
 assert len(section)==1 and vector>=section[0][2]+section[0][3]
 print(json.dumps(dict(status='PASS',binary_sha256=h.EXPECTED,primary_bytes=539,
  primary_instructions=sum(len(r['instructions']) for r in ranges),instruction_pins=len(PINS),
  target_executed=False,interpreted_cases=0,scope='Complete primary identity and selected ABI/callback/conversion pins; semantic audit in review.md.'),indent=2))

if __name__=='__main__':main()

