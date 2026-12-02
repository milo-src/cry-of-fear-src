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

assert len(e['primary'])==5 and len(e['source_c'])==8 and len(e['ranges'])==10
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x1007d10e:'call DWORD PTR ds:0x10222f9c',0x1007d121:'mov ecx,DWORD PTR [esi+0x20c]',0x1007d12b:'mov eax,DWORD PTR [ecx+0x7c]',
0x1007d130:'jne 0x1007d159',0x1007d132:'push 0x368',0x1007d138:'call DWORD PTR ds:0x10223044',0x1007d148:'mov DWORD PTR [eax],0x101bc7d8',
0x1007d14e:'mov DWORD PTR [eax+0x4],esi',0x1007d154:'xor eax,eax',0x1007d156:'mov DWORD PTR [eax+0x4],esi',
0x1007d1c0:'xor eax,eax',0x1007d1c2:'ret',0x1007d1e0:'push 0x101b82a0',0x1007d1eb:'ret',
0x1007d2eb:'call DWORD PTR [eax+0x30]',0x1007d2f1:'push 0x101b82a0',0x1007d2fc:'call DWORD PTR ds:0x10222f50',
0x1007d305:'mov DWORD PTR [ebp-0xc],0x41800000',0x1007d310:'mov DWORD PTR [ebp-0x8],0x41800000',0x1007d31b:'mov DWORD PTR [ebp-0x4],0x42100000',
0x1007d322:'mov DWORD PTR [ebp-0x18],0xc1800000',0x1007d329:'mov DWORD PTR [ebp-0x14],0xc1800000',0x1007d330:'mov DWORD PTR [ebp-0x10],0xc2100000',
0x1007d342:'mov DWORD PTR [eax+0x10c],0x0',0x1007d34f:'mov DWORD PTR [eax+0x108],0x8',0x1007d359:'mov DWORD PTR [esi+0x31c],0xffffffff',0x1007d363:'mov DWORD PTR [esi+0x224],0x0',
0x1001c150:'push 0x101a8ca0',0x1001c173:'je 0x1001cc40',0x1001c179:'lea ecx,[esi+0x370]',0x1001c186:'je 0x1001cc40',
0x1001c18c:'lea ecx,[esi+0x370]',0x1001c19d:'movss xmm1,DWORD PTR [eax+0x164]',0x1001c1a5:'ucomiss xmm1,xmm0',0x1001c1ac:'jnp 0x1001cc40',
0x1001c1b2:'lea ecx,[esi+0x370]',0x1001c1be:'mov DWORD PTR [esp],0x0',0x1001c1c7:'push 0x3',0x1001c1cb:'push esi',0x1001c1cc:'push esi',0x1001c1cd:'call DWORD PTR [edx+0xe8]',
0x1001c4d1:'push 0x101a8ce4',0x1001c4fa:'je 0x1001cc40',0x1001c500:'mov edx,0x1',0x1001c505:'lea esi,[edi+0x7e8]',0x1001c51f:'cmp ecx,0x1',0x1001c522:'jb 0x1001c53b',
0x1001c525:'add esi,0x120',0x1001c531:'cmp edx,0x10',0x1001c534:'jle 0x1001c511',0x1001c536:'jmp 0x1001c6d4',
0x1001c540:'lea edx,[edx+edx*8]',0x1001c54f:'shl edx,0x5',0x1001c549:'lea esi,[edi+0x6c8]',0x1001c552:'add edi,0x688',
0x1001c565:'mov DWORD PTR [esi],eax',0x1001c56e:'mov WORD PTR [esi+0x4],ax',0x1001c577:'mov DWORD PTR [edi],eax',0x1001c580:'mov WORD PTR [edi+0x4],ax',
0x1001c589:'mov DWORD PTR [ecx+0x708],eax',0x1001c596:'mov WORD PTR [ecx+0x70c],ax',0x1001c5ab:'mov DWORD PTR [ecx+0x738],eax',0x1001c5ba:'mov WORD PTR [ecx+0x73c],ax',
0x1001c5a5:'add ebx,0x778',0x1001c5c6:'mov DWORD PTR [ebx],eax',0x1001c5cf:'mov WORD PTR [ebx+0x4],ax',
0x1001c5e4:'push DWORD PTR ds:0x10226648',0x1001c5ea:'push 0x1',0x1001c5fe:'push 0x1',0x1001c60c:'push DWORD PTR [eax+0x2040]',0x1001c612:'call DWORD PTR ds:0x10223010',0x1001c618:'push 0x3',
0x1001c6ce:'call DWORD PTR ds:0x10223004',0x1001c6d4:'add edi,0x370',0x1001c6e3:'je 0x1001cc40',0x1001c6f3:'movss xmm0,DWORD PTR [eax+0x164]',0x1001c706:'jnp 0x1001cc40',0x1001c716:'mov DWORD PTR [eax+0x168],0x3f800000',
0x1011a042:'call DWORD PTR ds:0x10222f5c',0x101169a8:'call DWORD PTR ds:0x102230c4',0x101169b6:'call DWORD PTR ds:0x102230c8',0x101169bd:'call DWORD PTR ds:0x10222f48',
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x1007d1e5,0x10116990),(0x1007d337,0x1011a030),(0x1001c156,0x1000aba0),(0x1001c167,0x100125e0),(0x1001c17f,0x10017780),(0x1001c192,0x100177a0),(0x1001c1b8,0x100177a0),(0x1001c4d7,0x1000aba0),(0x1001c4e8,0x100125e0),(0x1001c6dc,0x10017780),(0x1001c6eb,0x100177a0),(0x1001c70e,0x100177a0)]:rel(a,'e8',t)
rel(0x1007d840,'e9',0x1007d100)
assert raw(0x101a1370,4)==bytes(4)
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert [q['text']for q in e['literals']]==['sprites/null.spr','telescopecancel','telescopefinish','nerds']
tab=e['vtables'][0];assert tab['name']=='CFixedCamera' and tab['address']=='0x101bc7d8'
for q in tab['slots']:assert struct.unpack('<I',raw(int(tab['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in tab['slots']}
assert {o:slots[o]for o in [0x2c,0x30,0x50]}=={0x2c:0x1007d2e0,0x30:0x1007d1e0,0x50:0x1007d1c0}
assert e['rtti'][0]['decorated_name']=='.?AVCFixedCamera@@'
assert e['base_types']==['.?AVCFixedCamera@@','.?AVCBaseMonster@@','.?AVCBaseToggle@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
fields=e['save_tables'][0]['fields'];assert [(f['name'],f['offset'])for f in fields]==[('m_MonsterState','0x224'),('m_bloodColor','0x31c')]
for f in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert (ty,off,n,flags)==(10,int(f['offset'],16),1,0)
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
ex=base+struct.unpack_from('<I',b,nt+24+96)[0];nf,nn,ft,ntab,ot=struct.unpack_from('<IIIII',raw(ex,40),20)
found={}
for ix in range(nn):
 va=base+struct.unpack('<I',raw(base+ntab+4*ix,4))[0];name='cof_telescope_camera'
 if raw(va,len(name)+1)==name.encode()+b'\0':
  oi=struct.unpack('<H',raw(base+ot+2*ix,2))[0];found[name]=base+struct.unpack('<I',raw(base+ft+oi*4,4))[0]
assert found=={'cof_telescope_camera':0x1007d840}=={q['name']:int(q['target'],16)for q in e['exports']}
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(e['primary'])
assert re.search(r'#define MOVETYPE_NOCLIP\s+8\b',(R/'external/hlsdk-portable/common/const.h').read_text())
assert re.search(r'#define\s+CLASS_NONE\s+0\b',(R/'external/hlsdk-portable/dlls/cbase.h').read_text())
print(f'PASS 8 C / 10 ASM / {rows} byte rows / 2 fields / 5 new cards plus 2 command windows; static only')
