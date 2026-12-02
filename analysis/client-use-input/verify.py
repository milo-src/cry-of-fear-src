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

assert e['primary']==['1007a7f0'] and len(e['source_c'])==5 and len(e['ranges'])==8 and not e['target_executed']
assert e['native_only_entries']==['0x10079970','0x10079a50']
meta=json.loads((R/'decompiled/client/captures/use-input-native/capture.json').read_text(encoding='utf8'));rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={q['evidence_id']:q for q in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==1 and len(records)==2
for f in meta['functions']:
 q=records[f['evidence_id']];info=records[f['info_evidence_id']]
 for r in [q,info]:assert r['subject']['digest']['sha256']==e['sha256'] and r['parameters']['procedure']==f['procedure'] and r['provider']['id']=='ghidra' and r['provider']['version']=='12.1.4'
 assert q['operation']=='procedure_pseudo_code' and info['operation']=='procedure_info'
 c=R/'decompiled/client/captures/use-input-native'/f['file'];assert sha(c)==f['sha256'] and c.read_bytes()==q['normalized_result'].replace('\r\n','\n').encode('utf8')
 a=f['procedure'].split(':')[-1];body=info['normalized_result']['body'];assert info['normalized_result']['entrypoint']==a and body['available'] and body['contains_entry']
 assert [(int(t['start'],16),int(t['end'],16)+1)for t in body['ranges']]==[(int(t['start'],16),int(t['end_exclusive'],16))for t in e['ranges']if t['entry']==a]
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=False,target_executed=False,rea_exit_code=0)
for stem,addr in [('use-down','10079970'),('use-up','10079a50')]:
 for suffix in ['decompile','info']:
  d=json.loads((P/f'{stem}-{suffix}-error.json').read_text());assert d['isError'];err=json.loads(next(c['text']for c in d['content']if c['type']=='text'))['error'];assert err['code']=='invalid_request' and 'No procedure exists at the requested address: ram:0x'+addr in err['message']
