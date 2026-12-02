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
assert len(e['primary'])==len(e['source_c'])==10 and len(e['ranges'])==13
expected_slots=[(40,'pfnCreateBaseline','0x1001db50'),(41,'pfnRegisterEncoders','0x1001e940'),(42,'pfnGetWeaponData','0x1001e0f0'),(45,'pfnConnectionlessPacket','0x1001db40'),(46,'pfnGetHullBounds','0x1001e080'),(47,'pfnCreateInstancedBaselines','0x1001dcd0'),(49,'pfnAllowLagCompensation','0x10018cc0')]
assert [(q['slot'],q['name'],q['target'])for q in e['dll_slots']]==expected_slots
for q in e['dll_slots']:assert struct.unpack('<I',raw(int(q['address'],16),4))[0]==int(q['target'],16)
assert [q['name']for q in e['api_slots']]==['pfnDeltaAddEncoder','pfnGetCurrentPlayer','pfnDeltaFindField','pfnDeltaSetFieldByIndex','pfnDeltaUnsetFieldByIndex']
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.

def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,t):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==t
for i,(name,cb) in enumerate([('Entity_Encode',0x1001de80),('Custom_Encode',0x1001dce0),('Player_Encode',0x1001e7e0)]):
 q=e['registrations'][i];assert (q['name'],int(q['callback'],16))==(name,cb)
 a=int(q['name_address'],16);assert raw(a,len(name)+1)==name.encode()+b'\0'
 at(0x1001e940+16*i,f'push {cb:#x}');at(0x1001e945+16*i,f'push {a:#x}');at(0x1001e94a+16*i,'call DWORD PTR ds:0x1022314c')

# Explicit whole-helper name/cache maps, not inferred from encoder labels.
helper_maps=[('custom',0x1001ddc0,0x1001de69,0x10211ac8,['origin[0]','origin[1]','origin[2]','angles[0]','angles[1]','angles[2]','skin','sequence','animtime']),('entity',0x1001dfe0,0x1001e053,0x10211e08,['origin[0]','origin[1]','origin[2]','angles[0]','angles[1]','angles[2]']),('player',0x1001e8c0,0x1001e900,0x10211ee0,['origin[0]','origin[1]','origin[2]'])]
for table,lo,hi,base,names in helper_maps:
 fields=next(t['fields']for t in e['field_tables']if t['name']==table);assert [f['name']for f in fields]==names
 body=[t for a,t in sorted(ins.items())if lo<=a<hi]
 assert body.count('call DWORD PTR ds:0x10223158')==len(names)
 assert [t for t in body if t.startswith('push 0x')]==[f'push {base+36*i:#x}'for i in range(len(names))]
 assert [t for t in body if t.startswith('mov ds:')]==[f'mov ds:{base+36*i+32:#x},eax'for i in range(len(names))]
 for i,f in enumerate(fields):
  a=base+36*i;assert int(f['address'],16)==a and int(f['index_address'],16)==a+32
  assert raw(a,32).split(b'\0')[0].decode()==f['name'] and struct.unpack('<i',raw(a+32,4))[0]==f['initial_index']==0

