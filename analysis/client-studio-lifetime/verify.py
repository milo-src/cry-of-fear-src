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
primary='10053790 1008b330 1008ba40 1008ba50 100537b0 10139310'.split()
assert e['primary']==primary and e['module']=='client' and e['target_executed'] is False
assert len(e['source_c'])==13 and len(e['ranges'])==19
meta=json.loads((R/'decompiled/client/captures/studio-lifetime-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={x['evidence_id']:x for x in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==6
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['subject']['digest']['sha256']==e['sha256'] and q['parameters']['procedure']==f['procedure']
 p=R/'decompiled/client/captures/studio-lifetime-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
 assert isinstance(q['normalized_result'],str) and 'FUN_'+f['procedure'].split('0x')[1] in q['normalized_result']
 ends=dict(zip(primary,[0x100537ac,0x1008b3c9,0x1008ba47,0x1008ba76,0x100537d6,0x1013931a]))
 info=next(x['normalized_result']for x in records.values()if x['operation']=='procedure_info' and x['parameters']['procedure']==f['procedure'])
 start=int(f['procedure'].split('0x')[1],16);end=ends[f['procedure'].split('0x')[1]]
 assert info['entrypoint']==hex(start) and info['body']['ranges']==[dict(start=hex(start),end=hex(end-1))]
 assert info['body']['non_contiguous'] is False and info['body']['total_bytes']==end-start
# Exact bounded failures are preserved, not reclassified as a successful batch.
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
req=json.loads((P/'rea-request.json').read_text());assert req['target_executed'] is False and len(req['queries'])==17
for name in ['rea-initializer-pseudocode-error.json','rea-initializer-info-error.json']:
 q=json.loads((P/name).read_text(encoding='utf8'))
 err=json.loads(next(c['text']for c in q['content']if c['type']=='text'))['error']
 assert err['code']=='invalid_request' and err['retryable'] is False and 'No procedure exists' in err['message'] and '0x10001060' in err['message']
assert len(records)==15
assert sum(q['operation']=='procedure_pseudo_code'for q in records.values())==6
assert sum(q['operation']=='procedure_info'for q in records.values())==6
assert sum(q['operation']=='inspect_native_instruction'for q in records.values())==3
# Constructor writes, register ABI and no hidden constructor memset/call.
expected={0:0x101515ec,0x18:1,0x1c:1,**{o:0 for o in [0x30,0x24,0x28,0x2c,0x58,0x4098,0x409c,0x40a0,0x40a4,0x40a8,0x40ac,0x44,0x48,0x4c,0x38,0x34]}}
actual={};other=[]
for addr,text in ins.items():
 if 0x1008b330<=addr<0x1008b3c9:
  m=re.fullmatch(r'mov DWORD PTR \[ecx(?:\+(0x[0-9a-f]+))?\],(0x[0-9a-f]+)',text)
  if m:actual[int(m[1],16)if m[1]else 0]=int(m[2],16)
  else:other.append(text)
assert actual==expected and len(actual)==19 and other==['mov eax,ecx','ret']
points={
0x10001060:'mov ecx,0x101ba540',0x1000106a:'push 0x10139310',0x10001074:'pop ecx',0x10001075:'ret',
0x10053795:'mov esi,ecx',0x1005379f:'mov DWORD PTR [esi],0x1014b134',0x100537a5:'mov eax,esi',0x100537ab:'ret',
0x1008ba40:'mov DWORD PTR [ecx],0x101515ec',0x1008ba46:'ret',
0x10139310:'mov ecx,0x101ba540',
0x100b42a7:'push DWORD PTR [ebp+0x8]',0x100b42af:'pop ecx',0x100b42b1:'ret',
0x100b4a43:'push DWORD PTR [ebp+0x8]',0x100b4a4b:'neg eax',0x100b4a4e:'sbb eax,eax',0x100b4a50:'neg eax',0x100b4a52:'dec eax',0x100b4a54:'ret',
0x100b54a6:'push 0x1013ac48',0x100b54ab:'push 0x1013abf0',
0x1010b698:'mov esi,DWORD PTR [ebp+0x8]',0x1010b6b1:'mov eax,DWORD PTR [esi]',0x1010b6b6:'test eax,eax',0x1010b6b8:'je 0x1010b6c5',0x1010b6bc:'call DWORD PTR ds:0x1013abe8',0x1010b6c2:'call DWORD PTR [ebp-0x4]',0x1010b6c5:'add esi,0x4',0x1010b6cb:'jne 0x1010b6b1',
0x1005373b:'mov ecx,0x101ba540',0x10053781:'mov ecx,0x101ba540',0x10053800:'mov ecx,0x101ba540',0x10053810:'mov ecx,0x101ba540',
0x10053823:'cmp DWORD PTR [ebp+0x8],0x1',0x10053827:'je 0x1005382d',0x10053830:'mov ecx,0x2b',0x1005383a:'mov DWORD PTR [eax],0x1018f830',0x10053840:'mov edi,0x105457b0',0x10053845:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1008cdad:'call DWORD PTR [eax+0x14]',0x1008ce42:'call DWORD PTR [eax+0x18]',0x1008ce49:'call DWORD PTR [eax+0x20]',0x1008ce88:'call DWORD PTR [eax+0x48]',0x1008cec1:'call DWORD PTR [eax+0x48]',
}
for a,t in points.items():at(a,t)
for a,d in [(0x10001065,0x10053790),(0x1000106f,0x100b4a40),(0x1005379a,0x1008b330),(0x100b42aa,0x100b5745),(0x100b4a46,0x100b49f0),(0x100b54b0,0x1010b68d),(0x10053743,0x1008dad0),(0x10053786,0x1008cee0),(0x10053847,0x10053810)]:rel(a,d)
for a,d in [(0x10139315,0x1008ba40),(0x100b5745,0x100f7be4),(0x10053805,0x1008c7e0),(0x10053815,0x1008bb70)]:rel(a,d,0xe9)
for start in [0x100537b0,0x1008ba50]:
 at(start+4,'mov esi,ecx');rel(start+6,0x1008ba40)
 at(start+11,'test BYTE PTR [ebp+0x8],0x1');at(start+15,'je '+hex(start+31))
 at(start+17,'push 0x40b8');at(start+22,'push esi');rel(start+23,0x100b42a4)
 at(start+28,'add esp,0x8');at(start+31,'mov eax,esi');at(start+35,'ret 0x4')
# Base destructor is exactly the vptr store and return; no deletion path hidden.
assert raw(0x1008ba40,7)==bytes.fromhex('c701ec151510c3')
# RTTI and every vtable cell, rather than only selected render slots.
shared=[0x1008bb70,0x1008cee0,0x1008dad0,0x1008e6e0,0x1008f210,0x1008f860,0x1008bd20,0x1008f150,0x1008e780,0x1008e530,0x1008e160,0x1008e5a0,0x1008ffb0,0x1008bdd0,0x1008c200,0x1008c040,0x1008c3f0,0x1008f0b0,0x1008edd0,0x1008efe0,0x1008edf0,0x1008ea00,0x1008e270,0x1008eae0]
assert len(e['vtables'])==2
for t,va,first,col,typ,chd,name,count in zip(e['vtables'],[0x1014b134,0x101515ec],[0x100537b0,0x1008ba50],[0x1016fd24,0x1016fe80],[0x10192480,0x101924a8],[0x1016fd38,0x1016fd8c],['.?AVCGameStudioModelRenderer@@','.?AVCStudioModelRenderer@@'],[2,1]):
 assert t['address']==hex(va) and t['class_name']==name
 assert list(struct.unpack('<25I',raw(va,100)))==[first]+shared
 assert t['slots']==[dict(offset=hex(i*4),target=hex(v))for i,v in enumerate([first]+shared)]
 assert struct.unpack('<I',raw(va-4,4))[0]==col
 assert struct.unpack('<5I',raw(col,20))==(0,0,0,typ,chd)
 assert raw(typ+8,len(name)+1)==name.encode()+b'\0'
 sig,attr,nb,arr=struct.unpack('<4I',raw(chd,16));assert(sig,attr,nb)==(0,0,count)
 bases=list(struct.unpack('<'+'I'*nb,raw(arr,nb*4)))
 assert bases==([0x1016fd54,0x1016fd70]if count==2 else[0x1016fd70])
 for addr in bases:
  tp,num,mdisp,pdisp,vdisp,attrs,tree=struct.unpack('<IIiiiII',raw(addr,28))
  assert (mdisp,pdisp,vdisp,attrs)==(0,-1,0,0x40)
  assert(tp,num,tree)==((0x10192480,1,0x1016fd38)if addr==0x1016fd54 else(0x101924a8,0,0x1016fd8c))
 q=next(x['normalized_result']for x in records.values()if x['operation']=='inspect_native_instruction'and x['parameters']['address']=='ram:'+hex(va))
 assert q['status']=='data' and q['containing_data']['length']==100 and q['containing_data']['type_id']=='/pointer[25]'
 expectedrefs=[0x1005379f]if va==0x1014b134 else[0x1008b330,0x1008ba40]
 assert sorted(int(x['source_address'],16)for x in q['incoming_references'])==expectedrefs
initializers=list(struct.unpack('<22I',raw(0x1013abf0,88)));assert initializers[10]==0x10001060
assert e['crt_initializers']['entries']==list(map(hex,initializers))
q=next(x['normalized_result']for x in records.values()if x['operation']=='inspect_native_instruction'and x['parameters']['address']=='ram:0x10001060')
assert q['status']=='decoded'and q['procedure']is None and q['bytes']=='b940a51b10'
assert [(x['source_address'],x['target_address'],x['type'])for x in q['incoming_references']]==[('0x1013ac18','0x10001060','DATA')]
# PE virtual tail: no forged raw zero bytes from an absent file-backed region.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
secs=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
s=next(s for s in secs if s[0].rstrip(b'\0')==b'.data');base=struct.unpack_from('<I',b,nt+52)[0]
assert base+s[2]+s[3]<=0x101ba540 and 0x101ba540+0x40b8==0x101be5f8<=base+s[2]+s[1]
assert e['global_instance']['section']==dict(name='.data',rva=hex(s[2]),virtual_size=s[1],raw_offset=s[4],raw_size=s[3])
assert struct.unpack('<3I',raw(0x1018f830,12))==(1,0x10053750,0x10053730)
# Later engine-binding assignments are independent of constructor defaults.
for a,t in {
0x1008bb83:'mov DWORD PTR [esi+0x24],eax',0x1008bb91:'mov DWORD PTR [esi+0x28],eax',0x1008bb9a:'mov DWORD PTR [esi+0x2c],eax',0x1008bba3:'mov DWORD PTR [esi+0x58],eax',0x1008bbad:'lea eax,[esi+0x4098]',0x1008bba6:'lea eax,[esi+0x409c]',0x1008bbc3:'mov DWORD PTR [esi+0x40a8],eax',0x1008bbcf:'mov DWORD PTR [esi+0x40ac],eax',0x1008bbdb:'mov DWORD PTR [esi+0x40a4],eax',0x1008bbe7:'mov DWORD PTR [esi+0x40a0],eax',0x1008bbed:'mov DWORD PTR ds:0x10545864,0xffffffff',0x1008bbf7:'mov DWORD PTR ds:0x10545868,0xffffffff'
}.items():at(a,t)
header=(R/'external/hlsdk-portable/common/r_studioint.h').read_text()
body=header.split('typedef struct engine_studio_api_s')[1].split('} engine_studio_api_t;')[0]
names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',body)
for offset,name in [(0x2c,'GetCvar'),(0x34,'GetChromeSprite'),(0x38,'GetModelCounters'),(0x40,'StudioGetBoneTransform'),(0x44,'StudioGetLightTransform'),(0x48,'StudioGetAliasTransform'),(0x4c,'StudioGetRotationMatrix')]:assert names[offset//4]==name
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'));assert len(notes['functions'])==6
assert {q['address']for q in notes['functions']}=={'0x'+a for a in primary}
print(f'PASS studio lifetime: 6 new captured C + assembly-only initializer; 13 C/19 ASM/{rows} byte rows; ctor field map, two destructor branches, 50 vtable cells, RTTI, CRT range, exact overlay dispatch, SDK binding offsets; 2 absent-procedure errors preserved; static only')
