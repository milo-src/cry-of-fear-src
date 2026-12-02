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
assert e['primary']=='100186e0 10018d60'.split() and not e['target_executed']
assert len(e['source_c'])==12 and len(e['ranges'])==14
cmd=next(q for q in e['source_c'] if q['entry']=='0x10018d60')
assert 'NOT claimed fully reviewed' in cmd['coverage']
assert [(q['start'],q['end_exclusive']) for q in e['ranges'] if q['entry']=='0x10018d60']==[('0x1001af3f','0x1001b6b9'),('0x1001cc40','0x1001cc51')]
for a,x in [(0x101a1ee0,10.),(0x101a9730,300.),(0x101a1f1c,100.)]:assert struct.unpack('<f',raw(a,4))[0]==x
for a,x in [(0x101a7be8,0x1003ee20),(0x101a4ea8,0x1000d5f0)]:assert struct.unpack('<I',raw(a,4))[0]==x
assert raw(0x101dadec,8)==b'WpnInfo\0'
anchors={
0x1001870b:'mov eax,DWORD PTR [ecx+0x7c]',0x10018710:'jne 0x10018739',0x10018712:'push 0x200',0x10018718:'call DWORD PTR ds:0x10223044',0x10018726:'je 0x10018734',0x10018728:'mov DWORD PTR [eax],0x101a7bbc',0x1001872e:'mov DWORD PTR [eax+0x4],esi',0x10018734:'xor eax,eax',0x10018736:'mov DWORD PTR [eax+0x4],esi',0x1001873b:'ret',
0x1001af3f:'push 0x101a8aac',0x1001af4f:'je 0x1001b6b9',0x1001af62:'je 0x1001cc40',0x1001af68:'mov eax,DWORD PTR [esi+0x252c]',0x1001af76:'cmp DWORD PTR [eax+0x168],0xd',0x1001af92:'je 0x1001b2cd',
0x1001b017:'call DWORD PTR [eax+0x100]',0x1001b025:'lea ecx,[ebp-0x124]',0x1001b047:'push ecx',0x1001b07f:'push DWORD PTR [eax+0x20c]',0x1001b085:'lea eax,[ebp-0xa8]',0x1001b08b:'push 0x0',0x1001b08d:'push eax',0x1001b090:'push ecx',0x1001b093:'call DWORD PTR [eax+0x100]',0x1001b099:'push eax',0x1001b0ac:'lea eax,[ebp-0x110]',0x1001b0b3:'push 0x101a8ab8',0x1001b0bf:'add esp,0x24',0x1001b0c4:'je 0x1001b2cd',
0x1001b0e9:'mov ecx,DWORD PTR [eax+0x248]',0x1001b0f1:'jle 0x1001b147',0x1001b0f6:'mov DWORD PTR [eax+0x248],ecx',0x1001b101:'cmp DWORD PTR [ecx+0x248],0x1',0x1001b108:'sete al',0x1001b10b:'mov DWORD PTR [ecx+0x114],eax',0x1001b11b:'mov DWORD PTR [ecx+0x1b8],eax',0x1001b126:'mov DWORD PTR [eax+0x19c],0x0',0x1001b132:'call DWORD PTR [eax+0x2c]',0x1001b13b:'mov eax,DWORD PTR [eax+0x208]',0x1001b141:'mov DWORD PTR [ecx+0x208],eax',
0x1001b147:'cmp BYTE PTR [esi+0x21ea],0x0',0x1001b14e:'jne 0x1001b15d',0x1001b156:'dec DWORD PTR [esi+eax*4+0x2540]',0x1001b16b:'jge 0x1001b178',0x1001b16d:'mov DWORD PTR [esi+eax*4+0x2540],0x0',0x1001b183:'push DWORD PTR ds:0x102265b8',0x1001b189:'push 0x1',0x1001b19d:'imul eax,DWORD PTR [edi+0x168],0x2c',0x1001b1a4:'push DWORD PTR [eax+0x102318a4]',0x1001b1dd:'mov DWORD PTR [edi+0x120],eax',0x1001b1e6:'and DWORD PTR [esi+0x5d0],0xffffffef',
0x1001b1fe:'cmp DWORD PTR [eax+0x248],0x1',0x1001b207:'push 0x1',0x1001b209:'push 0x0',0x1001b20b:'call DWORD PTR ds:0x102230b0',0x1001b224:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1001b22c:'mov DWORD PTR [esp],0x3f800000',0x1001b235:'je 0x1001b23e',0x1001b237:'push 0x101a8ae8',0x1001b23e:'push 0x101a8b0c',0x1001b243:'push 0x0',
0x1001b2cd:'mov eax,DWORD PTR [esi+0x252c]',0x1001b2db:'cmp DWORD PTR [eax+0x168],0xf',0x1001b2e8:'cmp DWORD PTR [esi+0x1e74],0xd',0x1001b2ef:'jne 0x1001cc40',0x1001b2f5:'push 0xd',0x1001b302:'je 0x1001cc40',0x1001b308:'push 0x1',0x1001b316:'push 0x2',0x1001b324:'push 0x3',
0x1001b3b1:'call DWORD PTR [eax+0x100]',0x1001b3bf:'lea ecx,[ebp-0xec]',0x1001b41f:'lea eax,[ebp-0xb4]',0x1001b425:'push 0x0',0x1001b42d:'call DWORD PTR [eax+0x100]',0x1001b433:'push eax',0x1001b446:'lea eax,[ebp-0xd8]',0x1001b44d:'push 0x101a8ab8',0x1001b45e:'je 0x1001cc40',
0x1001b48b:'jle 0x1001b4e1',0x1001b4c0:'mov DWORD PTR [eax+0x19c],0x0',0x1001b4cc:'call DWORD PTR [eax+0x2c]',0x1001b4d5:'mov eax,DWORD PTR [eax+0x208]',0x1001b4db:'mov DWORD PTR [ecx+0x208],eax',0x1001b4e1:'cmp BYTE PTR [esi+0x21ea],0x0',0x1001b4f0:'dec DWORD PTR [esi+eax*4+0x2540]',0x1001b507:'mov DWORD PTR [esi+eax*4+0x2540],0x0',0x1001b51d:'push DWORD PTR ds:0x102265b8',0x1001b577:'mov DWORD PTR [edi+0x120],eax',0x1001b57d:'mov BYTE PTR [edi+0x1f9],0x1',0x1001b587:'and DWORD PTR [esi+0x5d0],0xffffffef',0x1001b5f2:'cmp DWORD PTR [eax+0x248],0x2',0x1001b614:'push 0x101a8b30',0x1001b6b8:'ret',0x1001cc50:'ret',
0x10017989:'mov DWORD PTR [ecx+0x19c],eax',0x100179ca:'mov eax,esi',0x1000d5f6:'mov eax,DWORD PTR [ebp+0x8]',0x1000d601:'addss xmm0,DWORD PTR [ecx+0x8]',0x1000d612:'addss xmm0,DWORD PTR [ecx+0xc]',0x1000d624:'addss xmm0,DWORD PTR [ecx+0x10]',0x1000d62f:'ret 0x4',0x10119320:'jmp DWORD PTR ds:0x10222f94',
0x1001e993:'push 0x64',0x1001e995:'push 0x20',0x1001e99a:'mov DWORD PTR [esp+0x4],0x0',0x1001e9a2:'mov DWORD PTR [esp],0x0',0x100e654d:'push 0x4',0x100e654f:'push 0x101dadec',0x100e6559:'call DWORD PTR ds:0x10223074',0x100e6566:'mov ds:0x102265b8,eax',
}
for a,t in anchors.items():at(a,t)
calls=[(0x1001af45,0x1000aba0),(0x1001af56,0x100125e0),(0x1001af86,0x100186e0),(0x1001afd8,0x10119320),(0x1001b09a,0x1011a800),(0x1001b0b8,0x10017950),(0x1001b0d1,0x10119320),(0x1001b0de,0x10119fe0),(0x1001b1f3,0x1001e990),(0x1001b246,0x100fc9f0),(0x1001b2f9,0x100e0310),(0x1001b311,0x1016b55e),(0x1001b31f,0x1016b55e),(0x1001b32d,0x1016b55e),(0x1001b372,0x10119320),(0x1001b434,0x1011a800),(0x1001b452,0x10017950),(0x1001b46b,0x10119320),(0x1001b478,0x10119fe0),(0x1001b594,0x1001e990),(0x1001b5e7,0x100fc9f0),(0x1001b621,0x100fc9f0),(0x1001b6b0,0x1013dbb3)]
for a,d in calls+[(0x100179c2,0x100167d0),(0x1001e9b2,0x100fc9f0)]:rel(a,d)
body={a:t for a,t in ins.items()if 0x1001af3f<=a<0x1001b6b9}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert [(a,t)for a,t in body.items()if t=='call DWORD PTR ds:0x10223094']==[(a,'call DWORD PTR ds:0x10223094')for a in [0x1001b30a,0x1001b318,0x1001b326]]
for lo,hi in [(0x1001b178,0x1001b1c9),(0x1001b512,0x1001b563)]:
 seq=[t for a,t in ins.items()if lo<=a<hi and t.startswith('call')]
 assert seq==['call DWORD PTR ds:'+hex(x)for x in [0x10223000,0x10223008,0x10223008,0x10223010,0x10223004]]
