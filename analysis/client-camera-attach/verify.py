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

raw,ins,rows=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
assert e['primary']==['1006e4b0','1006f890'] and e['module']=='client' and e['target_executed'] is False
assert len(e['source_c'])==7 and len(e['ranges'])==8
meta=json.loads((R/'decompiled/client/captures/camera-attach-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={x['evidence_id']:x for x in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==2
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['subject']['digest']['sha256']==e['sha256'] and q['parameters']['procedure']==f['procedure']
 p=R/'decompiled/client/captures/camera-attach-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert json.loads((P/'rea-request.json').read_text())['target_executed'] is False
for a,t in {
0x1006e4b3:'push DWORD PTR [ebp+0x10]',0x1006e4b6:'push DWORD PTR [ebp+0xc]',0x1006e4b9:'push DWORD PTR [ebp+0x8]',0x1006e4bc:'push 0x1018a0c0',0x1006e4c6:'add esp,0x10',0x1006e4ca:'ret',
0x1006f894:'push DWORD PTR [ebp+0x10]',0x1006f897:'push DWORD PTR [ebp+0x14]',0x1006f8a7:'mov esi,eax',0x1006f8ae:'mov ds:0x10542bc4,eax',0x1006f8b8:'mov ds:0x10542bc8,eax',0x1006f8c6:'cvtdq2ps xmm0,xmm0',0x1006f8c9:'movss DWORD PTR ds:0x105431b4,xmm0',0x1006f8da:'cvtdq2ps xmm0,xmm0',0x1006f8dd:'movss DWORD PTR ds:0x105431b8,xmm0',0x1006f8ea:'movq xmm0,QWORD PTR ds:0x105595cc',0x1006f8f2:'mov eax,ds:0x105595d4',0x1006f8f7:'mov DWORD PTR ds:0x10542bc8,0x1',0x1006f901:'movq QWORD PTR ds:0x105431b4,xmm0',0x1006f909:'mov ds:0x105431bc,eax',0x1006f90e:'mov DWORD PTR ds:0x10542bcc,0x40000000',0x1006f918:'mov DWORD PTR ds:0x10542bd4,0x40000000',0x1006f922:'mov DWORD PTR ds:0x10542bd0,0x41080000',0x1006f92c:'mov BYTE PTR ds:0x10542bb3,0x0',0x1006f933:'mov BYTE PTR ds:0x10559514,0x0',0x1006f93a:'test esi,esi',0x1006f93c:'jg 0x1006f987',
0x1006f93e:'cmp DWORD PTR ds:0x10542bc0,0x0',0x1006f945:'je 0x1006f975',0x1006f947:'movq xmm0,QWORD PTR ds:0x10550324',0x1006f94f:'mov eax,ds:0x1055032c',0x1006f954:'mov DWORD PTR ds:0x10542bc8,0x2',0x1006f95e:'movq QWORD PTR ds:0x105431b4,xmm0',0x1006f966:'mov ds:0x105431bc,eax',0x1006f96b:'mov DWORD PTR ds:0x10542bcc,0x40200000',0x1006f975:'mov DWORD PTR ds:0x10542bc0,0x0',0x1006f97f:'mov eax,0x1',0x1006f986:'ret',
0x1006f987:'push esi',0x1006f988:'call DWORD PTR ds:0x101b26dc',0x1006f98e:'movq xmm0,QWORD PTR ds:0x105595cc',0x1006f996:'mov ds:0x10542bc0,eax',0x1006f99b:'mov eax,ds:0x105595d4',0x1006f9a0:'push 0x105431c0',0x1006f9a5:'movq QWORD PTR ds:0x105431cc,xmm0',0x1006f9ad:'mov ds:0x105431d4,eax',0x1006f9b2:'call DWORD PTR ds:0x101b2690',0x1006f9bb:'mov eax,0x1',0x1006f9c2:'ret',
0x10080856:'mov ds:0x105440b8,eax',0x1008085e:'mov DWORD PTR ds:0x105440bc,0x0',0x10080868:'mov DWORD PTR ds:0x105440c0,0x0',0x10080872:'mov ds:0x105440b4,eax',0x100808b6:'lea edx,[ecx+0x1]',0x100808bf:'jle 0x100808cf',0x100808c1:'mov DWORD PTR ds:0x105440c0,0x1',0x100808cb:'or eax,0xffffffff',0x100808d4:'mov DWORD PTR ds:0x105440bc,edx',0x100808da:'movzx eax,BYTE PTR [eax+ecx*1]',
0x100809b8:'lea edi,[esi+0x4]',0x100809bb:'cmp edi,DWORD PTR ds:0x105440b8',0x100809c1:'jle 0x100809d3',0x100809c4:'mov DWORD PTR ds:0x105440c0,0x1',0x100809ce:'or eax,0xffffffff',0x100809d2:'ret',0x100809d8:'mov DWORD PTR ds:0x105440bc,edi',0x100809df:'movzx edx,BYTE PTR [eax+esi*1+0x3]',0x100809e4:'movzx ecx,BYTE PTR [eax+esi*1+0x2]',0x100809e9:'shl edx,0x8',0x100809ee:'movzx ecx,BYTE PTR [eax+esi*1+0x1]',0x100809f3:'movzx eax,BYTE PTR [eax+esi*1]',0x100809f7:'shl edx,0x8',0x100809fc:'shl edx,0x8',0x100809ff:'add eax,edx',0x10080a17:'lea esi,[ecx+0x2]',0x10080a20:'jle 0x10080a31',0x10080a22:'mov DWORD PTR ds:0x105440c0,0x1',0x10080a2c:'or eax,0xffffffff',0x10080a3f:'mov DWORD PTR ds:0x105440bc,esi',0x10080a53:'add cx,ax',0x10080a56:'movsx eax,cx',
0x1006d2bc:'push 0x1006e4b0',0x1006d2c1:'push 0x1014e9f0',0x1006d2c6:'call DWORD PTR ds:0x101b2650',0x1001d5a7:'mov ecx,0x65',0x1001d5ac:'mov eax,DWORD PTR [ebp+0x8]',0x1001d5b1:'mov esi,eax',0x1001d5b3:'mov edi,0x101b2608',0x1001d5b8:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',0x1001d5c9:'mov edi,0x101b2608'
}.items():at(a,t)
for a,d in {0x1006e4c1:0x1006f890,0x1006f89a:0x10080850,0x1006f8a2:0x10080a10,0x1006f8a9:0x100808b0,0x1006f8b3:0x100808b0,0x1006f8bd:0x100809b0,0x1006f8d1:0x100809b0,0x1006f8e5:0x100809b0}.items():rel(a,d)
assert raw(0x1014e9f0,10)==b'AttachCam\0'
for q in e['runtime_globals']:
 try:raw(int(q['address'],16),q['size'])
 except AssertionError:pass
 else:raise AssertionError(('global unexpectedly file-backed',q))
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')]
names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert names[18]=='pfnHookUserMsg' and names[34]=='GetViewAngles' and names[53]=='GetEntityByIndex'
assert [0x101b2608+i*4 for i in [18,34,53]]==[0x101b2650,0x101b2690,0x101b26dc]
# Re-check server proof and binding without merging module address spaces.
server_digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
se=json.loads((R/'analysis/server-camera-cutscene/evidence.json').read_text());sr,si,srows=module(se,server_digest)
for a,t in {0x100a44d2:'call DWORD PTR ds:0x10223010',0x100a44d8:'push 0x0',0x100a44da:'call DWORD PTR ds:0x10223008',0x100a44e3:'call DWORD PTR ds:0x10223004',0x1009f60d:'push 0x0',0x1009f60f:'call DWORD PTR ds:0x10223010',0x1009f615:'push 0x0',0x1009f617:'call DWORD PTR ds:0x10223008',0x1009f61d:'call DWORD PTR ds:0x10223004'}.items():assert si[a]==t
old=json.loads((R/'analysis/server-entity-lifecycle/evidence.json').read_text());vt=next(x for x in old['vtables']if x['address']=='0x101a9e04');bs=bytes.fromhex(vt['bytes_hex']);assert sr(0x101a9e04,len(bs))==bs and hashlib.sha256(bs).hexdigest()==vt['sha256'];assert struct.unpack_from('<I',bs,0x11c)[0]==0x100bf310
# Native call order and failure blocks imply this short-message cursor/bad state.
cursor=0;bad=0;length=3
for width in [2,1,1,4,4,4]:
 if cursor+width<=length:cursor+=width
 else:bad=1
assert (cursor,bad)==(3,1)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==2 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all(r['module']=='client' and r['confidence']=='high' and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS AttachCam client bridge: 2 new captured bodies; 7 C / 8 ASM / {rows} byte rows; REA provenance, hook/engine-table binding, signed index, reader side effects and overwritten fields, attach/detach branches and original 3-byte server payload verified statically. Transition consumers/runtime remain open.')
