from pathlib import Path
import hashlib,json,re,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def module(doc,digest):
 b=Path(doc['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==doc['sha256']==digest
 nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in doc.get('source_c',[])+doc.get('sources',[])+doc.get('support_documents',[]):assert sha(R/q['path'])==q['sha256'],q['path']
 ins={};rows=0
 for q in doc['ranges']:
  p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
  assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
  for line in p.read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs);rows+=1
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==hi
 for q in doc['raw']:
  bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
 return raw,ins,rows

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert struct.unpack('<I',raw(0x101a4da8+0x228,4))[0]==0x100e01e0
assert struct.unpack('<f',raw(0x101a9728,4))[0]==32.
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
for a,x in [(0x101a1e28,.35),(0x101ae0a0,.31),(0x101a1e30,.4),(0x101a1e70,.9)]:
 assert struct.unpack('<d',raw(a,8))[0]==x
assert raw(0x101cdfd4,len(b'sk_cof_nightstick\0'))==b'sk_cof_nightstick\0'
at(0x100afc84,'push 0x101cdfd4');rel(0x100afc89,0x100fc6c0);at(0x100afc8e,'fstp DWORD PTR ds:0x10226838')

# Independently enumerate named PE exports, rather than trusting their saved labels.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
rv=struct.unpack_from('<I',b,nt+120)[0];x=struct.unpack('<IIHHIIIIIII',raw(base+rv,40));ob,nf,nn,funcs,names,ords=x[5:]
expected={0x100e7140:(181,'MeleeHitThinkNightStick2','CBasePlayer'),0x100e7490:(183,'MeleeHitThinkNightStick3','CBasePlayer'),0x100e77c0:(185,'MeleeHitThinkNightStick','CBasePlayer'),0x10038df0:(182,'MeleeHitThinkNightStick2','CDualWeaponRight'),0x10038e00:(184,'MeleeHitThinkNightStick3','CDualWeaponRight'),0x10038e10:(186,'MeleeHitThinkNightStick','CDualWeaponRight')}
found=[]
for i in range(nn):
 nm=base+struct.unpack('<I',raw(base+names+i*4,4))[0];oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];entry=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if entry in expected:
  ordinal,fn,cl=expected[entry];name=f'?{fn}@{cl}@@QAEXXZ';assert ob+oi==ordinal and raw(nm,len(name)+1)==name.encode()+b'\0'
  found.append(dict(name=name,entry=hex(entry),ordinal=ordinal))
assert found==e['exports'] and len(found)==6
for a,target in [(0x10038df0,0x100e7140),(0x10038e00,0x100e7490),(0x10038e10,0x100e77c0)]:
 assert raw(a,8)==bytes.fromhex('8b89e800000085c9')
 assert raw(a+8,2)==b'\x0f\x85' and a+14+struct.unpack('<i',raw(a+10,4))[0]==target
 at(a+8,'jne '+hex(target));at(a+14,'ret')

# Common prefix, including explicit stack writes for the three distinct impulses.
for start,imp in [(0x100e7140,(-3.,-8.,0.)),(0x100e7490,(6.,2.,0.)),(0x100e77c0,(1.,1.,8.))]:
 rel(start+0xa,0x100f5db0);rel(start+0x16,0x10119320)
 at(start+0x26,'call DWORD PTR [eax+0x228]')
 at(start+0x31,'movss xmm0,DWORD PTR ds:0x101a9728')
 rel(start+0x95,0x1011a800);rel(start+0xb6,0x100f91b0)
 at(start+0x9a,'add esp,0x8')
 for off,slot,val in [(0x9f,'[esp+0x8]',imp[2]),(0xa7,'[esp+0x4]',imp[1]),(0xaf,'[esp]',imp[0])]:
  bits=struct.unpack('<I',struct.pack('<f',val))[0];at(start+off,f'mov DWORD PTR {slot},{hex(bits)}')

