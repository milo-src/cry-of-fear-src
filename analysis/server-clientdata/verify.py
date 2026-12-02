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
c,ci,cn=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
assert e['primary']==['1001ed60'] and e['module']=='server' and e['target_executed'] is False
assert len(e['source_c'])==1 and len(e['ranges'])==1 and len(e['client_support']['ranges'])==2
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def cat(a,t):assert ci[a]==t,(hex(a),ci.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
from layout import result
cd=result['clientdata']['fields'];ev=result['entvars']['fields']
# Every unconditional scalar memcpy pair, independently matched to destination SDK layout.
pairs=[('flags',0x1a8,0x1001ed6b,0x1001ed71),('health',0x164,0x1001ed74,0x1001ed7a),('waterlevel',0x1c4,0x1001ed9b,0x1001eda1),('watertype',0x1c8,0x1001eda4,0x1001edaa),('weapons',0x16c,0x1001edad,0x1001edb3),('bInDuck',0x224,0x1001ee34,0x1001ee3a),('flTimeStepSound',0x228,0x1001ee3d,0x1001ee43),('flDuckTime',0x230,0x1001ee46,0x1001ee4c),('flSwimTime',0x22c,0x1001ee4f,0x1001ee55),('maxspeed',0x214,0x1001ee81,0x1001ee87),('fov',0x218,0x1001ee8a,0x1001ee90),('weaponanim',0x21c,0x1001ee93,0x1001ee99),('pushmsec',0x220,0x1001ee9c,0x1001eea2)]
for name,src,load,store in pairs:
 at(load,f'mov eax,DWORD PTR [edi+{hex(src+0x80)}]');at(store,f'mov DWORD PTR [esi+{hex(cd[name]["offset"])}],eax')
 assert src==ev[name]['offset']+(4 if ev[name]['offset']>=0x128 else 0)
for name,src,ld,st,ldz,stz in [('origin',8,0x1001edb6,0x1001edbe,0x1001edc2,0x1001edc8),('velocity',0x20,0x1001edcb,0x1001edd3,0x1001edd8,0x1001edde),('view_ofs',0x178,0x1001ede1,0x1001ede9,0x1001edee,0x1001edf4)]:
 dest=cd[name]['offset'];at(ld,f'movq xmm0,QWORD PTR [edi+{hex(src+0x80)}]');at(st,'movq QWORD PTR [esi'+('+'+hex(dest)if dest else '')+'],xmm0');at(ldz,f'mov eax,DWORD PTR [edi+{hex(src+0x88)}]');at(stz,f'mov DWORD PTR [esi+{hex(dest+8)}],eax')
for a,t in {
0x1001ed64:'mov esi,DWORD PTR [ebp+0x10]',0x1001ed68:'mov edi,DWORD PTR [ebp+0x8]',0x1001ed82:'mov eax,DWORD PTR [eax+0x98]',0x1001ed88:'add eax,DWORD PTR [edi+0x13c]',0x1001ed8f:'call DWORD PTR ds:0x10222f54',0x1001ed95:'mov DWORD PTR [esi+0x18],eax',
0x1001edf7:'mov ecx,DWORD PTR ds:0x10222ee4',0x1001edff:'je 0x1001ee1e',0x1001ee03:'call DWORD PTR [eax+0x20]',0x1001ee08:'je 0x1001ee1e',0x1001ee0a:'movq xmm0,QWORD PTR ds:0x10222f34',0x1001ee12:'movq QWORD PTR [esi+0x1c],xmm0',0x1001ee17:'mov eax,ds:0x10222f3c',0x1001ee1e:'movq xmm0,QWORD PTR [edi+0xe8]',0x1001ee26:'movq QWORD PTR [esi+0x1c],xmm0',0x1001ee2b:'mov eax,DWORD PTR [edi+0xf0]',0x1001ee31:'mov DWORD PTR [esi+0x24],eax',
0x1001ee58:'cvttss2si eax,DWORD PTR [edi+0x238]',0x1001ee60:'push edi',0x1001ee61:'mov DWORD PTR [esi+0x58],eax',0x1001ee64:'call DWORD PTR ds:0x1022312c',0x1001ee6a:'mov edx,esi',0x1001ee6f:'sub edx,eax',0x1001ee71:'mov cl,BYTE PTR [eax]',0x1001ee73:'lea eax,[eax+0x1]',0x1001ee76:'mov BYTE PTR [edx+eax*1+0x8b],cl',0x1001ee7d:'test cl,cl',0x1001ee7f:'jne 0x1001ee71',
0x1001eea8:'mov eax,DWORD PTR [edi+0x28c]',0x1001eeb0:'jne 0x1001eec4',0x1001eeb2:'push eax',0x1001eeb3:'call DWORD PTR ds:0x1022305c',0x1001eebe:'je 0x1001f011',0x1001eec4:'mov edi,DWORD PTR [eax+0x7c]',0x1001eec9:'je 0x1001f011',
0x1001eed2:'xorps xmm0,xmm0',0x1001ef0e:'mov eax,DWORD PTR [edi+0x252c]',0x1001ef16:'je 0x1001ef20',0x1001ef18:'movss xmm0,DWORD PTR [eax+0x118]',0x1001ef20:'movss DWORD PTR [esi+0x1d4],xmm0',0x1001ef37:'mov eax,DWORD PTR [edi+0x252c]',0x1001ef3f:'je 0x1001efe6',0x1001ef48:'mov edx,0x101a96d4',0x1001ef4d:'mov ecx,DWORD PTR [eax+0x20c]',0x1001ef53:'lea eax,[ecx+0x80]',0x1001ef59:'neg ecx',0x1001ef5b:'sbb ecx,ecx',0x1001ef5d:'and ecx,eax',0x1001ef64:'mov ecx,DWORD PTR [ecx]',0x1001ef66:'add ecx,DWORD PTR [eax+0x98]',
0x1001ef70:'mov al,BYTE PTR [ecx]',0x1001ef72:'cmp al,BYTE PTR [edx]',0x1001ef74:'jne 0x1001ef90',0x1001ef76:'test al,al',0x1001ef78:'je 0x1001ef8c',0x1001ef7a:'mov al,BYTE PTR [ecx+0x1]',0x1001ef7d:'cmp al,BYTE PTR [edx+0x1]',0x1001ef80:'jne 0x1001ef90',0x1001ef82:'add ecx,0x2',0x1001ef85:'add edx,0x2',0x1001ef88:'test al,al',0x1001ef8a:'jne 0x1001ef70',0x1001ef8c:'xor eax,eax',0x1001ef97:'jne 0x1001efc5',0x1001ef99:'push 0x9',0x1001ef9b:'mov ecx,edi',0x1001efa4:'je 0x1001efc5',0x1001efa6:'cmp BYTE PTR [eax+0x200],0x0',0x1001efad:'je 0x1001efbb',0x1001efaf:'mov DWORD PTR [esi+0x1c4],0x3f800000',0x1001efbb:'mov DWORD PTR [esi+0x1c4],0x0',
0x1001efc5:'mov eax,DWORD PTR [edi+0x252c]',0x1001efcb:'mov eax,DWORD PTR [eax+0x19c]',0x1001efd1:'mov DWORD PTR [esi+0x1c8],eax',0x1001efe9:'movq xmm0,QWORD PTR [eax+0x268]',0x1001eff1:'movq QWORD PTR [esi+0x1ac],xmm0',0x1001eff9:'mov eax,DWORD PTR [eax+0x270]',0x1001efff:'mov DWORD PTR [esi+0x1b4],eax',0x1001f005:'mov eax,DWORD PTR [edi+0xc4]',0x1001f00b:'mov DWORD PTR [esi+0x1dc],eax',0x1001f014:'ret'
}.items():at(a,t)
for ld,st,src,dst in [(0x1001eed5,0x1001eedb,0x274,0x1b8),(0x1001eee4,0x1001eeea,0x278,0x1bc),(0x1001eef3,0x1001eef9,0x27c,0x1c0),(0x1001ef02,0x1001ef08,0x28c,0x1d0),(0x1001ef2b,0x1001ef31,0x294,0x1d8),(0x1001efda,0x1001efe0,0x288,0x1cc)]:
 at(ld,f'mov eax,DWORD PTR [eax+{hex(src)}]');at(st,f'mov DWORD PTR [esi+{hex(dst)}],eax')
rel(0x1001ef9d,0x100e0310)
assert not any('[ebp+0xc]' in t for t in ins.values()),'sendweapons read unexpectedly'
# ESI stays D. Enumerate explicit direct output writes, accounting for store widths.
written=set()
for t in ins.values():
 m=re.match(r'(?:mov|movq|movss) (DWORD|QWORD) PTR \[esi(?:\+(0x[0-9a-f]+))?\],',t)
 if m:
  lo=int(m[2]or'0',16);written.update(range(lo,lo+(8 if m[1]=='QWORD'else 4)))
assert written==set(range(0,0x68))|set(range(0x84,0x88))|set(range(0x1ac,0x1e0))
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
fields={(f['table'],int(f['offset'],16)):f['name']for f in e['field_descriptors']};assert len(fields)==19
assert fields[('ITEM',0x118)]=='m_Accuracy' and fields[('WEAPON',0x19c)]=='m_flCurrentKick' and fields[('PLAYER',0x252c)]=='m_pActiveItem'
assert fields[('ENTVARS',0x1b8)]=='teleport_time' and fields[('ENTVARS',0x274)]=='vuser2'
assert raw(0x101a96d4,11)==b'weapon_m16\0'
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text()
def names(body):return [m[1]for line in body.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
dll=names(h.split('// Initialize/shutdown',1)[1].split('} DLL_FUNCTIONS;',1)[0]);assert dll[38]=='pfnUpdateClientData' and struct.unpack('<I',raw(0x102119f8+38*4,4))[0]==0x1001ed60
eng=names(h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0])
assert [eng[(a-0x10222f48)//4]for a in [0x1022312c,0x10222f54,0x1022305c]]==['pfnGetPhysicsInfoString','pfnModelIndex','pfnPEntityOfEntOffset']
assert result['clientdata']['size']==0x1dc and cd['physinfo']==dict(offset=0x8c,size=256)
assert [cd[n]['offset']for n in ['vuser1','vuser2','vuser3','vuser4']]==[0x1ac,0x1b8,0x1c4,0x1d0]
cat(0x1004de0a,'mov esi,DWORD PTR [ebp+0x10]');cat(0x1004de3e,'mov edi,DWORD PTR [ebp+0x14]')
for i,off in enumerate(range(0x1ac,0x1dc,4)):
 a=0x1004df28+12*i;cat(a,f'mov eax,DWORD PTR [edi+{hex(off)}]');cat(a+6,f'mov DWORD PTR [esi+{hex(off)}],eax')
cat(0x1004dfb8,'mov eax,DWORD PTR [edi+0x1dc]');cat(0x1004dfbe,'mov edi,DWORD PTR [ebp+0x18]');cat(0x1004dfc1,'mov DWORD PTR [esi+0x1dc],eax')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==1 and notes[0]['address']=='0x1001ed60'
assert all((R/p).is_file()for p in notes[0]['evidence_paths'])
print(f'PASS clientdata: 1 full server body + bounded client support; 2 C / 3 ASM / {rows+cn} byte rows; 19 fields, base/tail mapping, conditional gaps, native extra1dc and SDK layout verified. Static only.')

