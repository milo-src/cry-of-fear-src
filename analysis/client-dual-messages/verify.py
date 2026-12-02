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
assert e['primary']==['10090670','10090740','10090780'] and e['module']=='client' and e['target_executed'] is False
assert len(e['source_c'])==8 and len(e['ranges'])==12
meta=json.loads((R/'decompiled/client/captures/dual-messages-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={x['evidence_id']:x for x in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==3
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['subject']['digest']['sha256']==e['sha256'] and q['parameters']['procedure']==f['procedure']
 p=R/'decompiled/client/captures/dual-messages-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert json.loads((P/'rea-request.json').read_text())['target_executed'] is False

points={
0x1001d5a3:'cmp DWORD PTR [ebp+0xc],0x7',
0x1001d5a7:'mov ecx,0x65',
0x1001d5ac:'mov eax,DWORD PTR [ebp+0x8]',
0x1001d5b1:'mov esi,eax',
0x1001d5b3:'mov edi,0x101b2608',
0x1001d5b8:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1001d5ba:'je 0x1001d5c2',
0x1001d5bd:'xor eax,eax',
0x1001d5c1:'ret',
0x1001d5c2:'mov esi,eax',
0x1001d5c4:'mov ecx,0x65',
0x1001d5c9:'mov edi,0x101b2608',
0x1001d5ce:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1001d5d0:'call 0x1004dfd0',
0x1001d5d6:'mov eax,0x1',
0x1001d5dd:'ret',
0x10053823:'cmp DWORD PTR [ebp+0x8],0x1',
0x10053827:'je 0x1005382d',
0x10053829:'xor eax,eax',
0x1005382c:'ret',
0x1005382d:'mov eax,DWORD PTR [ebp+0xc]',
0x10053830:'mov ecx,0x2b',
0x10053836:'mov esi,DWORD PTR [ebp+0x10]',
0x1005383a:'mov DWORD PTR [eax],0x1018f830',
0x10053840:'mov edi,0x105457b0',
0x10053845:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x10053847:'call 0x10053810',
0x1005384d:'mov eax,0x1',
0x10053854:'ret',
0x10080853:'mov eax,DWORD PTR [ebp+0xc]',
0x10080856:'mov ds:0x105440b8,eax',
0x1008085b:'mov eax,DWORD PTR [ebp+0x8]',
0x1008085e:'mov DWORD PTR ds:0x105440bc,0x0',
0x10080868:'mov DWORD PTR ds:0x105440c0,0x0',
0x10080872:'mov ds:0x105440b4,eax',
0x10080878:'ret',
0x100808b0:'mov ecx,DWORD PTR ds:0x105440bc',
0x100808b6:'lea edx,[ecx+0x1]',
0x100808b9:'cmp edx,DWORD PTR ds:0x105440b8',
0x100808bf:'jle 0x100808cf',
0x100808c1:'mov DWORD PTR ds:0x105440c0,0x1',
0x100808cb:'or eax,0xffffffff',
0x100808ce:'ret',
0x100808cf:'mov eax,ds:0x105440b4',
0x100808d4:'mov DWORD PTR ds:0x105440bc,edx',
0x100808da:'movzx eax,BYTE PTR [eax+ecx*1]',
0x100808de:'ret',
0x100808e0:'mov ecx,DWORD PTR ds:0x105440bc',
0x100808e6:'lea edx,[ecx+0x1]',
0x100808e9:'cmp edx,DWORD PTR ds:0x105440b8',
0x100808ef:'jle 0x100808ff',
0x100808f1:'mov DWORD PTR ds:0x105440c0,0x1',
0x100808fb:'or eax,0xffffffff',
0x100808fe:'ret',
0x100808ff:'mov eax,ds:0x105440b4',
0x10080904:'mov DWORD PTR ds:0x105440bc,edx',
0x1008090a:'movsx eax,BYTE PTR [eax+ecx*1]',
0x1008090e:'ret',
0x10080a10:'mov ecx,DWORD PTR ds:0x105440bc',
0x10080a17:'lea esi,[ecx+0x2]',
0x10080a1a:'cmp esi,DWORD PTR ds:0x105440b8',
0x10080a20:'jle 0x10080a31',
0x10080a22:'mov DWORD PTR ds:0x105440c0,0x1',
0x10080a2c:'or eax,0xffffffff',
0x10080a30:'ret',
0x10080a31:'mov edx,DWORD PTR ds:0x105440b4',
0x10080a37:'mov eax,0x100',
0x10080a3c:'add edx,ecx',
0x10080a3e:'cwde',
0x10080a3f:'mov DWORD PTR ds:0x105440bc,esi',
0x10080a46:'movzx ecx,BYTE PTR [edx+0x1]',
0x10080a4a:'movsx ecx,cx',
0x10080a4d:'imul ecx,eax',
0x10080a50:'movzx eax,BYTE PTR [edx]',
0x10080a53:'add cx,ax',
0x10080a56:'movsx eax,cx',
0x10080a59:'ret',
0x10080a62:'mov edi,DWORD PTR ds:0x105440b8',
0x10080a68:'xor esi,esi',
0x10080a6a:'mov BYTE PTR ds:0x105440c8,0x0',
0x10080a71:'mov eax,ds:0x105440bc',
0x10080a76:'inc eax',
0x10080a77:'cmp eax,edi',
0x10080a79:'jg 0x10080a98',
0x10080a7b:'call 0x100808e0',
0x10080a80:'cmp eax,0xffffffff',
0x10080a83:'je 0x10080a98',
0x10080a85:'test eax,eax',
0x10080a87:'je 0x10080a98',
0x10080a89:'mov BYTE PTR [esi+0x105440c8],al',
0x10080a8f:'inc esi',
0x10080a90:'cmp esi,0x7ff',
0x10080a96:'jb 0x10080a71',
0x10080a98:'cmp esi,0x800',
0x10080a9e:'jae 0x10080aaf',
0x10080aa1:'mov BYTE PTR [esi+0x105440c8],0x0',
0x10080aa8:'mov eax,0x105440c8',
0x10080aae:'ret',
0x10080aaf:'call 0x100b4bae',
0x1008bc10:'push 0x10090860',
0x1008bc15:'push 0x1015175c',
0x1008bc1a:'call DWORD PTR ds:0x101b2650',
0x1008bc20:'push 0x10090780',
0x1008bc25:'push 0x10151768',
0x1008bc2a:'call DWORD PTR ds:0x101b2650',
0x1008bc30:'push 0x10090670',
0x1008bc35:'push 0x10151774',
0x1008bc3a:'call DWORD PTR ds:0x101b2650',
0x1008bc40:'push 0x10090740',
0x1008bc45:'push 0x10151780',
0x1008bc4a:'call DWORD PTR ds:0x101b2650',
0x1008bc53:'ret',
0x10090673:'push ecx',
0x10090676:'push DWORD PTR [ebp+0xc]',
0x10090679:'push DWORD PTR [ebp+0x10]',
0x1009067c:'call 0x10080850',
0x10090684:'call 0x100808b0',
0x10090689:'mov esi,eax',
0x1009068b:'mov edx,0x101495c0',
0x10090690:'mov ecx,0x10545870',
0x10090695:'mov bl,BYTE PTR [ecx]',
0x10090697:'cmp bl,BYTE PTR [edx]',
0x10090699:'jne 0x100906b5',
0x1009069b:'test bl,bl',
0x1009069d:'je 0x100906b1',
0x1009069f:'mov al,BYTE PTR [ecx+0x1]',
0x100906a2:'cmp al,BYTE PTR [edx+0x1]',
0x100906a5:'jne 0x100906b5',
0x100906a7:'add ecx,0x2',
0x100906aa:'add edx,0x2',
0x100906ad:'test al,al',
0x100906af:'jne 0x10090695',
0x100906b1:'xor ecx,ecx',
0x100906b3:'jmp 0x100906ba',
0x100906b5:'sbb ecx,ecx',
0x100906b7:'or ecx,0x1',
0x100906ba:'mov eax,ecx',
0x100906bc:'neg eax',
0x100906be:'sbb eax,eax',
0x100906c0:'and eax,0x3',
0x100906c3:'mov ds:0x105458b0,eax',
0x100906c8:'xor eax,eax',
0x100906ca:'test ecx,ecx',
0x100906cc:'sete al',
0x100906cf:'mov ds:0x1054586c,eax',
0x100906d4:'call DWORD PTR ds:0x101b26e0',
0x100906da:'push 0x1',
0x100906dc:'push 0x10545870',
0x100906e1:'fstp DWORD PTR ds:0x10550654',
0x100906e7:'mov DWORD PTR ds:0x10550624,esi',
0x100906ed:'call DWORD PTR ds:0x105457bc',
0x100906f3:'push eax',
0x100906f4:'call DWORD PTR ds:0x105457c0',
0x100906fa:'imul ecx,esi,0xb0',
0x10090703:'mov esi,DWORD PTR [eax+0xa8]',
0x10090709:'add esi,ecx',
0x1009070b:'add esi,eax',
0x1009070d:'call DWORD PTR ds:0x101b26e0',
0x10090713:'movd xmm0,DWORD PTR [esi+0x38]',
0x10090718:'mov eax,0x1',
0x1009071d:'cvtdq2ps xmm0,xmm0',
0x10090720:'divss xmm0,DWORD PTR [esi+0x20]',
0x10090727:'movss DWORD PTR [ebp-0x4],xmm0',
0x1009072c:'fadd DWORD PTR [ebp-0x4]',
0x1009072f:'fstp DWORD PTR ds:0x105458b8',
0x10090738:'ret',
0x10090743:'push DWORD PTR [ebp+0xc]',
0x10090746:'push DWORD PTR [ebp+0x10]',
0x10090749:'call 0x10080850',
0x10090751:'call 0x100808b0',
0x10090756:'cmp DWORD PTR ds:0x105458b0,0x3',
0x1009075d:'jne 0x1009076e',
0x1009075f:'mov DWORD PTR ds:0x105458c0,0x1',
0x10090769:'mov ds:0x105458c4,eax',
0x1009076e:'mov eax,0x1',
0x10090774:'ret',
0x10090783:'push DWORD PTR [ebp+0xc]',
0x10090786:'push DWORD PTR [ebp+0x10]',
0x10090789:'call 0x10080850',
0x10090791:'call 0x10080a60',
0x10090796:'mov edx,0x10545870',
0x1009079b:'sub edx,eax',
0x100907a0:'mov cl,BYTE PTR [eax]',
0x100907a2:'lea eax,[eax+0x1]',
0x100907a5:'mov BYTE PTR [edx+eax*1-0x1],cl',
0x100907a9:'test cl,cl',
0x100907ab:'jne 0x100907a0',
0x100907ad:'call 0x100808b0',
0x100907b2:'mov ds:0x105458b4,eax',
0x100907b7:'call 0x100808b0',
0x100907bc:'mov ds:0x10545864,eax',
0x100907c1:'call 0x100808b0',
0x100907c6:'mov ds:0x10545868,eax',
0x100907cb:'call 0x10080a10',
0x100907d0:'mov ds:0x105457a8,eax',
0x100907d5:'call 0x100ae780',
0x100907da:'mov ecx,DWORD PTR ds:0x10559518',
0x100907e0:'test eax,eax',
0x100907e2:'cmovne ecx,eax',
0x100907e5:'mov eax,0x10545870',
0x100907ea:'mov DWORD PTR ds:0x10559518,ecx',
0x100907f0:'mov ecx,0x101495c0',
0x100907f5:'mov dl,BYTE PTR [eax]',
0x100907f7:'cmp dl,BYTE PTR [ecx]',
0x100907f9:'jne 0x10090815',
0x100907fb:'test dl,dl',
0x100907fd:'je 0x10090811',
0x100907ff:'mov dl,BYTE PTR [eax+0x1]',
0x10090802:'cmp dl,BYTE PTR [ecx+0x1]',
0x10090805:'jne 0x10090815',
0x10090807:'add eax,0x2',
0x1009080a:'add ecx,0x2',
0x1009080d:'test dl,dl',
0x1009080f:'jne 0x100907f5',
0x10090811:'xor ecx,ecx',
0x10090813:'jmp 0x1009081a',
0x10090815:'sbb ecx,ecx',
0x10090817:'or ecx,0x1',
0x1009081a:'mov eax,ecx',
0x1009081c:'neg eax',
0x1009081e:'push 0x1',
0x10090820:'sbb eax,eax',
0x10090822:'and eax,0x3',
0x10090825:'mov ds:0x105458b0,eax',
0x1009082a:'xor eax,eax',
0x1009082c:'test ecx,ecx',
0x1009082e:'push 0x10545870',
0x10090833:'sete al',
0x10090836:'mov ds:0x1054586c,eax',
0x1009083b:'call DWORD PTR ds:0x105457bc',
0x10090841:'push eax',
0x10090842:'call DWORD PTR ds:0x105457c0',
0x1009084b:'mov eax,0x1',
0x10090851:'ret',
0x100ae780:'push DWORD PTR ds:0x105457a8',
0x100ae786:'call DWORD PTR ds:0x101b26dc',
0x100ae78f:'ret',
}
for a,t in points.items():at(a,t)

branches=0;calls=0
bounds=[(0x10090670,0x10090739),(0x10090740,0x10090775),(0x10090780,0x10090852)]
for lo,hi in bounds:
 assert raw(hi-1,1)==b'\xc3'
 for a,t in ins.items():
  if not lo<=a<hi:continue
  op=raw(a,1)[0];dst=None
  if op in (0xe8,0xe9):dst=a+5+struct.unpack('<i',raw(a+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dst=a+2+struct.unpack('<b',raw(a+1,1))[0]
  elif op==0x0f and 0x80<=raw(a+1,1)[0]<=0x8f:dst=a+6+struct.unpack('<i',raw(a+2,4))[0]
  if dst is not None:
   assert t.endswith(' '+hex(dst)),(hex(a),t,dst)
   if op==0xe8:assert dst in [0x10080850,0x100808b0,0x10080a60,0x10080a10,0x100ae780];calls+=1
   else:assert lo<=dst<hi and dst in ins;branches+=1
assert len(e['literals'])==5 and e['literals'][0]['value']=='models/null.mdl'
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
def names(path,start,end):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)]
 return [m[1]for l in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',l))]
n=names('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t')
assert n[18]=='pfnHookUserMsg' and n[53]=='GetEntityByIndex' and n[54]=='GetClientTime'
assert [0x101b2608+4*i for i in [18,53,54]]==[0x101b2650,0x101b26dc,0x101b26e0]
n=names('external/hlsdk-portable/common/r_studioint.h','typedef struct engine_studio_api_s','} engine_studio_api_t');assert n[3:5]==['Mod_ForName','Mod_Extradata']
# Full server sender proof and raw comparison in their own address space.
import subprocess,sys
server={};server_rows=0
for folder in ['server-player-death-entry','server-dual-frame','server-dual-pistol-shots']:
 doc=json.loads((R/'analysis'/folder/'evidence.json').read_text(encoding='utf8'))
 if folder=='server-player-death-entry':
  mismatch=e['historical_dependency_mismatch'];old=next(q for q in doc['support_documents']if q['path']==mismatch['path'])
  assert old['sha256']==mismatch['recorded_sha256'] and sha(R/mismatch['path'])==mismatch['sha256']=='468d6011eb3d0072426e4425ac752757ccf5f2a9b4118cd882b7760ca7a948e9'
  # This is an explicit known stale support-doc pin, not a byte/code exception.
  doc={**doc,'support_documents':[q for q in doc['support_documents']if q['path']!=mismatch['path']]}
 sr,si,nrows=module(doc,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641');server.update(si);server_rows+=nrows
 if folder=='server-player-death-entry':continue
 q=subprocess.run([sys.executable,'-X','utf8',str(R/'analysis'/folder/'verify.py')],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(folder,q.stdout,q.stderr)
assert sr(0x101a9af4,len(b'models/null.mdl\0'))==b'models/null.mdl\0'
server_points={
0x100f2e2a:'push DWORD PTR ds:0x1022660c',0x100f2e3c:'push 0x101a9af4',0x100f2e41:'call DWORD PTR ds:0x10223020',0x100f2e47:'push 0x0',0x100f2e49:'call DWORD PTR ds:0x10223008',0x100f2e4f:'push 0xffffffff',0x100f2e51:'call DWORD PTR ds:0x10223008',0x100f2e57:'push 0xffffffff',0x100f2e59:'call DWORD PTR ds:0x10223008',0x100f2e5f:'push 0xffffffff',0x100f2e61:'call DWORD PTR ds:0x10223010',0x100f2e6a:'call DWORD PTR ds:0x10223004',
0x100f2e8d:'call DWORD PTR ds:0x10223020',0x100f2e93:'push DWORD PTR ds:0x102119a0',0x100f2e99:'call DWORD PTR ds:0x10223008',0x100f2e9f:'push DWORD PTR [esi+0x1e70]',0x100f2ea5:'call DWORD PTR ds:0x10223008',0x100f2eab:'push DWORD PTR [esi+0x1e74]',0x100f2eb1:'call DWORD PTR ds:0x10223008',0x100f2eb7:'add esp,0x20',0x100f2eba:'call DWORD PTR ds:0x10223004',
0x10032abe:'push DWORD PTR ds:0x10226614',0x10032acc:'push 0x0',0x10032ace:'call DWORD PTR ds:0x10223008',0x10032ad7:'call DWORD PTR ds:0x10223004'}
for a,t in server_points.items():assert server[a]==t
# Parser consequences of those pinned ordinary/reset wire shapes; static model only.
def decode_tail(wire):
 cursor=wire.index(0)+1;fields=list(wire[cursor:cursor+3]);cursor+=3
 if cursor+2>len(wire):return fields,-1,cursor,1
 return fields,struct.unpack_from('<h',wire,cursor)[0],cursor+2,0
normal=b'models/example.mdl\0'+bytes([0,3,7]);reset=b'models/null.mdl\0'+bytes([0,255,255,255,255])
assert decode_tail(normal)==([0,3,7],-1,len(normal),1)
assert decode_tail(reset)==([0,255,255],-1,len(reset),0)
# Inspect direct stores: these callbacks cannot themselves clear the cached pointer on a null lookup.
assert ins[0x100907e2]=='cmovne ecx,eax' and ins[0x100907ea]=='mov DWORD PTR ds:0x10559518,ecx'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==3 and {n['address'][2:]for n in notes}==set(e['primary'])
assert all(n['module']=='client' and n['confidence']=='high' and all((R/f).is_file()for f in n['evidence_paths'])for n in notes)
print(f'PASS dual messages:3 new captured C,8 C/12 ASM/{rows} byte rows,{len(points)} client+{len(server_points)} server checkpoints,{branches} primary branches,{calls} direct calls,5 API slots,5 literals; REA provenance, signed-short mismatch and 2 server packet replays plus independent death-entry native verification (1 stale historical documentation pin recorded); static only')
