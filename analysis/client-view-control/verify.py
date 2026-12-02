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
  assert '.byte' not in p.read_text() and '(bad)' not in p.read_text(),p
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

raw,ins,rows=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']=='10072710 10076a20 1006ec90 10071af0'.split()
assert len(e['source_c'])==10 and len(e['ranges'])==15 and not e['target_executed']
meta=json.loads((R/'decompiled/client/captures/view-control-native/capture.json').read_text(encoding='utf8'))
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==4
records={}
for batch,count in [('control',4),('viewindex',2)]:
 rs=json.loads((P/(batch+'-rea-evidence.json')).read_text(encoding='utf8'))['records'];assert len(rs)==count
 records.update({q['evidence_id']:q for q in rs})
 assert json.loads((P/(batch+'-rea-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 assert not json.loads((P/(batch+'-rea-close.json')).read_text()).get('isError',False)
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code'
 c=R/'decompiled/client/captures/view-control-native'/f['file'];assert sha(c)==f['sha256'] and c.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 for r in [q]+([records[f['info_evidence_id']]]if 'info_evidence_id'in f else []):
  assert r['subject']['digest']['sha256']==e['sha256'] and r['parameters']['procedure']==f['procedure'] and r['provider']['id']=='ghidra' and r['provider']['version']=='12.1.4'
 if 'info_evidence_id'in f:
  body=records[f['info_evidence_id']]['normalized_result'];assert body['entrypoint']==f['procedure'].split(':')[-1]
  assert [(int(t['start'],16),int(t['end'],16)+1)for t in body['body']['ranges']]==[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==body['entrypoint']]
 else:assert f['procedure'] in ['ram:0x1006ec90','ram:0x10071af0'] and 'native_boundary_source'in f
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1004c4a4 mov esi,DWORD PTR [ebp+0xc]
1004c4a8 mov edi,DWORD PTR [ebp+0x8]
10072710 call DWORD PTR ds:0x101b26d4
10072718 je 0x10072736
1007271a cmp DWORD PTR ds:0x1018d280,0x0
10072721 je 0x10072736
10072723 call DWORD PTR ds:0x101b26d4
10072729 mov ecx,DWORD PTR ds:0x1018d280
1007272f cmp ecx,DWORD PTR [eax]
10072731 je 0x10072736
10072733 mov al,0x1
10072735 ret
10072736 xor al,al
10072738 ret
1006ec93 push DWORD PTR [ebp+0x10]
1006ec96 push DWORD PTR [ebp+0xc]
1006ec99 push DWORD PTR [ebp+0x8]
1006ec9c push 0x1018a0c0
1006eca6 add esp,0x10
1006ecaa ret
10071af3 push DWORD PTR [ebp+0x10]
10071af6 push DWORD PTR [ebp+0x14]
10071afe add esp,0x8
10071b06 mov ecx,DWORD PTR [ebp+0x8]
10071b09 mov DWORD PTR [ecx+0x31c0],eax
10071b0f mov eax,0x1
10071b15 ret
1006d1f6 push 0x1006ec90
1006d1fb push 0x1014e970
1006d200 call DWORD PTR ds:0x101b2650
1006e12d mov DWORD PTR [esi+0x31c0],0x0
1004c5e0 call DWORD PTR ds:0x101b26d4
1004c5e6 mov ecx,DWORD PTR [edi+0x4]
1004c5e9 cmp ecx,DWORD PTR [eax]
1004c5eb jne 0x1004c6a0
1004c607 mov eax,DWORD PTR [esi+0x104]
1004c60d mov ds:0x105593b8,eax
10076a29 mov esi,ecx
10076a2b call DWORD PTR ds:0x101b26e0
10076a31 cmp DWORD PTR ds:0x101b2600,0x0
10076a38 mov eax,DWORD PTR [esi+0xf10]
10076a3e mov ebx,DWORD PTR ds:0x105593b8
10076a44 fstp QWORD PTR [ebp-0x8]
10076a47 cvttss2si edi,DWORD PTR [eax+0xc]
10076a4c je 0x10076bb6
10076a52 cmp DWORD PTR ds:0x1018f648,0x0
10076a59 jne 0x10076bb6
10076a5f test ebx,ebx
10076a61 je 0x10076bb6
10076a67 mov eax,ds:0x101b275c
10076a6c mov eax,DWORD PTR [eax+0x4]
10076a6f call eax
10076a73 je 0x10076a83
10076a75 call DWORD PTR ds:0x101b2768
10076a7d je 0x10076bb6
10076a83 movss xmm0,DWORD PTR [esi+0x1268]
10076a8b cvtps2pd xmm0,xmm0
10076a8e comisd xmm0,QWORD PTR [ebp-0x8]
10076a93 ja 0x10076bb6
10076a99 test BYTE PTR [ebp+0x8],0x20
10076a9d je 0x10076aaa
10076a9f push 0x1
10076aa1 mov ecx,esi
10076aa8 mov edi,eax
10076aaa call DWORD PTR ds:0x101b2768
10076ab2 je 0x10076b4a
10076ab8 mov eax,DWORD PTR [ebp+0x8]
10076abb test al,0x2
10076abd je 0x10076afc
10076abf mov ecx,DWORD PTR ds:0x105593b8
10076ac5 cmp ecx,0x1
10076aca lea ebx,[ecx+0x1]
10076acf cmp ecx,0x2
10076ad4 lea ebx,[ecx+0x2]
10076ad9 cmp ecx,0x4
10076ade lea ebx,[ecx-0x1]
10076ae3 cmp ecx,0x3
10076ae8 lea ebx,[ecx+0x2]
10076aed xor ebx,ebx
10076aef cmp ecx,0x5
10076af2 sete bl
10076af5 lea ebx,[ebx*4+0x2]
10076afc test eax,0x801
10076b01 je 0x10076b4a
10076b03 shr eax,0xb
10076b06 mov ecx,esi
10076b08 and al,0x1
10076b0a movzx eax,al
10076b0d push eax
10076b13 cmp DWORD PTR ds:0x105593b8,0x3
10076b1a jne 0x10076b3d
10076b1c cmp BYTE PTR ds:0x1018d27c,0x0
10076b23 jne 0x10076b33
10076b25 push 0x1055954c
10076b2a call DWORD PTR ds:0x101b2694
10076b33 mov DWORD PTR ds:0x1055b5d4,0x1
10076b3d mov eax,DWORD PTR [esi+0xf0c]
10076b43 mov DWORD PTR [eax+0xc],0x0
10076b4a push edi
10076b4b push ebx
10076b4c mov ecx,esi
10076b53 cmp DWORD PTR ds:0x105593b8,0x5
10076b5a jne 0x10076b9d
10076b5c mov eax,DWORD PTR [ebp+0x8]
10076b5f test al,0x8
10076b61 je 0x10076b6d
10076b63 mov DWORD PTR [esi+0x126c],0x3c23d70a
10076b6d test al,0x10
10076b6f je 0x10076b7b
10076b71 mov DWORD PTR [esi+0x126c],0xbc23d70a
10076b7b test eax,0x200
10076b80 je 0x10076b8c
10076b82 mov DWORD PTR [esi+0x1270],0xc1400000
10076b8c test eax,0x400
10076b91 je 0x10076b9d
10076b93 mov DWORD PTR [esi+0x1270],0x41400000
10076b9d movsd xmm0,QWORD PTR [ebp-0x8]
10076ba2 addsd xmm0,QWORD PTR ds:0x1013ee60
10076baa cvtpd2ps xmm0,xmm0
10076bae movss DWORD PTR [esi+0x1268],xmm0
10076bbc ret 0x4
10076ceb push 0x0
10076ced push 0x1013c8c4
10076cf2 push 0x1014f36c
10076cfd call DWORD PTR ds:0x101b2640
10076d03 push 0x0
10076d05 push 0x1013c8c4
10076d0a push 0x1014f380
10076d0f mov DWORD PTR [esi+0xf0c],eax
10076d15 call DWORD PTR ds:0x101b2640
10076d1e mov DWORD PTR [esi+0xf10],eax
10079a36 mov ecx,0x1018da88
10079a3b push 0x20
10079a42 ret
100661ee cmp DWORD PTR [eax+0x304],0x5d
100661f5 jne 0x10066276
100661fc test al,al
100661fe jne 0x10066276
10066200 cmp DWORD PTR ds:0x10542bc0,0x0
10066207 jne 0x10066276
10066209 call DWORD PTR ds:0x101b26d4
10066211 je 0x10066276
10066213 mov ecx,DWORD PTR [ebx+0x30]
10066216 movss xmm0,DWORD PTR [eax+0xb48]
1006621e subss xmm0,DWORD PTR [ecx+0xb48]
1006622b movss xmm0,DWORD PTR [eax+0xb4c]
10066233 subss xmm0,DWORD PTR [ecx+0xb4c]
10066240 movss xmm0,DWORD PTR [eax+0xb50]
1006624b subss xmm0,DWORD PTR [ecx+0xb50]
1006625e fstp DWORD PTR [ebp-0x34]
10066269 comiss xmm0,DWORD PTR ds:0x1014de9c
10066270 ja 0x1006783a
10066279 cmp DWORD PTR [eax+0x304],0x5e
10066280 jne 0x10066301
10066287 test al,al
10066289 jne 0x10066301
1006628b cmp DWORD PTR ds:0x10542bc0,0x0
10066292 jne 0x10066301
10066294 call DWORD PTR ds:0x101b26d4
1006629c je 0x10066301
100662a1 movss xmm0,DWORD PTR [eax+0xb48]
100662a9 subss xmm0,DWORD PTR [ecx+0xb48]
100662b6 movss xmm0,DWORD PTR [eax+0xb4c]
100662be subss xmm0,DWORD PTR [ecx+0xb4c]
100662cb movss xmm0,DWORD PTR [eax+0xb50]
100662d6 subss xmm0,DWORD PTR [ecx+0xb50]
100662e9 fstp DWORD PTR [ebp-0x34]
100662f4 comiss xmm0,DWORD PTR ds:0x1014de94
100662fb ja 0x1006783a
10067840 ret
10080856 mov ds:0x105440b8,eax
1008085e mov DWORD PTR ds:0x105440bc,0x0
10080868 mov DWORD PTR ds:0x105440c0,0x0
10080872 mov ds:0x105440b4,eax
10080a17 lea esi,[ecx+0x2]
10080a1a cmp esi,DWORD PTR ds:0x105440b8
10080a20 jle 0x10080a31
10080a22 mov DWORD PTR ds:0x105440c0,0x1
10080a2c or eax,0xffffffff
10080a3f mov DWORD PTR ds:0x105440bc,esi
10080a56 movsx eax,cx
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
''')
for a,t in expected.items():at(a,t)
direct={0x1006eca1:0x10071af0,0x10071af9:0x10080850,0x10071b01:0x10080a10,0x10076aa3:0x10077b40,0x10076b0e:0x10076860,0x10076b4e:0x10077540,0x100661f7:0x10072710,0x10066282:0x10072710,0x10066259:0x10094510,0x100662e4:0x10094510,0x10079a2e:0x1007a780,0x10079a3d:0x10076a20,0x1001d5d0:0x1004dfd0}
for a,d in direct.items():rel(a,d)
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}==direct
assert 0x1018a0c0+0x31c0==0x1018d280
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [string(a)for a in [0x1014e970,0x1014f36c,0x1014f380,0x1013c8c4]]==['ViewEntity','spec_autodirector','spec_pip','1']
assert struct.unpack('<d',raw(0x1013ee60,8))[0]==.2
assert [struct.unpack('<f',raw(a,4))[0]for a in [0x1014de94,0x1014de9c]]==[600.,1000.]
assert not any(g in t for a,t in ins.items()if 0x100661eb<=a<0x10066301 for g in ['0x10542bbc','0x105458d0','0x105436d8','0x105433e4'])
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[]
for line in hdr.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)|struct\s+\w+\s*\*\s*(\w+)',line)
 if m:names.append(m[1]or m[2])
apis={0x101b2640:'pfnRegisterVariable',0x101b2650:'pfnHookUserMsg',0x101b26d4:'GetLocalPlayer',0x101b26e0:'GetClientTime',0x101b2694:'SetViewAngles',0x101b275c:'pDemoAPI',0x101b2768:'IsSpectateOnly'}
for a,n in apis.items():assert names[(a-0x101b2608)//4]==n,(hex(a),n,names[(a-0x101b2608)//4])
demo=(R/'external/hlsdk-portable/common/demo_api.h').read_text();assert re.findall(r'\(\*(\w+)\)',demo)[:2]==['IsRecording','IsPlayingback']
# Header-derived x86 layout; no compiled game or target execution.
def clean(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
types={'int':(4,4),'float':(4,4),'qboolean':(4,4),'byte':(1,1),'short':(2,2),'vec3_t':(12,4),'color24':(3,1)}
def layout(body,stop=None):
 offsets={};pos=0;align=1
 for decl in body.split(';'):
  decl=' '.join(decl.split())
  if not decl:continue
  m=re.fullmatch(r'(.+?)\s+(\w+)(?:\[(\w+)\])?',decl);assert m,decl
  ty,name,n=m.groups();size,a=types[ty];count=64 if n=='HISTORY_MAX' else int(n or 1)
  pos=(pos+a-1)//a*a;offsets[name]=pos;pos+=size*count;align=max(align,a)
  if name==stop:break
 return offsets,(pos+align-1)//align*align,align
ent=clean((R/'external/hlsdk-portable/common/entity_state.h').read_text())
body=re.search(r'struct entity_state_s\s*\{(.*?)\};',ent,re.S)[1]
es,sz,al=layout(body);types['entity_state_t']=(sz,al);assert sz==0x154
assert es['iuser1']==0x104 and es['number']==4
const=(R/'external/hlsdk-portable/common/const.h').read_text()
for name,bit in [('ATTACK',0),('JUMP',1),('FORWARD',3),('BACK',4),('USE',5),('MOVELEFT',9),('MOVERIGHT',10),('ATTACK2',11)]:assert re.search(r'#define\s+IN_'+name+r'\s+\(1<<'+str(bit)+r'\)',const)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5
assert {r['address'][2:]for r in notes}==set(e['primary'])|{'10065ef0'}
old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))['client:0x10065ef0'];row=next(r for r in notes if r['address']=='0x10065ef0')
assert all(x in row['details_ru']for x in re.findall(r'^  Разбор: (.+)$',old,re.M))
assert all((R/f).is_file()for r in notes for f in r['evidence_paths'])
print(f'PASS view-control:4 new full C/1 bounded refinement;10 C/15 ASM/{rows} byte rows,{len(expected)} checkpoints,{len(direct)} direct calls,{len(apis)} API slots;6 REA records;static only')

