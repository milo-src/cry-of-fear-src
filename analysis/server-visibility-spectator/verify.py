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

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
assert e['primary']==['1001eaa0','1001ec80','1001eca0','1001ecc0','10100aa0','10100bd0']
assert e['module']=='server' and e['target_executed'] is False
assert len(e['source_c'])==6 and len(e['ranges'])==8
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for a,t in {
0x1001eaa3:'mov eax,DWORD PTR [ebp+0xc]',0x1001eaab:'mov edi,DWORD PTR [ebp+0x8]',0x1001eab0:'cmove edi,eax',0x1001eab3:'test BYTE PTR [eax+0x228],0x8',0x1001eabc:'je 0x1001eb9e',0x1001eac4:'mov eax,DWORD PTR [esi+0x7c]',0x1001eacb:'je 0x1001eb9b',0x1001ead2:'push DWORD PTR [eax+0x4]',0x1001eae1:'je 0x1001eb9a',
0x1001eae7:'lea ecx,[ebx+0x380]',0x1001eaf4:'jne 0x1001eb1c',0x1001eaf6:'lea ecx,[ebx+0x390]',0x1001eb03:'jne 0x1001eb1c',0x1001eb05:'lea ecx,[ebx+0x388]',0x1001eb12:'jne 0x1001eb1c',0x1001eb14:'cmp DWORD PTR [ebx+0x5ac],eax',0x1001eb1a:'je 0x1001eb9a',
0x1001eb1c:'lea ecx,[ebx+0x380]',0x1001eb2b:'je 0x1001eb41',0x1001eb2d:'lea ecx,[ebx+0x380]',0x1001eb38:'mov eax,DWORD PTR [eax+0x4]',0x1001eb3b:'mov esi,DWORD PTR [eax+0x20c]',
0x1001eb41:'lea ecx,[ebx+0x388]',0x1001eb4e:'je 0x1001eb64',0x1001eb50:'lea ecx,[ebx+0x388]',0x1001eb5b:'mov eax,DWORD PTR [eax+0x4]',0x1001eb5e:'mov esi,DWORD PTR [eax+0x20c]',
0x1001eb64:'lea ecx,[ebx+0x390]',0x1001eb71:'je 0x1001eb87',0x1001eb73:'lea ecx,[ebx+0x390]',0x1001eb7e:'mov eax,DWORD PTR [eax+0x4]',0x1001eb81:'mov esi,DWORD PTR [eax+0x20c]',
0x1001eb87:'mov eax,DWORD PTR [ebx+0x5ac]',0x1001eb8f:'je 0x1001eb9a',0x1001eb91:'mov eax,DWORD PTR [eax+0x4]',0x1001eb94:'mov esi,DWORD PTR [eax+0x20c]',0x1001eb9b:'mov eax,DWORD PTR [ebp+0xc]',0x1001eb9e:'test DWORD PTR [eax+0x228],0x100000',0x1001eba8:'je 0x1001ebc2',0x1001ebaf:'mov DWORD PTR [eax],0x0',0x1001ebb8:'mov DWORD PTR [eax],0x0',0x1001ebc1:'ret',
0x1001ebc2:'movss xmm1,DWORD PTR [esi+0x1f8]',0x1001ebca:'movss xmm2,DWORD PTR [esi+0x1fc]',0x1001ebd2:'movss xmm3,DWORD PTR [esi+0x200]',0x1001ebda:'addss xmm1,DWORD PTR [esi+0x88]',0x1001ebe2:'addss xmm2,DWORD PTR [esi+0x8c]',0x1001ebea:'addss xmm3,DWORD PTR [esi+0x90]',0x1001ec01:'test DWORD PTR [esi+0x228],0x4000',0x1001ec0b:'je 0x1001ec2f',0x1001ec0d:'subss xmm3,DWORD PTR ds:0x101a1ee8',0x1001ec15:'xorps xmm0,xmm0',0x1001ec18:'addss xmm1,xmm0',0x1001ec1c:'addss xmm2,xmm0',0x1001ec2f:'lea eax,[ebp-0xc]',0x1001ec32:'push eax',0x1001ec33:'call DWORD PTR ds:0x10223138',0x1001ec39:'mov ecx,DWORD PTR [ebp+0x10]',0x1001ec3c:'mov DWORD PTR [ecx],eax',0x1001ec3e:'lea eax,[ebp-0xc]',0x1001ec41:'push eax',0x1001ec42:'call DWORD PTR ds:0x1022313c',0x1001ec48:'mov ecx,DWORD PTR [ebp+0x14]',0x1001ec4f:'mov DWORD PTR [ecx],eax',0x1001ec55:'ret',
0x10100aa3:'mov DWORD PTR [eax+0x1a8],0x4000000',0x10100ab0:'mov DWORD PTR [eax+0x10c],0x0',0x10100abd:'mov DWORD PTR [eax+0x108],0x8',0x10100ac7:'mov DWORD PTR [ecx+0xc],0x0',0x10100ace:'ret',0x10100ad0:'ret 0x0',
0x10100bd3:'test DWORD PTR [eax+0x1a8],0x4000000',0x10100bdd:'jne 0x10100bec',0x10100bdf:'mov DWORD PTR [eax+0x1a8],0x4000000',0x10100bec:'mov DWORD PTR [eax+0x10c],0x0',0x10100bf9:'mov DWORD PTR [eax+0x108],0x8',0x10100c06:'cmp DWORD PTR [eax+0x188],0x0',0x10100c0d:'jne 0x10100ae0',0x10100c13:'ret',
0x10100ae1:'mov edi,ecx',0x10100ae6:'mov eax,DWORD PTR [eax+0x188]',0x10100aec:'sub eax,0x1',0x10100aef:'je 0x10100b10',0x10100af1:'push 0x101defd4',0x10100af6:'push 0x1',0x10100af8:'call DWORD PTR ds:0x1022303c',0x10100b04:'mov DWORD PTR [eax+0x188],0x0',
0x10100b11:'mov esi,DWORD PTR ds:0x10230d74',0x10100b19:'je 0x10100b20',0x10100b1b:'mov esi,DWORD PTR [esi+0x7c]',0x10100b20:'xor esi,esi',0x10100b22:'push 0x101db538',0x10100b27:'push esi',0x10100b30:'cmp eax,esi',0x10100b32:'je 0x10100b4a',0x10100b34:'test eax,eax',0x10100b36:'jne 0x10100b6a',0x10100b38:'push 0x101db538',0x10100b3d:'push eax',0x10100b46:'cmp eax,esi',0x10100b48:'jne 0x10100b34',0x10100b4a:'push 0x101defb4',0x10100b4f:'push 0x1',0x10100b51:'call DWORD PTR ds:0x1022303c',0x10100b5e:'mov DWORD PTR [eax+0x188],0x0',
0x10100b6a:'mov eax,DWORD PTR [eax+0x4]',0x10100b6d:'mov eax,DWORD PTR [eax+0x20c]',0x10100b73:'mov ds:0x10230d74,eax',0x10100b78:'add eax,0x88',0x10100b7d:'push eax',0x10100b7e:'push edi',0x10100b84:'mov ecx,DWORD PTR [edi+0x4]',0x10100b8a:'mov eax,ds:0x10230d74',0x10100b90:'movq xmm0,QWORD PTR [eax+0xd0]',0x10100b98:'movq QWORD PTR [ecx+0x50],xmm0',0x10100b9d:'mov eax,DWORD PTR [eax+0xd8]',0x10100ba3:'mov DWORD PTR [ecx+0x58],eax',0x10100ba9:'mov DWORD PTR [eax+0xa0],0x0',0x10100bb7:'mov DWORD PTR [eax+0x188],0x0'
}.items():at(a,t)
for a,d in {0x1001ead5:0x100125e0,0x1001eaed:0x10017780,0x1001eafc:0x10017780,0x1001eb0b:0x10017780,0x1001eb24:0x10017780,0x1001eb33:0x100177a0,0x1001eb47:0x10017780,0x1001eb56:0x100177a0,0x1001eb6a:0x10017780,0x1001eb79:0x100177a0,0x10100b28:0x10118460,0x10100b3e:0x10118460,0x10100b7f:0x10119fe0}.items():rel(a,d)
for a,d in [(0x1001ec80,0x10100aa0),(0x1001eca0,0x10100ad0),(0x1001ecc0,0x10100bd0)]:
 for off,t in {3:'mov eax,DWORD PTR [ebp+0x8]',6:'test eax,eax',8:'je '+hex(a+23),10:'mov ecx,DWORD PTR [eax+0x7c]',13:'test ecx,ecx',15:'je '+hex(a+23),17:'pop ebp',23:'pop ebp',24:'ret'}.items():at(a+off,t)
 rel(a+18,d,0xe9)
