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
for q in e['source_c']+e['support_documents']+e['correction_sources']:assert sha(R/q['path'])==q['sha256']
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


assert e['primary']=='10082f60 10082fc0 10083120 10083420 10083440 10083470 100834b0 10083510 100835f0 10018560 100b6520 100b6230'.split()
assert len(e['ranges'])==25 and len(e['source_c'])==23
ins={}
for q in e['ranges']:
 for line in (R/q['path']).read_text().splitlines():
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):
   ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
anchors={
0x10082f92:'push 0x108',0x10082fa8:'mov DWORD PTR [eax],0x101bdfa4',
0x10082fb4:'xor eax,eax',0x10082fb6:'mov DWORD PTR [eax+0x4],esi',
0x100835f0:'jmp 0x10082f60',0x10018592:'push 0x210',0x100185a8:'mov DWORD PTR [eax],0x101a7d98',
0x100185b4:'xor eax,eax',0x100185b6:'mov DWORD PTR [eax+0x4],esi',
0x1008300c:'mov DWORD PTR [ecx+0x248],eax',0x10083053:'call DWORD PTR ds:0x10223054',
0x1008305c:'mov DWORD PTR [ebx+0x18],eax',0x100830a8:'mov DWORD PTR [ebx+0x60],eax',
0x100830f4:'mov DWORD PTR [ebx+0x64],eax',0x10083105:'mov DWORD PTR [edi+0xc],0x0',
0x10083110:'ret 0x4',0x10083420:'mov ecx,DWORD PTR [ecx+0x14]',0x10083429:'call DWORD PTR [eax+0x40]',
0x1008342c:'and eax,0x2',0x1008342f:'or eax,0x8',0x10083433:'mov eax,0x2',
0x10083443:'mov ecx,DWORD PTR [eax+0xb8]',0x1008344b:'je 0x10083462',
0x10083462:'mov eax,0x101be0e0',
0x1008351b:'call DWORD PTR [eax+0x30]',0x10083552:'add eax,0x8',0x10083555:'push eax',0x10083556:'push esi',
0x10083574:'mov DWORD PTR [eax+0x10c],0x2',
0x1008355f:'mov DWORD PTR [ebp-0xc],0x40c00000',0x10083566:'mov DWORD PTR [ebp-0x8],0x40a00000',
0x1008356d:'mov DWORD PTR [ebp-0x4],0x3f800000',0x10083585:'mov DWORD PTR [ebp-0x18],0xc0c00000',
0x10083590:'mov DWORD PTR [ebp-0x14],0xc0a00000',0x10083597:'mov DWORD PTR [ebp-0x10],0x0',
0x100835a6:'mov DWORD PTR [eax+0x160],0x64',0x100835b8:'addss xmm0,DWORD PTR ds:0x101a1390',
0x100835ce:'call DWORD PTR ds:0x10222fb0',0x100835d7:'mov DWORD PTR [esi+0x80],0x10083120',
0x10083487:'mov ecx,DWORD PTR [ebp+0x8]',0x1008348a:'push 0x2',0x1008348c:'push 0x102130c0',
0x1008349e:'ret 0x4',0x100834d9:'mov edx,DWORD PTR [ecx+0x1d0]',0x100834ed:'je 0x100834ff',
0x100834f1:'mov ecx,edi',0x100834ff:'add eax,DWORD PTR [ecx]',0x1008350c:'ret 0x4',
0x1008313c:'je 0x10083401',0x1008314e:'je 0x10083401',
0x10083163:'mov DWORD PTR [ebp-0xa8],eax',0x100831a1:'mov eax,DWORD PTR [ecx+0x24c]',
0x100831b5:'mov edi,DWORD PTR [ecx+0x250]',0x100831af:'je 0x100833e9',0x100831bd:'je 0x100833e9',
0x100831c3:'cmp DWORD PTR [ebx+0x104],0x0',0x100831d0:'cmp BYTE PTR [ebx+0x100],0x0',
0x100831e0:'mov BYTE PTR [ebx+0x100],0x1',0x100831e7:'push DWORD PTR [ecx+0x20c]',
0x100831ed:'lea eax,[ecx+0x50]',0x100831f1:'lea eax,[ecx+0x8]',
0x10083204:'je 0x10083355',0x10083227:'je 0x10083355',0x1008322f:'je 0x10083355',
0x10083244:'lea eax,[ecx-0x1]',0x10083247:'cmp eax,0x7',0x1008324a:'ja 0x10083326',
0x10083250:'lea eax,[edi-0x1]',0x1008325a:'ja 0x10083326',0x100832ba:'ja 0x10083326',
0x10083287:'push DWORD PTR [edi*4+0x102141e8]',0x100832e9:'push DWORD PTR [eax*4+0x10213f14]',
0x10083317:'lea eax,[esi+0x1e0]',0x1008332a:'call DWORD PTR [eax+0x2c]',
0x10083333:'mov DWORD PTR [ebx+0x104],esi',0x10083342:'lea ecx,[eax+0x630]',
0x10083369:'push DWORD PTR [ecx+0x20c]',0x10083378:'push DWORD PTR ds:0x102265f0',
0x10083388:'push 0x2',0x10083390:'push edi',0x100833b9:'push 0x1',
0x100833c1:'push DWORD PTR [ebp-0xac]',0x10083410:'ret 0x10',
0x100b6233:'mov eax,DWORD PTR [eax+0x114]',0x100b6239:'neg eax',0x100b623b:'sbb eax,eax',0x100b623d:'and eax,0x2',
0x100b6548:'call DWORD PTR [eax+0x5c]',0x100b654b:'cmp eax,0x2',0x100b6557:'mov ecx,DWORD PTR [eax+0x1d8]',
0x100b659b:'lea ecx,[edi+0x2350]',0x100b65a8:'mov ecx,edi',0x100b65b2:'or DWORD PTR [edi+0x2500],0x8',
0x100b65c1:'mov ecx,esi',0x100b65c3:'or DWORD PTR [eax+0x1a8],0x80',
0x100b65e0:'mov ecx,esi',0x100b65f3:'mov ecx,esi',0x100b6606:'mov ecx,esi',
0x100b6612:'mov DWORD PTR [eax+0x254],0x0',0x100b661f:'mov DWORD PTR [eax+0x250],0x0',
0x100b662c:'mov DWORD PTR [eax+0x24c],0x0',0x100b6639:'mov DWORD PTR [eax+0x248],0x0',
0x100b6643:'movd xmm0,DWORD PTR [edi+0x235c]',0x100b664e:'cvtdq2ps xmm0,xmm0',0x100b6651:'movss DWORD PTR [eax+0x258],xmm0',
0x100b6659:'movd xmm0,DWORD PTR [edi+0x2360]',0x100b6667:'movss DWORD PTR [eax+0x25c],xmm0',
0x100b666f:'movd xmm0,DWORD PTR [edi+0x2364]',0x100b667d:'movss DWORD PTR [eax+0x260],xmm0',
0x100b6685:'movd xmm0,DWORD PTR [edi+0x2368]',0x100b6693:'movss DWORD PTR [eax+0x264],xmm0',
0x100b66bd:'push DWORD PTR ds:0x102265d0',0x100b66cb:'push 0x1',0x100b66e0:'ret 0x10',
0x100f40be:'mov edi,ecx',0x100f45ce:'je 0x100f45eb',0x100f45d7:'je 0x100f45eb',
0x100f45e0:'je 0x100f45eb',0x100f45e9:'jne 0x100f462e',
0x100f45f9:'mov DWORD PTR [edi+0x235c],eax',0x100f4609:'mov DWORD PTR [edi+0x2360],eax',
0x100f4619:'mov DWORD PTR [edi+0x2364],eax',0x100f4628:'mov DWORD PTR [edi+0x2368],eax',
0x100f4677:'mov DWORD PTR [edi+0x1ea0],0x0',
0x100deffe:'or DWORD PTR [eax+0x1a8],0x1000'
}
for a,t in anchors.items():assert ins[a]==t,(hex(a),ins.get(a),t)
for a,t in [(0x10083479,0x10017f30),(0x10083497,0x10117010),(0x100834bb,0x10018000),(0x100834f4,0x1011adc0),(0x10083504,0x1011adc0),(0x10083557,0x10119fe0),(0x1008359e,0x1011a030),(0x10083169,0x10118460),(0x100831fa,0x10017950),(0x1008320d,0x10018560),(0x1008321d,0x100185c0),(0x10083348,0x10017740),(0x100179c2,0x100167d0),(0x100b65aa,0x100deff0),(0x100b65cf,0x1000eb70),(0x100b65e2,0x1000eb70),(0x100b65f5,0x1000eb70),(0x100b6608,0x1000eb70),(0x100b66ad,0x10117180)]:rel(a,'e8',t)
for a in [0x100f45eb,0x100f45f5,0x100f4605,0x100f4615]:expect(a,'6a09 6a01')
for a in [0x100f45ef,0x100f45ff,0x100f460f,0x100f461f]:expect(a,'ff15b0302210')
for a in [0x10083272,0x1008329c,0x100832ce,0x100832fe]:expect(a,'6a20')
for a in [0x100832ae,0x10083310]:expect(a,'6a30')
for a in [0x100f7317,0x100f74bf]:expect(a,'8188a801000080000000')
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==33
assert [(f['name'],f['offset'],f['type_id'])for f in e['save_tables'][0]['fields']]==[('m_pNoteDocument','0x104',3),('m_bIssuedNote','0x100',12)]
for t in e['vtables']:
 for slot in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(slot['offset'],16),4))[0]==int(slot['target'],16)