assert not json.loads((P/'rea-close.json').read_text()).get('isError',False)
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
1007a7f4 mov esi,DWORD PTR [ebp+0x8]
1007a7f7 push 0x1
1007a7f9 call DWORD PTR ds:0x101b26a4
1007a802 cmp BYTE PTR [eax],0x0
1007a805 je 0x1007a84a
1007a807 push eax
1007a80d mov ecx,DWORD PTR [esi]
1007a812 cmp ecx,eax
1007a814 jne 0x1007a821
1007a816 mov eax,DWORD PTR [esi+0x4]
1007a819 mov DWORD PTR [esi],0x0
1007a81f jmp 0x1007a833
1007a821 cmp DWORD PTR [esi+0x4],eax
1007a824 jne 0x1007a85e
1007a826 xor eax,eax
1007a828 mov DWORD PTR [esi+0x4],0x0
1007a82f test ecx,ecx
1007a831 jne 0x1007a85e
1007a833 test eax,eax
1007a835 jne 0x1007a85e
1007a837 mov eax,DWORD PTR [esi+0x8]
1007a83a test al,0x1
1007a83c je 0x1007a85e
1007a83e and eax,0xfffffffe
1007a841 or eax,0x4
1007a844 mov DWORD PTR [esi+0x8],eax
1007a84a mov DWORD PTR [esi+0x4],0x0
1007a851 mov DWORD PTR [esi],0x0
1007a857 mov DWORD PTR [esi+0x8],0x4
1007a860 ret
10079970 mov ecx,DWORD PTR ds:0x101b2600
10079978 je 0x100799e9
1007997a mov eax,DWORD PTR [ecx+0x1488]
10079982 je 0x100799e9
10079984 cmp BYTE PTR [eax+0xbc],0x0
1007998b je 0x100799e9
1007998d cmp BYTE PTR [eax+0xbd],0x0
10079994 jne 0x100799e9
10079996 mov BYTE PTR ds:0x101b27b8,0x0
100799a3 push 0xff
100799a8 push 0xff
100799ad push 0xff
100799b2 mov BYTE PTR [eax+0xbe],0x1
100799be push 0xff
100799c9 mov BYTE PTR [eax+0xcc],0x0
100799db mov ecx,DWORD PTR [eax+0x2b4]
100799e3 call DWORD PTR [eax+0x120]
100799e9 cmp DWORD PTR ds:0x1018cb58,0x0
100799f0 jne 0x10079a42
100799f2 cmp DWORD PTR ds:0x101b2f10,0x0
100799f9 jne 0x10079a42
100799fb cmp DWORD PTR ds:0x10542bbc,0x0
10079a02 je 0x10079a12
10079a04 push 0x1014f844
10079a09 call DWORD PTR ds:0x101b2654
10079a12 cmp DWORD PTR ds:0x105436d8,0x0
10079a19 je 0x10079a29
10079a1b push 0x1014f824
10079a20 call DWORD PTR ds:0x101b2654
10079a29 push 0x10543480
10079a36 mov ecx,0x1018da88
10079a3b push 0x20
10079a42 ret
10079a50 push 0x10543480
10079a5a pop ecx
10079a5b ret
10079c16 push 0x10079970
10079c1b push 0x1014f9f0
10079c20 call DWORD PTR ds:0x101b264c
10079c26 push 0x10079a50
10079c2b push 0x1014f9f8
10079c30 call DWORD PTR ds:0x101b264c
1007a784 push 0x1
1007a786 call DWORD PTR ds:0x101b26a4
1007a791 cmp BYTE PTR [esi],0x0
1007a794 je 0x1007a7a3
1007a7a3 or ecx,0xffffffff
1007a7a9 mov edx,DWORD PTR [eax]
1007a7ad je 0x1007a7ea
1007a7b0 mov edi,DWORD PTR [eax+0x4]
1007a7b5 je 0x1007a7e9
1007a7b9 jne 0x1007a7bf
1007a7bb mov DWORD PTR [eax],ecx
1007a7c1 jne 0x1007a7d8
1007a7c3 mov DWORD PTR [eax+0x4],ecx
1007a7c9 test cl,0x1
1007a7cc jne 0x1007a7e9
1007a7ce or ecx,0x3
1007a7d2 mov DWORD PTR [eax+0x8],ecx
1007a7db push 0x1014f75c
1007a7e0 call DWORD PTR ds:0x101b26ac
100786bd mov eax,ds:0x10543488
100786c7 or edx,0x20
100786ca and al,0x3
100786d1 cmove edx,ecx
100787da and DWORD PTR ds:0x10543488,0xfffffffd
1001d5a7 mov ecx,0x65
1001d5b3 mov edi,0x101b2608
1001d5b8 rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
''')
for a,t in expected.items():at(a,t)
direct={0x1007a808:0x100f9a9c,0x1007a797:0x100f9a9c,0x10079a2e:0x1007a780,0x10079a3d:0x10076a20,0x10079a55:0x1007a7f0,0x1001d5d0:0x1004dfd0}
for a,d in direct.items():rel(a,d)
assert {a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}==direct
assert [a for a,t in ins.items()if t=='call DWORD PTR ds:0x101b2654' and 0x10079970<=a<0x10079a43]==[0x10079a09,0x10079a20]
assert not any('0x10542bbc'in t or'0x105436d8'in t for a,t in ins.items()if 0x10079a50<=a<0x10079a5c)
lits={0x1014f9f0:'+use',0x1014f9f8:'-use',0x1014f844:'boatdisembark',0x1014f824:'telescopecancel'}
for a,t in lits.items():assert string(a)==t
for q in e['literals']:assert string(int(q['address'],16))==q['value']
hdr=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();hdr=hdr[hdr.index('typedef struct cl_enginefuncs_s'):hdr.index('} cl_enginefunc_t')];names=[m[1]for line in hdr.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
for a,n in {0x101b264c:'pfnAddCommand',0x101b2654:'pfnServerCmd',0x101b26a4:'Cmd_Argv',0x101b26ac:'Con_DPrintf'}.items():assert names[(a-0x101b2608)//4]==n
assert re.search(r'#define\s+IN_USE\s+\(1<<5\)',(R/'external/hlsdk-portable/common/const.h').read_text())
# Finite transition examples derived from the native slot/bit instructions.
def release(slot0,slot1,state,key):
 if key is None:return 0,0,4
 if slot0==key:slot0=0
 elif slot1==key:slot1=0
 else:return slot0,slot1,state
 if slot0==0 and slot1==0 and state&1:state=(state&0xfffffffe)|4
 return slot0,slot1,state
assert release(10,20,1,10)==(0,20,1)
assert release(0,20,1,20)==(0,0,4)
assert release(10,0,3,10)==(0,0,6)
assert release(10,20,3,99)==(10,20,3)
assert release(10,0,2,10)==(0,0,2)
for state in range(8):assert release(10,20,state,None)==(0,0,4)
assert (6&3)!=0 and(4&3)==0 and (6&0xfffffffd)==4
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x1007a7f0'
assert all((R/f).is_file()for f in notes[0]['evidence_paths'])
print(f'PASS Use input:1 new KeyUp C,2 full native-only registered callbacks;5 C/8 ASM/{rows} byte rows,{len(expected)} checkpoints,6 direct calls,4 API slots;2 successful REA records/4 inventory failures retained;static only')

