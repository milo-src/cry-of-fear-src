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
assert e['primary']==[] and len(e['source_c'])==len(e['ranges'])==2
scope=e['partial_review'][0];assert(scope['entry'],scope['start'],scope['end_exclusive'])==('0x100ead70','0x100edf36','0x100ee068')
q=next(q for q in e['ranges']if q['entry']=='0x100ead70');assert(q['start'],q['end_exclusive'])==(scope['start'],scope['end_exclusive'])
assert struct.unpack('<f',raw(0x101a22c0,4))[0]==255.0 and struct.unpack('<f',raw(0x101a1370,4))[0]==0.0
assert raw(0x101a9ae4,14)==b'weapon_action\0'
anchors={0x100edf36:'cmp BYTE PTR ds:0x10226477,0x0',0x100edf3d:'movss xmm0,DWORD PTR [edx+0x150]',0x100edf45:'je 0x100edf70',0x100edf47:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x100edf4f:'test ah,0x44',0x100edf52:'jnp 0x100edf5e',0x100edf54:'mov DWORD PTR [edx+0x150],0x0',0x100edf65:'test al,al',0x100edf67:'jne 0x100edfb4',0x100edf69:'mov ds:0x10226477,al',0x100edf70:'ucomiss xmm0,DWORD PTR ds:0x101a22c0',0x100edf78:'test ah,0x44',0x100edf7b:'jnp 0x100edf87',0x100edf7d:'mov DWORD PTR [edx+0x150],0x437f0000',0x100edf8e:'test al,al',0x100edf90:'je 0x100edfb4',0x100edf92:'mov ecx,DWORD PTR [edi+0x252c]',0x100edf9c:'cmp BYTE PTR [ecx+0x178],0x0',0x100edfa7:'call DWORD PTR [eax+0x130]',0x100edfad:'mov BYTE PTR ds:0x10226477,0x1',
0x100edfb4:'cmp BYTE PTR [edi+0x1ef9],0x0',0x100edfbb:'je 0x100ee068',0x100edfca:'comiss xmm0,DWORD PTR [edi+0x308]',0x100edfd1:'jbe 0x100ee068',0x100edfd7:'mov esi,DWORD PTR [edi+0x2538]',0x100edfdd:'mov eax,DWORD PTR [edi+0x252c]',0x100edfe3:'mov DWORD PTR [edi+0x2534],eax',0x100edfe9:'mov DWORD PTR [edi+0x252c],esi',0x100edfef:'test esi,esi',0x100edff1:'je 0x100ee061',0x100edffa:'mov edx,0x101a9ae4',0x100edfff:'mov ecx,DWORD PTR [eax+0x20c]',0x100ee005:'lea eax,[ecx+0x80]',0x100ee00f:'and ecx,eax',0x100ee016:'mov ecx,DWORD PTR [ecx]',0x100ee018:'add ecx,DWORD PTR [eax+0x98]',0x100ee020:'mov al,BYTE PTR [ecx]',0x100ee022:'cmp al,BYTE PTR [edx]',0x100ee02d:'cmp al,BYTE PTR [edx+0x1]',0x100ee047:'je 0x100ee061',0x100ee04d:'call DWORD PTR [eax+0x144]',0x100ee053:'mov ecx,DWORD PTR [edi+0x252c]',0x100ee05b:'call DWORD PTR [eax+0x150]',0x100ee061:'mov BYTE PTR [edi+0x1ef9],0x0',
0x100e4e03:'lea ecx,[esi+0x2348]',0x100e4e12:'lea ecx,[esi+0x388]',0x100e4e21:'cmp DWORD PTR [esi+0x2038],0x0',0x100e4e33:'call DWORD PTR ds:0x10223064',0x100e4e3c:'cmp DWORD PTR [esi+0x2038],eax',0x100e4e44:'mov al,0x1',0x100e4e48:'xor al,al'}
for a,t in anchors.items():at(a,t)
for a,d in [(0x100edf60,0x100e4e00),(0x100edf89,0x100e4e00),(0x100e4e09,0x10017780),(0x100e4e18,0x10017780)]:rel(a,d)
body={a:t for a,t in ins.items()if 0x100edfb4<=a<0x100ee068}
assert [t for t in body.values()if t.startswith('call')]==['call DWORD PTR [eax+0x144]','call DWORD PTR [eax+0x150]']
assert not any(t.startswith('mov DWORD PTR [edi+0x2538]')for t in body.values())
assert json.loads((P/'notes.json').read_text())=={'functions':[]}
print(f'PASS scoped PostThink supplement: 2 C / 2 ASM / {rows} byte rows; camera AL gate/global producer and pending swap/Deploy consumer, strict timer, exact classname bypass, zero new REVIEW claims')
