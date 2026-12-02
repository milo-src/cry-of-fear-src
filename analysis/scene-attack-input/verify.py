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

c,ci,cn=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
s,si,sn=module(e['server_support'],'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
assert e['primary']==['10078ae0'] and e['native_only_callbacks']==['10078d00','10078920','10078a10']
assert e['target_executed'] is False and e['server_support']['target_executed'] is False
assert len(e['ranges'])==5 and len(e['server_support']['ranges'])==6
def anchors(ins,expected):
 for a,t in expected.items():assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(raw,a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
anchors(ci,{
 0x10078af3:'cmp BYTE PTR ds:0x10543340,0x0',0x10078afa:'je 0x10078b18',0x10078afc:'push 0x1014f874',0x10078b17:'ret',
 0x10078b25:'mov ecx,DWORD PTR [eax+0x142c]',0x10078b2f:'cmp BYTE PTR [ecx+0x39c],0x0',0x10078b38:'push 0x1014f884',0x10078b53:'ret',
 0x10078b54:'mov ecx,DWORD PTR [eax+0x1488]',0x10078b5e:'cmp BYTE PTR [ecx+0xbc],0x0',0x10078b67:'cmp BYTE PTR [ecx+0xbd],0x0',0x10078b70:'mov BYTE PTR ds:0x101b27b8,0x0',0x10078b8c:'mov BYTE PTR [eax+0xbe],0x1',0x10078ba3:'mov BYTE PTR [eax+0xcc],0x0',0x10078bbd:'call DWORD PTR [eax+0x120]',
 0x10078bc3:'cmp DWORD PTR ds:0x10542bc0,0x0',0x10078bcc:'push 0x1014f890',0x10078bd1:'call DWORD PTR ds:0x101b2654',0x10078bda:'mov eax,ds:0x101b2f10',0x10078be1:'jle 0x10078bec',0x10078be3:'cmp eax,0x5',0x10078be6:'jle 0x10078cf1',
 0x10078bec:'cmp DWORD PTR ds:0x10542bb8,0x0',0x10078bfa:'cvttss2si ebx,DWORD PTR ds:0x105458dc',0x10078c14:'cvttss2si edi,DWORD PTR ds:0x105458e0',0x10078c21:'cvttss2si esi,DWORD PTR ds:0x105458e4',0x10078c29:'call DWORD PTR ds:0x101b2668',0x10078c2f:'movss xmm1,DWORD PTR ds:0x1014dea0',
 0x10078c3f:'mulss xmm0,xmm1',0x10078c43:'addss xmm0,DWORD PTR ds:0x105458e4',0x10078c4b:'cvttss2si eax,xmm0',0x10078c57:'mulss xmm0,xmm1',0x10078c5c:'addss xmm0,DWORD PTR ds:0x105458e0',0x10078c64:'cvttss2si eax,xmm0',0x10078c70:'mulss xmm0,xmm1',0x10078c75:'addss xmm0,DWORD PTR ds:0x105458dc',0x10078c7d:'cvttss2si eax,xmm0',
 0x10078c85:'push 0x1014f8a0',0x10078c94:'call DWORD PTR ds:0x101b2654',0x10078c9a:'push esi',0x10078c9b:'push edi',0x10078c9c:'push ebx',0x10078ca3:'push 0x1014f8bc',0x10078cb5:'call DWORD PTR ds:0x101b2654',0x10078cc1:'cmp DWORD PTR ds:0x105436d8,0x0',0x10078cca:'push 0x1014f824',0x10078cd8:'push 0x10543498',0x10078ce5:'mov ecx,0x1018da88',0x10078cea:'push 0x1',0x10078cfe:'ret',
 0x10078920:'push 0x105434a4',0x10078937:'mov eax,DWORD PTR [ecx+0x1488]',0x10078941:'cmp BYTE PTR [eax+0xbc],0x0',0x1007894a:'cmp BYTE PTR [eax+0xbd],0x0',0x10078953:'mov BYTE PTR ds:0x101b27b8,0x0',0x1007896f:'mov BYTE PTR [eax+0xbe],0x1',0x10078986:'mov BYTE PTR [eax+0xcc],0x0',0x100789a0:'call DWORD PTR [eax+0x120]',0x100789a6:'cmp BYTE PTR ds:0x10543340,0x0',0x100789af:'push 0x1014f800',0x100789bd:'ret',0x100789be:'cmp DWORD PTR ds:0x10542bc0,0x0',0x100789c7:'push 0x1014f814',0x100789d5:'mov eax,ds:0x101b2f10',0x100789e1:'jle 0x10078a09',0x100789ec:'push 0x1014f824',0x100789fa:'push 0x800',0x100789ff:'mov ecx,0x1018da88',0x10078a09:'ret',
 0x10078d00:'push 0x10543498',0x10078d0d:'mov DWORD PTR ds:0x10543348,0x0',0x10078d17:'cmp DWORD PTR ds:0x10542bc0,0x0',0x10078d1e:'je 0x10078d2c',0x10078d20:'push 0x1014f8d8',0x10078d2c:'ret',
 0x10078a10:'push 0x105434a4',0x10078a1d:'cmp DWORD PTR ds:0x10542bc0,0x0',0x10078a24:'je 0x10078a32',0x10078a26:'push 0x1014f834',0x10078a32:'ret'
})
for at,dst in {0x10078c8b:0x1000c900,0x10078ca9:0x1000c900,0x10078cdd:0x1007a780,0x10078cec:0x10076a20,0x10078925:0x1007a780,0x10078a04:0x10076a20,0x10078d05:0x1007a7f0,0x10078a15:0x1007a7f0}.items():rel(c,at,dst)
for at,fn,nm in [(0x10079bd3,0x10078ae0,0x10146814),(0x10079be3,0x10078d00,0x1014f9d0),(0x10079bf3,0x10078920,0x1014f9d8),(0x10079c03,0x10078a10,0x1014f9e4)]:
 anchors(ci,{at:'push '+hex(fn),at+5:'push '+hex(nm),at+10:'call DWORD PTR ds:0x101b264c'})
anchors(si,{0x10018d75:'mov esi,DWORD PTR [ebp+0x8]',0x10018d79:'push 0x0',0x10018d81:'call DWORD PTR ds:0x10223094',0x10018d87:'mov edi,eax',0x100190af:'lea ebx,[esi+0x80]',0x100190b5:'push ebx',
 0x1001a10a:'or DWORD PTR [eax+0x184],0x1',0x1001a156:'and DWORD PTR [eax+0x184],0xfffffffe',0x1001a1a2:'or DWORD PTR [eax+0x184],0x800',0x1001a1f1:'and DWORD PTR [eax+0x184],0xfffff7ff',
 0x100dca1f:'movd xmm0,DWORD PTR [esi+0x21d0]',0x100dca27:'cvtdq2ps xmm0,xmm0',0x100dca36:'andps xmm1,XMMWORD PTR ds:0x101a1f80',0x100dca40:'comisd xmm0,xmm1',0x100dca44:'ja 0x100dcae2',0x100dca4a:'mov ecx,DWORD PTR [esi+0x21d4]',0x100dca50:'cvttss2si eax,xmm2',0x100dca54:'mov DWORD PTR [esi+0x21d0],eax',0x100dca5c:'jle 0x100dcae2',0x100dca6d:'comiss xmm0,DWORD PTR [eax+0x1b4]',0x100dca74:'jb 0x100dca82',0x100dca76:'mov DWORD PTR [esi+0x21d4],0x0',0x100dca82:'lea eax,[ecx-0x5]',0x100dca85:'mov DWORD PTR [esi+0x21d4],eax',0x100dca8d:'jns 0x100dca9b',0x100dca8f:'mov DWORD PTR [esi+0x21d4],0x0',0x100dcaa3:'sub ecx,eax',0x100dcab3:'addss xmm0,xmm1',0x100dcabc:'movss DWORD PTR [esi+0x21f0],xmm0',0x100dcac4:'call DWORD PTR [eax+0x68]',0x100dcad6:'jbe 0x100dcae2',0x100dcad8:'mov DWORD PTR [esi+0x21f0],0x42c80000',
 0x100ef971:'comiss xmm0,DWORD PTR [eax+0x164]',0x100ef978:'jbe 0x100efb00',0x100ef97e:'cmp BYTE PTR [esi+0x435],0x0',0x100ef985:'jne 0x100efb00',0x100ef98b:'lea ecx,[esi+0x390]',0x100ef9a8:'cmp DWORD PTR [eax+0x24c],0x1',0x100ef9af:'je 0x100efb41',0x100ef9be:'mov BYTE PTR [esi+0x43c],0x1',0x100ef9d8:'jne 0x100ef9f6',0x100ef9dd:'push 0x101be9f4',0x100ef9e2:'push 0x101a1470',0x100ef9ed:'call DWORD PTR ds:0x10223128',0x100efb00:'cmp BYTE PTR [esi+0x43c],0x0',0x100efb07:'je 0x100efb41',0x100efb09:'mov BYTE PTR [esi+0x43c],0x0',0x100efb23:'jne 0x100efb41',0x100efb28:'push 0x101a1234',0x100efb2d:'push 0x101a1470',0x100efb38:'call DWORD PTR ds:0x10223128'
})
for start,nm,nextblock,call,getp,loadp,loadv in [(0x1001a0d6,0x101a88ac,0x1001a122,0x1001a0dc,0x1001a0e9,0x1001a0f9,0x1001a107),(0x1001a122,0x101a88bc,0x1001a16e,0x1001a128,0x1001a135,0x1001a145,0x1001a153),(0x1001a16e,0x101a88cc,0x1001a1bd,0x1001a174,0x1001a181,0x1001a191,0x1001a19f),(0x1001a1bd,0x101a88dc,0x1001a20c,0x1001a1c3,0x1001a1d0,0x1001a1e0,0x1001a1ee)]:
 anchors(si,{start:'push '+hex(nm),call+10:'je '+hex(nextblock),getp-1:'push ebx',loadp:'mov eax,DWORD PTR [eax+0x5ac]',loadp-6:'je 0x1001cc40',loadv-6:'je 0x1001cc40',loadv:'mov eax,DWORD PTR [eax+0x4]'})
 rel(s,call,0x1000aba0);rel(s,getp,0x100125e0)
assert struct.unpack('<f',c(0x1014dea0,4))[0]==4096
assert struct.unpack('<d',s(0x101a1df8,8))[0]==0.1
assert struct.unpack('<f',s(0x101bb130,4))[0]==25 and struct.unpack('<f',s(0x101a1f1c,4))[0]==100
assert s(0x101a1f80,4)==bytes.fromhex('ffffff7f')
for doc,raw in [(e,c),(e['server_support'],s)]:
 for x in doc['literals']:assert raw(int(x['address'],16),len(x['value'])+1)==x['value'].encode()+b'\0'
def api(path,start,end):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)]
 return [m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
ca=api('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t')
assert [(ca[i],0x101b2608+i*4)for i in [17,19,24]]==[('pfnAddCommand',0x101b264c),('pfnServerCmd',0x101b2654),('pfnAngleVectors',0x101b2668)]
sa=api('external/hlsdk-portable/engine/eiface.h','typedef struct enginefuncs_s','} enginefuncs_t')
assert sa[(0x10223094-0x10222f48)//4]=='pfnCmd_Argv' and sa[(0x10223128-0x10222f48)//4]=='pfnSetPhysicsKeyValue'
meta=json.loads((R/'decompiled/client/captures/scene-attack-native/capture.json').read_text(encoding='utf8'))
bundle=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));assert len(bundle['records'])==len(meta['functions'])==1
f=meta['functions'][0];q=bundle['records'][0]
assert q['evidence_id']==f['evidence_id'] and q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:0x10078ae0'
assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4' and q['subject']['digest']['sha256']==e['sha256']
p=R/'decompiled/client/captures/scene-attack-native'/f['file'];assert sha(p)==f['sha256'] and p.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode()
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
for a in e['native_only_callbacks']:
 d=json.loads((P/f'rea-missing-{a}.json').read_text());assert d['isError'] is True
 error=json.loads(d['content'][0]['text'])['error'];assert error['details']['diagnostics']['remote_code']=='procedure_not_found'
 assert error['details']['diagnostics']['target_sha256']==e['sha256'] and 'ram:0x'+a in error['message']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x10078ae0'
assert all((R/p).is_file()for p in notes[0]['evidence_paths'])
print(f'PASS scene-input: one new C, three native-only callbacks; 4 C / 11 ASM / {cn+sn} byte rows; original bytes, input order, command bits, healing/low gates and partial REA provenance verified. Static only.')