anchors={
0x1001db53:'cmp DWORD PTR [ebp+0x8],0x0',0x1001db57:'mov edx,DWORD PTR [ebp+0x14]',0x1001db5a:'mov ecx,DWORD PTR [ebp+0x10]',
0x1001db9d:'movzx eax,BYTE PTR [edx+0x1cc]',0x1001dba4:'mov DWORD PTR [ecx+0x48],eax',0x1001dba7:'cvttss2si eax,DWORD PTR [edx+0x1d0]',0x1001dbaf:'movzx eax,al',0x1001dbb2:'mov DWORD PTR [ecx+0x4c],eax',0x1001dbd6:'movzx eax,BYTE PTR [edx+0x1e0]',0x1001dbdd:'mov DWORD PTR [ecx+0x54],eax',0x1001dbe0:'je 0x1001dc53',
0x1001dbe2:'movq xmm0,QWORD PTR [ebp+0x1c]',0x1001dbe7:'mov eax,DWORD PTR [ebp+0x24]',0x1001dbef:'movq xmm0,QWORD PTR [ebp+0x28]',0x1001dbfa:'mov eax,DWORD PTR [ebp+0x30]',0x1001dc13:'mov eax,DWORD PTR [ebp+0xc]',0x1001dc16:'mov DWORD PTR [ecx+0x34],eax',0x1001dc19:'mov eax,DWORD PTR [ebp+0x18]',0x1001dc1c:'mov DWORD PTR [ecx+0x28],eax',0x1001dc1f:'mov DWORD PTR [ecx+0x9c],0x3f800000',0x1001dc29:'mov DWORD PTR [ecx+0x58],0x3',0x1001dc39:'mov eax,0x3',0x1001dc3e:'mov WORD PTR [ecx+0x3a],ax',0x1001dc42:'mov DWORD PTR [ecx+0x60],0x3f800000',0x1001dc88:'mov DWORD PTR [ecx+0x34],0x0',
0x1001dce3:'cmp DWORD PTR ds:0x10222e0c,0x0',0x1001dcf9:'mov DWORD PTR ds:0x10222e0c,0x1',0x1001dd08:'mov edi,DWORD PTR [ebx+0x48]',0x1001dd0b:'and edi,0xf',0x1001dd0e:'je 0x1001dd73',0x1001dd10:'cmp edi,0x1',0x1001dd13:'je 0x1001dd3f',0x1001dd69:'cmp edi,0x2',0x1001dd6c:'je 0x1001dd90',0x1001dd6e:'cmp edi,0x1',0x1001dd71:'je 0x1001dd90',0x1001dd94:'cvttss2si ecx,DWORD PTR [eax+0x5c]',0x1001dd99:'cvttss2si eax,DWORD PTR [ebx+0x5c]',0x1001dda1:'jne 0x1001ddb3',
0x1001de83:'cmp DWORD PTR ds:0x10222e04,0x0',0x1001de9a:'mov DWORD PTR ds:0x10222e04,0x1',0x1001deaa:'mov edi,DWORD PTR [ebp+0x10]',0x1001dead:'mov ecx,DWORD PTR [edi+0x4]',0x1001deb0:'dec ecx',0x1001deb1:'cmp ecx,eax',0x1001deb3:'jne 0x1001dedf',
0x1001dedf:'movss xmm0,DWORD PTR [edi+0xfc]',0x1001dee7:'xorps xmm1,xmm1',0x1001deea:'ucomiss xmm0,xmm1',0x1001deee:'test ah,0x44',0x1001def1:'jnp 0x1001df55',0x1001def3:'movss xmm0,DWORD PTR [edi+0x100]',0x1001defb:'ucomiss xmm0,xmm1',0x1001deff:'test ah,0x44',0x1001df02:'jnp 0x1001df55',0x1001df55:'cmp DWORD PTR [edi+0x58],0xc',0x1001df59:'jne 0x1001df92',0x1001df5b:'cmp DWORD PTR [edi+0x94],0x0',0x1001df62:'je 0x1001df92',0x1001df91:'ret',0x1001df95:'mov ecx,DWORD PTR [edi+0x94]',0x1001df9b:'cmp ecx,DWORD PTR [eax+0x94]',0x1001dfa1:'je 0x1001dfcd',
0x1001e7e3:'cmp DWORD PTR ds:0x10222e08,0x0',0x1001e7fa:'mov DWORD PTR ds:0x10222e08,0x1',0x1001e80d:'mov ecx,DWORD PTR [edi+0x4]',0x1001e810:'dec ecx',0x1001e811:'cmp ecx,eax',0x1001e813:'jne 0x1001e83f',0x1001e83f:'cmp DWORD PTR [edi+0x58],0xc',0x1001e843:'jne 0x1001e87c',0x1001e845:'cmp DWORD PTR [edi+0x94],0x0',0x1001e84c:'je 0x1001e87c',0x1001e87b:'ret',0x1001e87f:'mov ecx,DWORD PTR [edi+0x94]',0x1001e885:'cmp ecx,DWORD PTR [eax+0x94]',0x1001e88b:'je 0x1001e8b7',
0x1001db43:'mov eax,DWORD PTR [ebp+0x14]',0x1001db46:'mov DWORD PTR [eax],0x0',0x1001db4c:'xor eax,eax',0x1001e083:'mov eax,DWORD PTR [ebp+0x8]',0x1001e086:'sub eax,0x0',0x1001e089:'je 0x1001e099',0x1001e08b:'sub eax,0x1',0x1001e08e:'je 0x1001e099',0x1001e090:'sub eax,0x1',0x1001e093:'je 0x1001e099',0x1001e095:'xor eax,eax',0x1001e099:'mov eax,0x1',0x1001e0f3:'push 0xb80',0x1001e0f8:'push 0x0',0x1001e0fa:'push DWORD PTR [ebp+0xc]',0x1001e105:'mov eax,0x1',0x1001dcd0:'ret 0x0',0x10018cc0:'mov eax,0x1',0x10018cc5:'ret',
}
for a,t in anchors.items():at(a,t)
for a,t in [(0x1001dcf1,0x1001ddc0),(0x1001de92,0x1001dfe0),(0x1001e7f2,0x1001e8c0),(0x1001e0fd,0x1013f490)]:rel(a,t)

