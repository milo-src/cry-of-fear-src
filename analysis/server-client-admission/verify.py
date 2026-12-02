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
assert len(e['primary'])==8 and len(e['source_c'])==13 and len(e['ranges'])==14
expected=[(15,'pfnClientConnect','0x1001cc70'),(17,'pfnClientKill','0x1001cef0'),(20,'pfnClientUserInfoChanged','0x1001d870'),(48,'pfnInconsistentFile','0x1001e570')]
assert [(q['slot'],q['name'],q['target'])for q in e['dll_slots']]==expected
for q in e['dll_slots']:assert struct.unpack('<I',raw(int(q['address'],16),4))[0]==int(q['target'],16)
assert [q['name']for q in e['api_slots']]==['pfnGetInfoKeyBuffer','pfnInfoKeyValue','pfnSetClientKeyValue','pfnIndexOfEdict','pfnPEntityOfEntOffset','pfnCVarGetFloat','pfnMessageBegin','pfnMessageEnd','pfnWriteByte','pfnWriteString','pfnGetPlayerUserId','pfnGetPlayerAuthId','pfnRegUserMsg']
assert e['imports']==[dict(iat='0x101a11a4',library='steam_api.dll',symbol='SteamUserStats')]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'].encode('cp1251'))+1)==q['value'].encode('cp1251')+b'\0'
assert raw(0x101d6298,31).rstrip(b'\0').decode('cp1251')=='Сервер полон (макс. 4 игрока)'
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
assert list(struct.unpack('<4I',raw(0x100c7d2c,16)))==e['model_switch']==[0x100c7b6f,0x100c7bb0,0x100c7bf1,0x100c7c39]
for q in e['vtables']:
 for s in q['slots']:assert struct.unpack('<I',raw(int(q['address'],16)+int(s['offset'],16),4))[0]==int(s['target'],16)
assert [[s['target']for s in q['slots']]for q in e['vtables']]==[['0x100fc170','0x100c79d0'],['0x100c7640','0x100c79e0'],['0x100e59f0']]
native=json.loads((R/'analysis/server-fullpack/evidence.json').read_text(encoding='utf8'))
fields={f['name']:int(f['offset'],16)for t in native['save_tables']if t['name']=='ENTVARS'for f in t['fields']}
assert {n:fields[n]for n in ['netname','health','flags','fuser4']}==dict(netname=0x1d4,health=0x164,flags=0x1a8,fuser4=0x264)

