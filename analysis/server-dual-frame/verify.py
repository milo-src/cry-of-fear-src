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
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['primary']=='10038fc0 10038f40 10038f10 100deec0 10034480 10035800 1002f180'.split()
for off,dst in [(0x158,0x10032e70),(0x1a4,0x10034480),(0x1a8,0x10035800)]:
 assert struct.unpack('<I',raw(0x101ad704+off,4))[0]==dst
assert e['exports']==[]
for q in e['dispatch_tables']:
 for row in q['rows']:
  ix=raw(int(q['remap'],16)+row['id']-1,1)[0]
  target=struct.unpack('<I',raw(int(q['jumps'],16)+4*ix,4))[0]
  assert row['index']==ix and int(row['target'],16)==target

# Native route tables include two different no-op indices (3 and 11).
route_ids={1:0x10031ca0,2:0x100338b0,3:0x10032330,6:0x10035f40,7:0x10033c90,12:0x10033a40,13:0x10031ab0,16:0x10030e90,19:0x10035df0,21:0x10035050}
for start,slot,mode,table,remap in [(0x10034480,0x204,1,0x100344ec,0x1003451c),(0x10035800,0x200,0,0x1003586c,0x1003589c)]:
 at(start,f'mov eax,DWORD PTR [ecx+{hex(slot)}]');at(start+6,'dec eax');at(start+7,'cmp eax,0x14');at(start+10,'ja '+hex(start+0x69))
 at(start+12,f'movzx eax,BYTE PTR [eax+{hex(remap)}]');at(start+19,f'jmp DWORD PTR [eax*4+{hex(table)}]')
 for weapon_id in range(1,22):
  ix=raw(remap+weapon_id-1,1)[0];assert ix<12
  target=struct.unpack('<I',raw(table+4*ix,4))[0]
  if weapon_id in route_ids:
   at(target,f'push {hex(mode)}');rel(target+2,route_ids[weapon_id]);at(target+7,'ret')
  else:assert target==start+0x69;at(target,'ret')
 body={a:t for a,t in ins.items()if start<=a<start+0x6a}
 assert len([t for t in body.values()if t.startswith('call ')])==10
 assert len([t for t in body.values()if t=='ret'])==10
def normalized_route(start,slot,mode,table,remap):
 result=[]
 for a,t in ins.items():
  if not start<=a<start+0x6a:continue
  t=t.replace(f'[ecx+{hex(slot)}]','[ecx+HAND_ID]').replace(hex(table),'JUMPS').replace(hex(remap),'REMAP')
  if t==f'push {hex(mode)}':t='push MODE'
  if t.startswith('ja '):t='ja END'
  result.append((a-start,t))
 return result
assert normalized_route(0x10034480,0x204,1,0x100344ec,0x1003451c)==normalized_route(0x10035800,0x200,0,0x1003586c,0x1003589c)

# All deferred targets and event/idle gates are backed by raw table entries.
expected_dispatch=[0x1003902d,0x1003903d,0x1003904d,0x1003905d,0x1003906d,0x1003907d,0x1003908d,0x1003909d,0x100390ef,0x10039135,0x10039142]
assert list(struct.unpack('<11I',raw(0x1003937c,44)))==expected_dispatch
for entry,dst in [(0x1003902d,0x100e7af0),(0x1003903d,0x100e87d0),(0x1003904d,0x100e80b0),(0x1003905d,0x100e8440),(0x1003906d,0x100e77c0),(0x1003907d,0x100e7140),(0x1003908d,0x100e7490),(0x10039135,0x100e6e90)]:
 at(entry,'mov ecx,DWORD PTR [esi+0xe8]');rel(entry+6,dst);at(entry+11,'jmp 0x10039175')
idle_groups={0x1003934c:[1,6,10,12,13,14,16],0x1003929b:[2],0x100392fc:[3,7],0x10039323:[19],0x10039373:[4,5,8,9,11,15,17,18]}
for target,ids in idle_groups.items():
 for weapon_id in ids:
  index=raw(0x100393bc+weapon_id-1,1)[0]
  assert struct.unpack('<I',raw(0x100393a8+index*4,4))[0]==target