assert struct.unpack('<f',raw(0x101a1ee8,4))[0]==18
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
fields={(f['table'],int(f['offset'],16)):f['name']for f in e['field_descriptors']}
assert fields=={('ENTVARS',0x8):'origin',('ENTVARS',0x50):'angles',('ENTVARS',0xa0):'fixangle',('ENTVARS',0x108):'movetype',('ENTVARS',0x10c):'solid',('ENTVARS',0x178):'view_ofs',('ENTVARS',0x188):'impulse',('ENTVARS',0x1a8):'flags',('PLAYER',0x380):'m_pBoat',('PLAYER',0x388):'m_pAttachedCamera',('PLAYER',0x390):'m_pWheelchair',('PLAYER',0x5ac):'pDeathScene'}
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text()
def names(body):return [m[1]for line in body.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
dll=names(h.split('// Initialize/shutdown',1)[1].split('} DLL_FUNCTIONS;',1)[0])
for row in e['dll_slots']:
 i=row['slot'];assert dll[i]==row['name'] and int(row['address'],16)==0x102119f8+4*i
 assert struct.unpack('<I',raw(0x102119f8+4*i,4))[0]==int(row['target'],16)
assert[(r['slot'],r['target'])for r in e['dll_slots']]==[(30,'0x1001ec80'),(31,'0x1001eca0'),(32,'0x1001ecc0'),(37,'0x1001eaa0')]
eng=names(h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0])
assert[(eng[(a-0x10222f48)//4])for a in [0x10223138,0x1022313c,0x1022303c]]==['pfnSetFatPVS','pfnSetFatPAS','pfnAlertMessage']
const=(R/'external/hlsdk-portable/common/const.h').read_text()
for name,bit in [('FL_CLIENT',3),('FL_DUCKING',14),('FL_PROXY',20),('FL_SPECTATOR',26)]:assert re.search(r'#define\s+'+name+r'\s+\(1<<'+str(bit)+r'\)',const)
for name,num in [('SOLID_NOT',0),('MOVETYPE_NOCLIP',8)]:assert re.search(r'#define\s+'+name+r'\s+'+str(num)+r'\b',const)
for row in e['literals']:assert raw(int(row['address'],16),len(row['value'])+1)==row['value'].encode()+b'\0'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==6 and {x['address'][2:]for x in notes}==set(e['primary'])
assert all(x['module']=='server' and all((R/q).is_file()for q in x['evidence_paths'])for x in notes)
print(f'PASS visibility/spectator: 6 C / 8 ASM / {rows} byte rows; 12 native fields, 4 DLL slots, handle priority, proxy/duck, tail dispatch, flag replacement and spawn loop verified. Static only.')

