from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
ss=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in ss:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for q in e['source_c']+e['support_documents']+[e['caller_source']]:assert sha(R/q['path'])==q['sha256']
rows=0
for q in e['ranges']:
 p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
 assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
 for line in p.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs);rows+=1
 assert pos==hi
for q in e['raw']:
 bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs

def expect(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,op,target):
 bs=bytes.fromhex(op);assert raw(a,len(bs))==bs
 assert a+len(bs)+4+struct.unpack('<i',raw(a+len(bs),4))[0]==target

assert e['primary']=='10018740 100b66f0 100b6460 100b6250 100b63e0 100b6280 100b5f60 100b60b0 100b61b0 100b5ea0 1001e650'.split()
assert len(e['ranges'])==25 and len(e['source_c'])==23
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x1001874e:'call DWORD PTR ds:0x10222f9c',0x10018758:'lea esi,[eax+0x80]',
0x10018761:'mov ecx,DWORD PTR [esi+0x20c]',0x1001876b:'mov eax,DWORD PTR [ecx+0x7c]',
0x10018770:'jne 0x10018799',0x10018772:'push 0x100',0x10018788:'mov DWORD PTR [eax],0x101a7318',
0x10018794:'xor eax,eax',0x10018796:'mov DWORD PTR [eax+0x4],esi',
0x100b66f0:'jmp 0x10018740',0x1001e650:'mov ecx,DWORD PTR [ecx+0x14]',
0x1001e655:'je 0x1001e65c',0x1001e659:'call DWORD PTR [eax+0x40]',0x1001e65c:'xor eax,eax',
0x100b6465:'call DWORD PTR [eax+0x30]',0x100b6476:'call DWORD PTR ds:0x10222f50',
0x100b647f:'add eax,0x8',0x100b6483:'push esi',0x100b6495:'push 0x0',0x100b64a6:'push 0x1',
0x100b64b9:'push 0x2',0x100b64cc:'push 0x3',
0x100b64e1:'mov DWORD PTR [eax+0x254],0x0',0x100b64ee:'mov DWORD PTR [eax+0x250],0x0',
0x100b64fb:'mov DWORD PTR [eax+0x24c],0x0',0x100b6508:'mov DWORD PTR [eax+0x248],0x0',
0x100b63f1:'cmp eax,0xffffffff',0x100b63f4:'jle 0x100b6426',
0x100b63f6:'cmp DWORD PTR [ecx+0x12c],eax',0x100b63fe:'cmp DWORD PTR [esi+0xfc],0x0',
0x100b6405:'jne 0x100b6414',0x100b6407:'mov DWORD PTR [ecx+0x134],0x0',
0x100b6414:'mov DWORD PTR [ecx+0x12c],eax',0x100b643e:'call DWORD PTR ds:0x1022303c',
0x100b644a:'mov DWORD PTR [eax+0x12c],0x0',
0x100b61b6:'dec eax',0x100b61b7:'cmp eax,0x8',0x100b61ba:'ja 0x100b61fb',
0x100b61bc:'jmp DWORD PTR [eax*4+0x100b6200]',
0x100b628a:'cmp eax,0x3',0x100b628d:'ja 0x100b638e',
0x100b6293:'jmp DWORD PTR [eax*4+0x100b63c8]',
0x100b629d:'add DWORD PTR [eax+0x248],0x28',0x100b62db:'add DWORD PTR [eax+0x24c],0x28',
0x100b6316:'add DWORD PTR [eax+0x250],0x28',0x100b6351:'add DWORD PTR [eax+0x254],0x28',
0x100b62a7:'cmp DWORD PTR [eax+0x248],0x168',0x100b62b1:'jl 0x100b62c0',
0x100b62e5:'cmp DWORD PTR [eax+0x24c],0x168',0x100b62ef:'jl 0x100b62fe',
0x100b6320:'cmp DWORD PTR [eax+0x250],0x168',0x100b632a:'jl 0x100b6339',
0x100b635b:'cmp DWORD PTR [eax+0x254],0x168',0x100b6365:'jl 0x100b6374',
0x100b638c:'fstp st(0)',0x100b63b3:'push 0x4',0x100b63c5:'ret 0x4',
0x100b5f6d:'cvttss2si eax,DWORD PTR [esi+0x258]',0x100b5f8a:'cvttss2si eax,DWORD PTR [esi+0x25c]',
0x100b5fa7:'cvttss2si eax,DWORD PTR [esi+0x260]',0x100b5fc4:'cvttss2si eax,DWORD PTR [esi+0x264]',
0x100b5f84:'jne 0x100b60a3',0x100b5fa1:'jne 0x100b60a3',0x100b5fbe:'jne 0x100b60a3',0x100b5fdb:'jne 0x100b60a3',
0x100b5ffc:'push 0x2',0x100b6022:'mov DWORD PTR [eax+0x114],0x1',
0x100b6038:'je 0x100b608d',0x100b6047:'lea ecx,[eax+0x2350]',0x100b6052:'push 0x5',
0x100b6074:'mov DWORD PTR [esp+0x4],0x41200000',0x100b607c:'mov DWORD PTR [esp],0x40000000',
0x100b6092:'mov DWORD PTR [esp],0x40000000',0x100b6099:'call DWORD PTR [eax+0x8]',
0x100b609c:'mov DWORD PTR [edi+0x78],0x100b60b0',
0x100b60cd:'je 0x100b61a9',0x100b60de:'push 0x3',0x100b60eb:'push edi',0x100b60ec:'push edi',
0x100b6124:'push 0x0',0x100b612e:'mov DWORD PTR [esp+0x4],0x3dcccccd',
0x100b6136:'mov DWORD PTR [esp],0x3f000000',0x100b6147:'push 0x1',
0x100b6163:'and DWORD PTR [eax+0x2500],0xfffffff7',0x100b6175:'and DWORD PTR [eax+0x1a8],0xffffff7f',
0x100b618a:'push DWORD PTR ds:0x102265d0',0x100b6198:'push 0x0',
0x100b5eb4:'je 0x100b5f48',0x100b5ec7:'lea ecx,[eax+0x2350]',0x100b5ee5:'push 0x1',
0x100b5f01:'and DWORD PTR [eax+0x2500],0xfffffff7',0x100b5f13:'and DWORD PTR [eax+0x1a8],0xffffff7f',
0x100b5f28:'push DWORD PTR ds:0x102265d0',0x100b5f36:'push 0x0',0x100b5f42:'jmp DWORD PTR ds:0x10223004',
0x1001c91b:'lea ecx,[esi+0x2350]',0x1001c930:'lea ecx,[esi+0x2350]',0x1001c93b:'mov ecx,DWORD PTR [eax+0x4]',
0x1001c94f:'push edi',0x1001c950:'mov ecx,eax',0x1001c98b:'lea esi,[eax+0x2350]',
0x1001c9a7:'mov eax,DWORD PTR [eax+0x4]',0x1001c9bb:'mov ecx,eax',
0x10017133:'cmp DWORD PTR [eax+0x108],0x7',0x10017150:'movss DWORD PTR [eax+0x104],xmm0',0x100171aa:'ret 0x8',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x100b6255,0x10116990),(0x100b625f,0x10116a30),(0x100b6269,0x10116a30),
(0x100b6484,0x10119fe0),(0x100b6497,0x1000eb70),(0x100b64aa,0x1000eb70),(0x100b64bd,0x1000eb70),(0x100b64d0,0x1000eb70),(0x100b6512,0x100b63e0),
(0x100b63e9,0x1000e9b0),(0x100b641c,0x1000e9e0),(0x100b6387,0x1000eb70),(0x100b6390,0x100b5f60),(0x100b63bb,0x100fc9f0),
(0x100b5f76,0x100b61b0),(0x100b5f93,0x100b61b0),(0x100b5fb0,0x100b61b0),(0x100b5fcd,0x100b61b0),
(0x100b6004,0x100fc9f0),(0x100b6013,0x100b63e0),(0x100b602c,0x10118460),(0x100b604d,0x10017740),(0x100b6085,0x10119c00),
(0x100b60c1,0x10118460),(0x100b60f4,0x10101ff0),(0x100b6104,0x10117180),(0x100b613f,0x10119c00),(0x100b6156,0x100deff0),
(0x100b5ea8,0x10118460),(0x100b5ecd,0x10017740),(0x100b5edd,0x10117180),(0x100b5ef4,0x100deff0),
(0x1001c913,0x1016b55e),(0x1001c923,0x10017780),(0x1001c936,0x100177a0),(0x1001c93f,0x10018740),(0x1001c952,0x100b6280),
(0x1001c993,0x10017780),(0x1001c9a2,0x100177a0),(0x1001c9ab,0x10018740),(0x1001c9bd,0x100b5ea0)]:rel(a,'e8',t)
rel(0x100b66f0,'e9',0x10018740)
# Verify jump-table destinations against return immediates, not merely C labels.
angles=[]
for ix in range(9):
 a=struct.unpack('<I',raw(0x100b6200+ix*4,4))[0]
 if raw(a,2)==b'\x33\xc0':angles.append(0)
 else:expect(a,'b8');angles.append(struct.unpack('<I',raw(a+1,4))[0]);expect(a+5,'5dc3')