# Two duplicated velocity blocks have exactly the same instruction stream, including float ordering.
vel=[t for a,t in ins.items()if 0x1001b24e<=a<0x1001b2cd]
assert vel==[t for a,t in ins.items()if 0x1001b629<=a<0x1001b6a8]
assert [t for t in vel if t.startswith(('mulss','addss'))]==[
 'mulss xmm4,xmm5','mulss xmm0,xmm6','addss xmm4,DWORD PTR [eax+0x20]',
 'mulss xmm1,xmm5','mulss xmm2,xmm6','addss xmm1,DWORD PTR [eax+0x24]',
 'addss xmm4,xmm0','mulss xmm0,xmm5','mulss xmm3,xmm6','addss xmm0,DWORD PTR [eax+0x28]',
 'addss xmm1,xmm2','addss xmm0,xmm3']
assert not any(x in t for t in body.values()for x in ['+0x308]','+0x1f8]','+0x1fa]','+0x1cc]','+0x1d0]'])
assert not any('0x1f9' in t for a,t in body.items()if a<0x1001b2cd)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==2 and {q['address'][2:]for q in notes}==set(e['primary'])
archive=(P/'prior-review.txt').read_text(encoding='utf8');assert archive.startswith('[REVIEW server:0x10018d60]\n')
refined=next(q for q in notes if q['address']=='0x10018d60');assert refined['subsystem']=='commands'
assert set(re.findall(r'^  Основание: (.+)$',archive,re.M))<=set(refined['evidence_paths'])
print(f'PASS flare world throw: 12 C / 14 ASM / {rows} byte rows; 1 new factory + partial ClientCommand refinement; two launch paths, hidden Vector ABI, owner, ammo, WpnInfo and float order')