# Confirm the surprising shared cache with every relevant operand, not only one example.
for starts in [[0x1001e815,0x1001e822,0x1001e82f],[0x1001e84e,0x1001e85b,0x1001e868],[0x1001e88d,0x1001e89a,0x1001e8a7]]:
 for a,index in zip(starts,[0x10211e28,0x10211e4c,0x10211e70]):at(a,f'push DWORD PTR ds:{index:#x}')
for lo,hi,calls in [(0x1001e7e0,0x1001e8bb,9),(0x1001dce0,0x1001ddb6,9)]:
 body=[t for a,t in ins.items()if lo<=a<hi]
 assert sum(t.startswith('call DWORD PTR ds:0x1022315c')or t.startswith('call DWORD PTR ds:0x10223160')for t in body)==calls
 assert not any('0x10211f00'in t or '0x10211f24'in t or '0x10211f48'in t for t in body)

# Baseline store destinations are complete; no blanket clear or implicit added fields.
stores=[]
for a,t in sorted(ins.items()):
 if 0x1001db50<=a<0x1001dcd0:
  assert not t.startswith(('call ','rep '))
  m=re.match(r'(?:mov|movq|movss) (BYTE|WORD|DWORD|QWORD) PTR \[ecx\+(0x[0-9a-f]+)\],',t)
  if m:stores.append((int(m[2],16),{'BYTE':1,'WORD':2,'DWORD':4,'QWORD':8}[m[1]]))
common=[(0x10,8),(0x18,4),(0x1c,8),(0x24,4),(0x30,4),(0x38,2),(0x48,4),(0x4c,4),(0x50,1),(0x51,1),(0x52,1),(0x54,4)]
player=[(0x7c,8),(0x84,4),(0x88,8),(0x90,4),(0x34,4),(0x28,4),(0x9c,4),(0x58,4),(0x40,4),(0x3a,2),(0x60,4),(0xa0,4)]
entity=[(0x7c,8),(0x84,4),(0x88,8),(0x90,4),(0x34,4),(0x28,4),(0x58,4),(0x40,4),(0x3a,2),(0x60,4),(0xa0,4)]
assert stores==common+player+entity
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary'])
print(f'PASS delta/baseline: 10 C / 13 ASM / {rows} byte rows / 18 delta fields / 10 new cards; static only')