# Each tuple records semantic stages in order, not a byte-derived expected snapshot.
stages=[
 (0x100e7140,0x100e7488,[(0x100e714a,0x100f5db0),(0x100e7156,0x10119320),(0x100e71d5,0x1011a800),(0x100e71f6,0x100f91b0),(0x100e7226,0x1011a7e0),(0x100e72ae,0x100df820),(0x100e72e9,0x100fc9f0),(0x100e7327,0x1011c070),(0x100e736e,0x1011b8f0),(0x100e73ba,0x10119de0),(0x100e73ff,0x100fc9f0),(0x100e7436,0x10119de0),(0x100e747a,0x100fc9f0)]),
 (0x100e7490,0x100e77b2,[(0x100e749a,0x100f5db0),(0x100e74a6,0x10119320),(0x100e7525,0x1011a800),(0x100e7546,0x100f91b0),(0x100e757a,0x1011a7e0),(0x100e7602,0x100df820),(0x100e7651,0x1011c070),(0x100e7698,0x1011b8f0),(0x100e76e4,0x10119de0),(0x100e7729,0x100fc9f0),(0x100e7760,0x10119de0),(0x100e77a4,0x100fc9f0)]),
 (0x100e77c0,0x100e7ae2,[(0x100e77ca,0x100f5db0),(0x100e77d6,0x10119320),(0x100e7855,0x1011a800),(0x100e7876,0x100f91b0),(0x100e78aa,0x1011a7e0),(0x100e7932,0x100df820),(0x100e7981,0x1011c070),(0x100e79c8,0x1011b8f0),(0x100e7a2b,0x100fc9f0),(0x100e7a59,0x10119de0),(0x100e7a90,0x10119de0),(0x100e7ad4,0x100fc9f0)])]
for lo,hi,calls in stages:
 for a,d in calls:rel(a,d)
 body={a:t for a,t in ins.items()if lo<=a<hi}
 assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
 assert not any('0x21f0'in t or '+0x78]'in t or '+0x252c]'in t for t in body.values())
 assert len([t for t in body.values()if t=='ret'])==2
for a,target in [(0x100e7207,0x100e72c3),(0x100e755b,0x100e7624),(0x100e788b,0x100e7954)]:at(a,'jb '+hex(target))
for a,target in [(0x100e723a,0x100e72c3),(0x100e72fd,0x100e7482),(0x100e758e,0x100e77ac),(0x100e7627,0x100e77ac),(0x100e78be,0x100e7adc),(0x100e7957,0x100e7adc)]:at(a,'jbe '+hex(target))
for a in [0x100e721d,0x100e7571,0x100e78a1]:at(a,'push 0x3');at(a+2,'push 0x0')
for start in [0x100e7277,0x100e75cb,0x100e78fb]:
 for off,slot,bits in [(0,'dc','41800000'),(11,'e0','41800000'),(22,'e4','41900000'),(33,'d0','c1800000'),(41,'d4','c1800000'),(48,'d8','c1900000')]:
  disp=256-int(slot,16);at(start+off,f'mov DWORD PTR [ebp-{hex(disp)}],0x{bits}')
for a in [0x100e7335,0x100e765f,0x100e798f]:at(a,'push 0x4001000')
for a in [0x100e7354,0x100e767e,0x100e79ae]:
 at(a,'movss xmm0,DWORD PTR ds:0x10226838');at(a+10,'movss DWORD PTR [esp],xmm0');at(a+18,'call DWORD PTR [eax+0x60]')
for a in [0x100e737a,0x100e76a4,0x100e79d4]:
 at(a,'call DWORD PTR [eax+0x50]');at(a+15,'call DWORD PTR [eax+0x50]');at(a+18,'cmp eax,0x1')
for a,d in [(0x100e73a2,'0x3dcccccd'),(0x100e741e,'0x3e19999a'),(0x100e76cc,'0x3dcccccd'),(0x100e7748,'0x3e19999a'),(0x100e7a41,'0x3dcccccd'),(0x100e7a78,'0x3e19999a')]:
 at(a-8,'mov DWORD PTR [esp+0xc],0x40000000');at(a,f'mov DWORD PTR [esp+0x8],{d}')
 at(a+8,'mov DWORD PTR [esp+0x4],0x3e800000');at(a+16,'mov DWORD PTR [esp],0x40a00000')
for a in [0x100e73c3,0x100e743f,0x100e76ed,0x100e7769,0x100e79ef,0x100e7a99]:
 at(a-4,'push 0x1');at(a-2,'push 0x0');at(a,'call DWORD PTR ds:0x102230b0')