assert angles==[0,320,280,240,200,160,120,80,40]
assert list(struct.unpack('<4I',raw(0x100b63c8,16)))==[0x100b629a,0x100b62d8,0x100b6313,0x100b634e]
for q in e['jump_tables']:assert [hex(x)for x in struct.unpack('<'+'I'*len(q['targets']),raw(int(q['address'],16),4*len(q['targets']))) ]==q['targets']
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==23
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][1]['fields']]==[('m_pPadlock','0x2350',4)]
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][2]['fields']]==[('m_pfnThink','0x78',11)]
for t in e['vtables']:
 for slot in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(slot['offset'],16),4))[0]==int(slot['target'],16)
assert e['rtti'][0]['decorated_name']=='.?AVCItemPadlock@@'
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert next(q['text']for q in e['literals']if q['address']=='0x101a988c')=='%s has no sequence named:%f\n'
for q in e['messages']:
 assert q['name']=='Padlock' and q['size']==1
 expect(int(q['size_push'],16),'6a01')
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
 assert raw(int(q['name_va'],16),8)==b'Padlock\0'
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
found={}
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0]
 for name in ['item_padlock','?Check@CItemPadlock@@QAEXXZ','?Finished@CItemPadlock@@QAEXXZ']:
  if raw(va,len(name)+1)==name.encode()+b'\0':
   oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found[name]=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
assert found=={'item_padlock':0x100b66f0,'?Check@CItemPadlock@@QAEXXZ':0x100b5f60,'?Finished@CItemPadlock@@QAEXXZ':0x100b60b0}
const=(R/'external/hlsdk-portable/common/const.h').read_text(encoding='utf8')
assert re.search(r'#define FL_NOTARGET\s+\(1<<7\)',const) and re.search(r'#define FL_FROZEN\s+\(1<<12\)',const)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==11 and {q['address'][2:]for q in notes}==set(e['primary'])
print(f'PASS 23 C / 25 ASM / {rows} byte rows / {fields} fields / 11 new cards; static only')

