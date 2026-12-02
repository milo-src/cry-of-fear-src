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
assert e['primary']==['10032e70','10038dc0']
assert struct.unpack('<I',raw(0x101ad704+0x158,4))[0]==0x10032e70
for a,x in [(0x101a1e30,.4),(0x101ab018,6.9),(0x101a1e60,.75),(0x101a1df8,.1)]:assert struct.unpack('<d',raw(a,8))[0]==x
for a,x in [(0x101a1390,1.),(0x101a1380,2.),(0x101a1ea0,3.),(0x101a1eb8,4.)]:assert struct.unpack('<f',raw(a,4))[0]==x
for a,bits in [(0x101ab65c,0x3c0f0846),(0x101ab660,0x3cd67770),(0x101ab668,0x3d566278),(0x101ab66c,0x3db280f1)]:assert struct.unpack('<I',raw(a,4))[0]==bits
anchors={
0x10032e95:'je 0x10032f9b',0x10032e9b:'push DWORD PTR [ecx+0x1e70]',0x10032eae:'push DWORD PTR [ecx+0x1e74]',0x10032ebf:'mov ecx,0x102118c0',0x10032ecc:'test al,al',0x10032ece:'je 0x10032ef8',0x10032ed0:'cmp DWORD PTR ds:0x102119a8,0x0',0x10032ed7:'jne 0x10032ee8',0x10032edf:'mov ds:0x102119a8,eax',0x10032ee6:'je 0x10032ef8',0x10032eee:'mov ecx,0x102118c0',0x10032efa:'je 0x10032f06',0x10032f00:'jne 0x10032f9b',
0x10032f0e:'je 0x10032f3d',0x10032f19:'push esi',0x10032f20:'btr ecx,eax',0x10032f23:'mov DWORD PTR [edx+0x16c],ecx',0x10032f31:'call DWORD PTR [eax+0x90]',0x10032f3d:'mov DWORD PTR [eax+0x624],0x0',0x10032f4b:'call DWORD PTR [eax+0x160]',0x10032f55:'je 0x10032f83',0x10032f57:'mov edi,DWORD PTR [ebp-0x4]',0x10032f5e:'call DWORD PTR [eax+0x144]',0x10032f68:'call DWORD PTR [eax+0x150]',0x10032f74:'mov DWORD PTR [eax+0x252c],edi',0x10032f85:'jne 0x10032f5a',
0x10032f9b:'cmp DWORD PTR [esi+0x200],0xd',0x10032fa2:'xorps xmm0,xmm0',0x10032fa5:'movaps XMMWORD PTR [ebp-0x20],xmm0',0x10032fa9:'jne 0x100331ec',0x10032fb7:'je 0x100331ec',0x10032fbd:'push 0xd',0x10032fc8:'je 0x100331ec',0x10032fdb:'comiss xmm0,DWORD PTR [eax+0x208]',0x10032fe2:'jbe 0x10033150',0x10032fe8:'cmp DWORD PTR [eax+0x248],0x1',0x10032fef:'jne 0x10033150',0x10033002:'and DWORD PTR [eax+0x5d0],0xffffffef',0x1003301b:'mov DWORD PTR [eax+0x248],0x2',0x1003302f:'mov DWORD PTR [eax+0x114],0x0',
0x10032ffb:'push 0x64',0x10032ffd:'push 0x20',0x1003300c:'mov DWORD PTR [esp+0x4],0x0',0x10033014:'mov DWORD PTR [esp],0x0',0x10033028:'push 0x101a8ac8',0x1003302d:'push 0x1',0x1003305e:'push DWORD PTR ds:0x10226660',0x10033064:'push 0x8',0x1003306c:'push 0x0',0x1003308b:'push DWORD PTR ds:0x10226490',0x10033091:'push 0x1',0x10033099:'mov eax,DWORD PTR [esi+0x4]',0x1003309f:'push DWORD PTR [eax+0x20c]',0x100330b2:'push 0x101ae008',0x100330bd:'push 0x1',0x100330c5:'mov ecx,DWORD PTR [edi+0x16c]',0x100330d0:'je 0x100330e2',0x100330e2:'push 0x101adccc',0x100330f0:'push 0x0',
0x10033101:'cmp BYTE PTR [edi+0x1f8],0x0',0x10033108:'jne 0x10033150',0x1003310e:'push 0x0',0x10033110:'push 0x1',0x10033112:'push 0x4',0x10033114:'call DWORD PTR [eax+0x198]',0x10033129:'cvtps2pd xmm0,xmm0',0x1003312c:'addsd xmm0,QWORD PTR ds:0x101a1e30',0x10033134:'cvtpd2ps xmm0,xmm0',0x10033138:'movss DWORD PTR [eax+0x308],xmm0',0x10033140:'movss DWORD PTR [esi+0x1d8],xmm0',0x10033148:'movss DWORD PTR [esi+0x1d0],xmm0',
0x10033159:'cmp DWORD PTR [eax+0x248],0x1',0x10033166:'jne 0x100331de',0x1003316d:'or ecx,0x10',0x1003317f:'comiss xmm0,DWORD PTR [edi+0x1fc]',0x10033186:'jbe 0x100331ec',0x1003318e:'push 0x64',0x10033190:'push 0x0',0x10033198:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x100331a0:'mov DWORD PTR [esp],0x3e99999a',0x100331a7:'push 0x101a8ac8',0x100331ac:'push 0x1',0x100331c8:'addsd xmm0,QWORD PTR ds:0x101ab018',0x100331d4:'movss DWORD PTR [edi+0x1fc],xmm0',0x100331e3:'and ecx,0xffffffef',
0x100331ec:'cmp DWORD PTR [esi+0x204],0x2',0x100331f3:'je 0x10033207',0x100331f5:'cmp DWORD PTR [esi+0x200],0x2',0x100331fc:'jne 0x1003337a',0x10033213:'cmp DWORD PTR ds:0x102119a0,eax',0x10033219:'je 0x10033296',0x1003321b:'mov ds:0x102119a0,eax',0x10033231:'push DWORD PTR ds:0x1022660c',0x10033237:'push 0x1',0x10033245:'mov ecx,DWORD PTR [eax+0x624]',0x1003325d:'push DWORD PTR ds:0x102119a0',0x1003326f:'push DWORD PTR [eax+0x1e70]',0x10033281:'push DWORD PTR [eax+0x1e74]',
0x10033296:'cmp DWORD PTR [esi+0x200],0x2',0x1003329d:'jne 0x100332d5',0x100332ae:'cmp DWORD PTR [ecx+0x114],eax',0x100332b4:'je 0x100332d5',0x100332b6:'mov DWORD PTR [ecx+0x114],eax',0x100332c3:'push DWORD PTR [eax+0x114]',0x100332c9:'push DWORD PTR [esi+0x160]',0x100332cf:'call DWORD PTR [edx+0x19c]',0x100332db:'cmp BYTE PTR [ecx+0x1ec0],0x1',0x100332e2:'jne 0x1003337a',0x100332ed:'test al,al',0x100332ef:'jne 0x1003337a',0x100332fb:'push 0x2',0x10033304:'je 0x1003337a',0x1003330c:'cmp BYTE PTR [eax+0x1f1c],0x0',0x1003331e:'push DWORD PTR ds:0x10226578',0x10033324:'push 0x1',0x10033326:'je 0x1003333a',0x1003332e:'push 0x0',0x10033336:'push 0x1',0x10033340:'push 0x0',0x10033348:'push 0x0',0x1003335f:'push DWORD PTR [eax+0x5cc]',0x10033370:'add esp,0x4',0x10033373:'mov BYTE PTR [eax+0x1ec0],0x0',
0x10033383:'comiss xmm0,DWORD PTR [esi+0x100]',0x1003338a:'jbe 0x100333fe',0x1003338c:'comiss xmm0,DWORD PTR [esi+0x1cc]',0x10033393:'jbe 0x100333de',0x10033395:'comiss xmm0,DWORD PTR [esi+0x1d0]',0x1003339c:'jbe 0x100333de',0x1003339e:'comiss xmm0,DWORD PTR [esi+0x1d4]',0x100333a5:'jbe 0x100333de',0x100333b3:'comiss xmm0,xmm1',0x100333b6:'jbe 0x100333cf',0x100333bb:'subsd xmm0,QWORD PTR ds:0x101a1e60',0x100333c7:'movss DWORD PTR [esi+0x118],xmm0',0x100333cf:'comiss xmm1,xmm0',0x100333d2:'jbe 0x100333de',0x100333d4:'mov DWORD PTR [esi+0x118],0x0',0x100333ea:'addsd xmm0,QWORD PTR ds:0x101a1df8',0x100333f6:'movss DWORD PTR [esi+0x100],xmm0',
0x100333fe:'cmp DWORD PTR [esi+0x128],0x2',0x10033405:'jne 0x10033424',0x10033407:'cmp DWORD PTR [esi+0x1f0],0x0',0x1003340e:'jne 0x10033424',0x10033410:'mov DWORD PTR ds:0x102119d0,0x0',0x1003341a:'mov DWORD PTR [esi+0x128],0x0',
0x10033434:'comiss xmm1,xmm0',0x10033437:'ja 0x100334b8',0x10033439:'comiss xmm0,xmm1',0x10033444:'jb 0x1003345c',0x10033446:'comiss xmm1,xmm0',0x10033449:'jbe 0x1003345c',0x1003345c:'comiss xmm0,xmm1',0x10033467:'jb 0x1003347f',0x10033469:'comiss xmm1,xmm0',0x1003346c:'jbe 0x1003347f',0x1003347f:'comiss xmm0,xmm1',0x1003348a:'jb 0x100334a2',0x1003348c:'comiss xmm1,xmm0',0x1003348f:'jbe 0x100334a2',0x100334a2:'comiss xmm0,xmm1',0x100334a5:'jb 0x100334b8',0x10033453:'mov DWORD PTR [ebp-0x8],0x3c0f0846',0x10033476:'mov DWORD PTR [ebp-0x8],0x3cd67770',0x10033499:'mov DWORD PTR [ebp-0x8],0x3d566278',0x100334af:'mov DWORD PTR [ebp-0x8],0x3db280f1',0x100334bc:'mov DWORD PTR [ebp-0x8],0x0',0x100334c8:'unpcklps xmm0,xmm0',0x100334cb:'movq QWORD PTR [esi+0x18c],xmm0',0x100334d3:'mov DWORD PTR [esi+0x194],eax',
0x10038dc3:'mov eax,DWORD PTR [ebp+0x8]',0x10038dc8:'je 0x10038dd9',0x10038dca:'cmp DWORD PTR [eax+0x624],0x0',0x10038dd1:'je 0x10038dd9',0x10038dd3:'mov al,0x1',0x10038dd6:'ret 0x4',0x10038dd9:'xor al,al',0x10038ddc:'ret 0x4',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10032ea1,0x100e0310),(0x10032eb4,0x100e0310),(0x10032ec7,0x10038dc0),(0x10032ef3,0x10038fc0),(0x10032f8d,0x100f1df0),(0x10032fbf,0x100e0310),(0x10033048,0x100fc9f0),(0x100331b4,0x100fc9f0),(0x100332e8,0x100e4e00),(0x100332fd,0x100e0310),(0x10033365,0x100334f0),(0x100334d9,0x1011d560)]
for a,d in calls:rel(a,d)
body={a:t for a,t in ins.items()if 0x10032e70<=a<0x100334e7}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert [a for a,t in body.items()if t=='ret']==[0x10032f82,0x10032f9a,0x100334e6]
assert not any('0x21f0'in t for t in body.values())
engine_calls={
0x10033066:0x10223000,0x1003306e:0x10223008,0x10033074:0x10223004,
0x10033093:0x10223000,0x100330a5:0x10223064,0x100330ac:0x10223010,0x100330b7:0x10223020,0x100330bf:0x10223008,0x100330e7:0x10223020,0x100330f2:0x10223010,0x100330fb:0x10223004,
0x10033239:0x10223000,0x10033257:0x10223020,0x10033263:0x10223008,0x10033275:0x10223008,0x10033287:0x10223008,0x10033290:0x10223004,
0x10033328:0x10223000,0x10033330:0x10223008,0x1003333a:0x10223000,0x10033342:0x10223008,0x1003334a:0x10223008,0x10033353:0x10223004}
assert {a:int(t.rsplit(':',1)[1],16)for a,t in body.items()if t.startswith('call DWORD PTR ds:')}==engine_calls
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==2 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS Dual ItemPostFrame: 5 C / 5 ASM / {rows} byte rows; 2 new cards; inventory/right frame, flare/SMS wire, recovery/cone and AL-only predicate')