for a,reg in [(0x100e73cf,'esi'),(0x100e76f9,'esi'),(0x100e79fb,'edi')]:
 at(a,'cmp eax,0x1');at(a+3,'mov ecx,0x101b4e18');at(a+8,f'mov {reg},0x101b4e44');at(a+13,f'cmovne ecx,{reg}')
for a in [0x100e7461,0x100e778b,0x100e7abb]:
 at(a,'cmp eax,0x1');at(a+3,'jne '+hex(a+12));at(a+5,'push 0x101b4dc0');at(a+12,'push 0x101b4dec')
for a in [0x100e72c6,0x100e73df,0x100e744b,0x100e7709,0x100e7775,0x100e7a0b,0x100e7aa5]:
 at(a,'push 0x64');at(a+2,'push 0x0');at(a+7,'mov DWORD PTR [esp+0x4],0x3f4ccccd');at(a+15,'mov DWORD PTR [esp],0x3f800000')
at(0x100e72dc,'push 0x101b4e70')

# Direct launch and bounded delayed dispatch; no complete dispatcher claim.
anchors={0x10033a49:'mov bl,BYTE PTR [ebp+0x8]',0x10033a53:'movss xmm0,DWORD PTR [esi+0x1cc]',0x10033a5d:'movss xmm0,DWORD PTR [esi+0x1d0]',0x10033a65:'comiss xmm0,DWORD PTR [eax]',0x10033a68:'ja 0x10033c80',0x10033a7d:'test eax,0x40000',0x10033a82:'jne 0x10033c80',0x10033a88:'test eax,0x200',0x10033a8d:'je 0x10033c80',0x10033a93:'push 0x2',0x10033a95:'push 0x0',0x10033a97:'call DWORD PTR ds:0x102230b0',0x10033ab9:'je 0x10033c67',0x10033abf:'jmp 0x10033bf8',0x10033b14:'mov DWORD PTR [esp],0x3eb33333',0x10033b26:'mov DWORD PTR [eax+0x78],0x100e7490',0x10033b7f:'mov DWORD PTR [esp],0x3e9eb852',0x10033b91:'mov DWORD PTR [eax+0x78],0x100e7140',0x10033c2e:'mov DWORD PTR [esp],0x3ecccccd',0x10033c40:'mov DWORD PTR [eax+0x78],0x100e77c0',0x10033ae6:'mov DWORD PTR ds:0x102119d8,0x7',0x10033b54:'mov DWORD PTR ds:0x102119d8,0x6',0x10033bbf:'mov DWORD PTR ds:0x102119d8,0x5',0x10033bd5:'movss DWORD PTR ds:0x102119dc,xmm0',0x10033bf0:'movss DWORD PTR [esi+0x1cc],xmm0',0x10033c0b:'movss DWORD PTR ds:0x102119b0,xmm0',0x10033c5f:'movss DWORD PTR [esi+0x1d0],xmm0',0x10033c78:'movss DWORD PTR [esi+0x1d8],xmm0',0x10033c14:'ret 0x4',0x10033c83:'ret 0x4',0x10038f1e:'mov DWORD PTR [ecx+0x418],eax',0x10038f18:'je 0x10038f29',0x10038f2a:'ret 0x8',0x10038fca:'mov DWORD PTR [esi+0xe8],edi',0x10039000:'jle 0x1003917f',0x1003900f:'comiss xmm0,DWORD PTR [esi+0x11c]',0x10039016:'jbe 0x1003917f',0x1003901c:'dec ecx',0x10039026:'jmp DWORD PTR [ecx*4+0x1003937c]',0x10039175:'mov DWORD PTR [esi+0x118],0x0'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x10033ad5,0x10038f10),(0x10033b43,0x10038f10),(0x10033bae,0x10038f10),(0x10038f24,0x100deec0),(0x10039073,0x100e77c0),(0x10039083,0x100e7140),(0x10039093,0x100e7490)]:rel(a,d)
assert struct.unpack('<III',raw(0x1003937c+4*4,12))==(0x1003906d,0x1003907d,0x1003908d)
for a in [0x1005d27c,0x1005d2f4]:at(a,'mov DWORD PTR [eax+0x78],0x100e7140')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==7 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all(q['confidence']=='high'for q in notes)
print(f'PASS Nightstick hit: 15 C / 16 ASM / {rows} byte rows; 7 new cards; exports, three trace/recoil/effect paths, wrappers, launch and bounded dispatcher')