def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,t):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
anchors={
0x1001cc73:'push DWORD PTR [ebp+0x14]',0x1001cc76:'mov ecx,DWORD PTR ds:0x10222ee4',0x1001cc7c:'push DWORD PTR [ebp+0x10]',0x1001cc7f:'push DWORD PTR [ebp+0xc]',0x1001cc84:'push DWORD PTR [ebp+0x8]',0x1001cc87:'call DWORD PTR [eax+0x34]',0x1001cc8b:'ret',0x100fc170:'mov eax,0x1',0x100fc175:'ret 0x10',0x100c79d0:'ret 0x8',
0x100c7649:'mov edi,eax',0x100c764b:'call DWORD PTR ds:0x101a11a4',0x100c7653:'je 0x100c7661',0x100c7655:'call DWORD PTR ds:0x101a11a4',0x100c765b:'mov ecx,eax',0x100c765f:'call DWORD PTR [edx]',0x100c7661:'cmp edi,0x4',0x100c7665:'jl 0x100c76a1',0x100c7667:'movups xmm0,XMMWORD PTR ds:0x101d6298',0x100c766e:'mov ecx,DWORD PTR [ebp+0x14]',0x100c7671:'movups XMMWORD PTR [ecx],xmm0',0x100c767c:'movq QWORD PTR [ecx+0x10],xmm0',0x100c7686:'mov DWORD PTR [ecx+0x18],eax',0x100c768f:'mov WORD PTR [ecx+0x1c],ax',0x100c7698:'mov BYTE PTR [ecx+0x1e],al',0x100c769b:'xor eax,eax',0x100c769e:'ret 0x10',0x100c76a6:'je 0x100c76b2',0x100c76a8:'and DWORD PTR [eax+0x228],0xffffff7f',0x100c76b2:'push eax',0x100c76b3:'mov ecx,0x10223788',0x100c76bd:'mov eax,0x1',0x100c76c3:'ret 0x10',
0x1001cef7:'sub esi,0xffffff80',0x1001cefa:'mov eax,DWORD PTR [esi+0x20c]',0x1001cf05:'call DWORD PTR ds:0x1022305c',0x1001cf12:'xor ecx,ecx',0x1001cf16:'mov ecx,DWORD PTR [eax+0x7c]',0x1001cf1e:'movss xmm0,DWORD PTR [ecx+0x22e8]',0x1001cf26:'movss xmm1,DWORD PTR [eax]',0x1001cf2a:'comiss xmm0,xmm1',0x1001cf2d:'ja 0x1001cf51',0x1001cf2f:'addss xmm1,DWORD PTR ds:0x101a1390',0x1001cf37:'push 0x1',0x1001cf39:'push esi',0x1001cf3a:'movss DWORD PTR [ecx+0x22e8],xmm1',0x1001cf42:'mov DWORD PTR [esi+0x164],0x0',0x1001cf4e:'call DWORD PTR [eax+0x6c]',
0x1001d88b:'cmp DWORD PTR [edi+0x7c],0x0',0x1001d88f:'je 0x1001da71',0x1001d895:'mov ecx,DWORD PTR [edi+0x254]',0x1001d89d:'je 0x1001da4e',0x1001d8ae:'cmp BYTE PTR [ecx+eax*1],0x0',0x1001d8b2:'je 0x1001da4e',0x1001d8df:'test eax,eax',0x1001d8e1:'jne 0x1001da4e',0x1001d8f3:'push 0xff',0x1001d8f9:'lea eax,[ebp-0x104]',0x1001d908:'mov BYTE PTR [ebp-0x5],0x0',0x1001d916:'je 0x1001d925',0x1001d918:'cmp cl,0x25',0x1001d91d:'mov BYTE PTR [eax],0x20',0x1001d923:'jne 0x1001d912',
0x1001d932:'push edi',0x1001d933:'call DWORD PTR ds:0x10223064',0x1001d939:'add esp,0x4',0x1001d93c:'push eax',0x1001d93d:'call DWORD PTR ds:0x102230fc',0x1001d962:'lea eax,[ebp-0x204]',0x1001d968:'push 0x101a8dcc',0x1001d977:'push DWORD PTR ds:0x10226518',0x1001d97d:'push 0x2',0x1001d97f:'call DWORD PTR ds:0x10223000',0x1001d986:'call DWORD PTR ds:0x10223064',0x1001d98d:'call DWORD PTR ds:0x10223008',0x1001d99d:'call DWORD PTR ds:0x10223020',0x1001d9a6:'call DWORD PTR ds:0x10223004',0x1001d9ac:'cmp DWORD PTR ds:0x10222ee8,0x0',0x1001d9b9:'je 0x1001da04',0x1001d9fd:'push 0x101a8de8',0x1001da41:'push 0x101a8e10',0x1001da54:'push ebx',0x1001da55:'mov esi,DWORD PTR [eax]',0x1001da57:'lea eax,[edi+0x80]',0x1001da63:'mov ecx,DWORD PTR ds:0x10222ee4',0x1001da69:'add esp,0x4',0x1001da6c:'push eax',0x1001da6d:'call DWORD PTR [esi+0x6c]',
0x100c7a02:'call DWORD PTR ds:0x102230f4',0x100c7a0b:'mov DWORD PTR [ebp-0x40c],eax',0x100c7a17:'call DWORD PTR ds:0x10223064',0x100c7a1d:'mov esi,DWORD PTR ds:0x10223190',0x100c7a2c:'mov DWORD PTR [ebp-0x408],eax',0x100c7a84:'je 0x100c7b24',0x100c7b24:'mov esi,0x1',0x100c7b2f:'jl 0x100c7d19',0x100c7b49:'test eax,eax',0x100c7b4b:'je 0x100c7ca9',0x100c7b51:'cmp eax,ebx',0x100c7b53:'jne 0x100c7ca9',0x100c7b5c:'cmp eax,0x3',0x100c7b5f:'ja 0x100c7c73',0x100c7b68:'jmp DWORD PTR [eax*4+0x100c7d2c]',0x100c7c73:'mov ecx,0x101d6610',0x100c7ca9:'mov eax,ds:0x10223188',0x100c7caf:'cmp esi,DWORD PTR [eax+0x90]',0x100c7cb5:'jle 0x100c7b40',0x100c7cce:'push 0x101d6610',0x100c7cdb:'push DWORD PTR [eax+0x20c]',0x100c7ce1:'call DWORD PTR ds:0x102230f0',0x100c7ce7:'add esp,0x4',0x100c7cea:'push eax',0x100c7ceb:'push DWORD PTR [ebp-0x408]',0x100c7cf1:'call DWORD PTR ds:0x102230fc',0x100c7d02:'push DWORD PTR ds:0x102266bc',0x100c7d08:'push 0x1',0x100c7d0a:'call DWORD PTR ds:0x10223000',0x100c7d13:'call DWORD PTR ds:0x10223004',0x100c7d29:'ret 0x8',
0x1001e574:'push 0x101a96e0',0x1001e579:'call DWORD PTR ds:0x1022302c',0x1001e57f:'fstp DWORD PTR [ebp-0x4]',0x1001e58a:'ucomiss xmm0,DWORD PTR ds:0x101a1390',0x1001e592:'test ah,0x44',0x1001e595:'jnp 0x1001e59d',0x1001e597:'xor eax,eax',0x1001e59d:'push DWORD PTR [ebp+0xc]',0x1001e5a0:'push 0x101a96f0',0x1001e5a5:'push DWORD PTR [ebp+0x10]',0x1001e5b0:'mov eax,0x1',
0x100e69c1:'push 0x0',0x100e69c3:'push 0x101db080',0x100e69cd:'call DWORD PTR ds:0x10223074',0x100e69da:'mov ds:0x102266bc,eax',
}
for a,t in anchors.items():at(a,t)
for a,t in [(0x100c7644,0x1010a470),(0x100c76b8,0x10001310),(0x1001d8d7,0x1000aba0),(0x1001d900,0x1016f700),(0x1001d96e,0x1001f160),(0x1001da46,0x10119200),(0x1001da5e,0x100125e0),(0x100c7b41,0x10119680),(0x1001e5a8,0x1001f160)]:rel(a,t)