for q in e['rtti']:
 assert q['decorated_name']=='.?AV'+q['name']+'@@'
 assert raw(int(q['type_descriptor'],16)+8,len(q['decorated_name'])+1)==q['decorated_name'].encode()+b'\0'
for q in e['messages']:
 assert raw(int(q['size_push'],16),2)==b'\x6a'+bytes([q['size']])
 expect(int(q['name_push'],16),'68'+struct.pack('<I',int(q['name_va'],16)).hex())
 expect(int(q['registration_call'],16),'ff1574302210')
 expect(int(q['id_store'],16),'a3'+struct.pack('<I',int(q['global_address'],16)).hex())
 assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
assert {q['name']:q['size']for q in e['messages']}=={'UserDoc':2,'Padlock':1}
for q in e['credentials']:
 assert struct.unpack('<I',raw(int(q['pointer_va'],16),4))[0]==int(q['string_va'],16)
 assert raw(int(q['string_va'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1
const=(R/'external/hlsdk-portable/common/const.h').read_text(encoding='utf8')
assert re.search(r'#define FL_NOTARGET\s+\(1<<7\)',const) and re.search(r'#define FL_FROZEN\s+\(1<<12\)',const)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==14 and {q['address'][2:]for q in notes}==set(e['primary'])|{'100f6ca0','10117180'}
old=json.loads((R/e['corrections']['superseded_notes_path']).read_text(encoding='utf8'))['functions']
for prior in old:
 key=prior['module']+':'+prior['address']
 if key not in e['corrections']['keys']:continue
 new=next(q for q in notes if q['address']==prior['address'])
 assert set(prior['evidence_paths'])<=set(new['evidence_paths'])
 assert new['details_ru'][1:]==[t.replace('FL_FROZEN','FL_NOTARGET')for t in prior['details_ru']]
 assert 'Уточнение pass103:' in new['details_ru'][0]
print(f'PASS 23 C / 25 ASM / {rows} byte rows / {fields} fields / 12 new cards + 2 explicit flag corrections; static only')