anchors={
0x10038fca:'mov DWORD PTR [esi+0xe8],edi',0x10038fd2:'je 0x10038ff8',0x10038fdc:'je 0x10038ff8',0x10038fde:'cmp DWORD PTR [eax+0x168],0xf',0x10038fe5:'je 0x10038ff8',0x10038fe7:'cmp DWORD PTR [esi+0x128],0x0',0x10038fee:'je 0x10038ff8',0x10038ff0:'push 0x0',0x10038ff2:'push edi',
0x10038ff8:'mov ecx,DWORD PTR [esi+0x118]',0x10039000:'jle 0x1003917f',0x1003900f:'comiss xmm0,DWORD PTR [esi+0x11c]',0x10039016:'jbe 0x1003917f',0x1003901c:'dec ecx',0x1003901d:'cmp ecx,0xa',0x10039020:'ja 0x10039175',0x10039026:'jmp DWORD PTR [ecx*4+0x1003937c]',
0x100390a3:'cmp DWORD PTR [eax+0x1f14],0x0',0x100390aa:'jne 0x100390e0',0x100390b2:'test cl,0x1',0x100390b5:'jne 0x100390c6',0x100390b7:'or ecx,0x1',0x100390ba:'mov DWORD PTR [eax+0x5d0],ecx',0x100390c0:'mov eax,DWORD PTR [esi+0xe8]',0x100390cc:'test cl,0x2',0x100390cf:'je 0x100390e0',0x100390d1:'and ecx,0xfffffffd',0x100390d4:'mov DWORD PTR [eax+0x5d0],ecx',0x100390da:'mov eax,DWORD PTR [esi+0xe8]',0x100390e0:'mov DWORD PTR [eax+0x1e98],0x1',
0x100390fb:'test cl,0x1',0x100390fe:'je 0x1003910f',0x10039100:'and ecx,0xfffffffe',0x10039103:'mov DWORD PTR [eax+0x5d0],ecx',0x10039109:'mov eax,DWORD PTR [esi+0xe8]',0x10039115:'test cl,0x2',0x10039118:'je 0x10039129',0x1003911a:'and ecx,0xfffffffd',0x1003911d:'mov DWORD PTR [eax+0x5d0],ecx',0x10039123:'mov eax,DWORD PTR [esi+0xe8]',0x10039129:'mov DWORD PTR [eax+0x1e98],0x0',
0x1003914a:'je 0x10039175',0x10039154:'je 0x10039175',0x10039156:'cmp DWORD PTR [eax+0x168],0xf',0x1003915d:'jne 0x10039175',0x1003915f:'push DWORD PTR [eax+0x4]',0x1003916c:'je 0x10039175',0x10039175:'mov DWORD PTR [esi+0x118],0x0',
0x1003917f:'cmp BYTE PTR [esi+0x10c],0x0',0x10039186:'je 0x10039240',0x1003918c:'mov eax,DWORD PTR [edi+0x4]',0x1003918f:'test BYTE PTR [eax+0x184],0x1',0x10039196:'je 0x100391b7',0x10039198:'cmp DWORD PTR [esi+0x110],0x0',0x1003919f:'jne 0x100391b7',0x100391a9:'call DWORD PTR [eax+0xbc]',0x100391b1:'jne 0x10039240',0x100391bd:'mov BYTE PTR [esi+0x10c],0x0',0x100391c6:'je 0x100391ff',
0x100391cd:'push 0x64',0x100391cf:'push 0x20',0x100391dc:'mov DWORD PTR [esp+0x4],0x0',0x100391e4:'mov DWORD PTR [esp],0x0',0x100391ec:'mov eax,DWORD PTR [edi+0x4]',0x100391ef:'push 0x0',0x100391ff:'mov ecx,DWORD PTR [esi+0x108]',0x10039207:'je 0x10039240',0x1003920e:'push 0x64',0x10039210:'push 0x0',0x1003921d:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x10039225:'mov DWORD PTR [esp],0x3f800000',0x1003922d:'mov eax,DWORD PTR [edi+0x4]',0x10039230:'push 0x0',
0x10039240:'cmp DWORD PTR [esi+0x110],0x0',0x10039247:'jne 0x10039373',0x10039256:'comiss xmm0,DWORD PTR [esi+0xf0]',0x1003925d:'jbe 0x10039373',0x10039263:'comiss xmm0,DWORD PTR [esi+0xfc]',0x1003926a:'jbe 0x10039373',0x10039270:'comiss xmm0,DWORD PTR [esi+0x100]',0x10039277:'jbe 0x10039373',0x10039283:'dec eax',0x10039284:'cmp eax,0x12',0x10039287:'ja 0x10039373',0x1003928d:'movzx eax,BYTE PTR [eax+0x100393bc]',0x10039294:'jmp DWORD PTR [eax*4+0x100393a8]',
0x100392a1:'cmp DWORD PTR [eax+0x1e98],0x0',0x100392a8:'jne 0x100392d7',0x100392aa:'push DWORD PTR [esi+0x12c]',0x100392bd:'movss xmm0,DWORD PTR [esi+0x120]',0x100392c5:'addss xmm0,DWORD PTR [eax]',0x100392c9:'mov eax,DWORD PTR [esi+0xe8]',0x100392cf:'movss DWORD PTR [esi+0xf0],xmm0',0x100392d7:'cmp DWORD PTR [eax+0x1e98],0x1',0x100392de:'jne 0x10039373',0x100392e4:'push DWORD PTR [esi+0x130]',0x100392f2:'movss xmm0,DWORD PTR [esi+0x124]',
0x10039304:'cmp DWORD PTR [eax+0x5dc],0x0',0x1003930b:'je 0x10039311',0x1003930d:'push 0x0',0x1003930f:'jmp 0x10039354',0x10039311:'push 0x1',0x10039319:'movss xmm0,DWORD PTR [esi+0x124]',0x10039323:'push 0x0',0x10039337:'addss xmm0,DWORD PTR ds:0x101a1390',0x1003933f:'movss DWORD PTR [esi+0xf0],xmm0',0x10039349:'ret 0x4',0x1003934c:'push DWORD PTR [esi+0x12c]',0x1003935a:'movss xmm0,DWORD PTR [esi+0x120]',0x10039367:'addss xmm0,DWORD PTR [eax]',0x1003936b:'movss DWORD PTR [esi+0xf0],xmm0',0x10039376:'ret 0x4',
0x10038f13:'mov ecx,DWORD PTR [ebp+0x8]',0x10038f18:'je 0x10038f29',0x10038f1a:'mov eax,DWORD PTR [ebp+0xc]',0x10038f1e:'mov DWORD PTR [ecx+0x418],eax',0x10038f2a:'ret 0x8',0x10038f45:'mov ecx,DWORD PTR [ebp+0x8]',0x10038f4a:'je 0x10038f5b',0x10038f50:'mov DWORD PTR [edx+0x128],eax',0x10038f5c:'ret 0x8',
0x100deec6:'push DWORD PTR [eax+0x20c]',0x100deecc:'push 0x0',0x100deece:'push DWORD PTR ds:0x10226610',0x100deed4:'push 0x1',0x100deed6:'call DWORD PTR ds:0x10223000',0x100deedc:'push DWORD PTR [ebp+0x8]',0x100deedf:'call DWORD PTR ds:0x10223008',0x100deee8:'call DWORD PTR ds:0x10223004',0x100deeef:'ret 0x4',
0x100e66b1:'push 0x1',0x100e66b3:'push 0x101daeb4',0x100e66b8:'call DWORD PTR ds:0x10223074',0x100e66c5:'mov ds:0x10226610,eax',
0x1002f18e:'call DWORD PTR ds:0x10222f9c',0x1002f196:'je 0x1002f19e',0x1002f198:'lea esi,[eax+0x80]',0x1002f1a1:'mov ecx,DWORD PTR [esi+0x20c]',0x1002f1a9:'je 0x1002f1b2',0x1002f1ab:'mov eax,DWORD PTR [ecx+0x7c]',0x1002f1b0:'jne 0x1002f1d9',0x1002f1b2:'push 0x220',0x1002f1b8:'call DWORD PTR ds:0x10223044',0x1002f1c6:'je 0x1002f1d4',0x1002f1c8:'mov DWORD PTR [eax],0x101ad704',0x1002f1ce:'mov DWORD PTR [eax+0x4],esi',0x1002f1d4:'xor eax,eax',0x1002f1d6:'mov DWORD PTR [eax+0x4],esi',0x1002f1db:'ret',
}
for a,t in anchors.items():at(a,t)
assert raw(0x101daeb4,len(b'DualAnim\0'))==b'DualAnim\0'
assert struct.unpack('<f',raw(0x101a1390,4))[0]==1.
calls=[(0x10038ff3,0x10038f40),(0x10039033,0x100e7af0),(0x10039043,0x100e87d0),(0x10039053,0x100e80b0),(0x10039063,0x100e8440),(0x10039073,0x100e77c0),(0x10039083,0x100e7140),(0x10039093,0x100e7490),(0x1003913b,0x100e6e90),(0x10039162,0x1002f180),(0x10039170,0x10036620),(0x100391f7,0x100fc9f0),(0x10039238,0x100fc9f0),(0x100392b3,0x10038f10),(0x100392ed,0x10038f10),(0x10039314,0x10038f10),(0x10039328,0x10038f10),(0x10039355,0x10038f10)]
for a,d in calls+[(0x10038f24,0x100deec0),(0x10038f56,0x100f2e10)]:rel(a,d)
body={a:t for a,t in ins.items()if 0x10038fc0<=a<0x10039379}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert [a for a,t in body.items()if t=='ret 0x4']==[0x10039349,0x10039376]
assert not any('0x21f0'in t for t in body.values())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==7 and {q['address'][2:]for q in notes}==set(e['primary'])
assert all(q['confidence']=='high'for q in notes)
print(f'PASS Dual frame: 9 C / 9 ASM / {rows} byte rows; 7 new cards; complete frame, both routes/tables, messages, helpers and factory')