# Resolve every model default/override and both log argument sequences.
for a,off,value in [(0x100c7a32,0x104,0x696c6f70),(0x100c7a3c,0x100,0x316563),(0x100c7a46,0x204,0x696c6f70),(0x100c7a50,0x200,0x326563),(0x100c7a5a,0x304,0x696c6f70),(0x100c7a64,0x300,0x336563),(0x100c7a6e,0x404,0x696c6f70),(0x100c7a78,0x400,0x346563)]:at(a,f'mov DWORD PTR [ebp-{off:#x}],{value:#x}')
for a,off in [(0x100c7a8a,0xe0),(0x100c7ab0,0xe4),(0x100c7ad6,0xe8),(0x100c7afe,0xec)]:at(a,f'mov eax,DWORD PTR [esi+{off:#x}]')
for begin,branch in [(0x100c7aa2,0x100c7aae),(0x100c7ac8,0x100c7ad4),(0x100c7af0,0x100c7afc),(0x100c7b16,0x100c7b22)]:at(branch,f'jne {begin:#x}')
for a in [0x100c7b9e,0x100c7bdf,0x100c7c27,0x100c7c68]:at(a,'je 0x100c7ca9')
for lo,hi,expected in [(0x1001d9bb,0x1001da04,[0x102230f4,0x102230f4,0x10223184,0x1022310c]),(0x1001da04,0x1001da46,[0x102230f4,0x1022310c,0x10223184,0x1022310c])]:
 assert [t for a,t in sorted(ins.items())if lo<=a<hi and t.startswith('call ')]==[f'call DWORD PTR ds:{x:#x}'for x in expected]
# Native MPModel path has begin/end and no payload writes.
assert [t for a,t in sorted(ins.items())if 0x100c7cf7<=a<0x100c7d19 and t.startswith('call ')]==['call DWORD PTR ds:0x10223000','call DWORD PTR ds:0x10223004']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary'])
print(f'PASS admission/userinfo: 13 C / 14 ASM / {rows} byte rows / 8 new cards; static only')

