from pathlib import Path
import hashlib,json,re,struct
from layout import result as layout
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
server,si,srows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
client,ci,crows=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
assert si[0x10012313]=='mov DWORD PTR [eax+0x160],0xa2' and si[0x1001231d]=='ret 0x10'
anchors={
0x1007c5db:'push 0x1007c9f0',0x1007c5e0:'push 0x10150300',0x1007c5ea:'call DWORD PTR ds:0x101b2650',
0x1007c9f4:'push DWORD PTR [ebp+0xc]',0x1007c9f7:'push DWORD PTR [ebp+0x10]',0x1007ca15:'movss DWORD PTR ds:0x105436dc,xmm0',0x1007ca29:'movss DWORD PTR ds:0x105436e0,xmm0',0x1007ca4d:'movss DWORD PTR ds:0x105436e4,xmm0',
0x1007ca60:'movss DWORD PTR ds:0x105436f0,xmm1',0x1007ca70:'movss DWORD PTR ds:0x105436e8,xmm0',0x1007ca83:'movss DWORD PTR ds:0x105436ec,xmm0',0x1007ca8b:'movss DWORD PTR ds:0x105436f4,xmm1',
0x1007ca93:'cmp esi,0xffffffff',0x1007ca98:'xor eax,eax',0x1007ca9a:'jmp 0x1007cab0',0x1007ca9d:'mov DWORD PTR ds:0x105436f8,0x0',0x1007caa7:'call DWORD PTR ds:0x101b26dc',0x1007cab8:'mov ds:0x105436d8,eax',0x1007cabd:'mov eax,0x1',0x1007cac2:'movss DWORD PTR ds:0x1018d210,xmm0',
0x100afc12:'je 0x100afd93',0x100afc18:'mov eax,DWORD PTR [eax+0xb48]',0x100afc25:'mov eax,DWORD PTR [eax+0xb4c]',0x100afc33:'mov eax,DWORD PTR [eax+0xb50]',0x100afc39:'mov DWORD PTR [esi+0x8],eax',0x100afc3c:'cmp DWORD PTR ds:0x105436f8,0x0',0x100afc43:'jne 0x100afd93',
0x100afc49:'movss xmm0,DWORD PTR [esi+0xc]',0x100afc5f:'movss xmm0,DWORD PTR [esi+0x10]',0x100afc6f:'movss xmm0,DWORD PTR [esi+0x14]',0x100afc7b:'call DWORD PTR ds:0x101b2668',0x100afc81:'mov eax,ds:0x105436d8',
0x100afc8c:'movss xmm2,DWORD PTR ds:0x1014dea0',0x100afcf1:'movss xmm0,DWORD PTR ds:0x1014a310',0x100afcad:'push 0xffffffff',0x100afcb3:'push 0x1',0x100afcb9:'push 0x0',0x100afd41:'call DWORD PTR ds:0x101b26f4',
0x100afd4a:'mov eax,DWORD PTR [eax+0x30]',0x100afd4f:'je 0x100afd93',0x100afd58:'call DWORD PTR ds:0x101b26dc',0x100afd63:'je 0x100afd93',0x100afd65:'cmp WORD PTR [eax+0x2ea],0x4',0x100afd6f:'cmp DWORD PTR [eax+0x304],0xa2',
0x100afd7b:'push 0x1015a4c0',0x100afd80:'call DWORD PTR ds:0x101b2654',0x100afd89:'mov DWORD PTR ds:0x105436f8,0x1',
0x10012d38:'js 0x10012d56',0x10012d3a:'mov edx,DWORD PTR ds:0x101ad6e8',0x10012d40:'cmp ecx,DWORD PTR [edx+0x24c]',0x10012d46:'jg 0x10012d56',0x10012d48:'add ecx,0x3',0x10012d4b:'imul eax,ecx,0xe0',0x10012d51:'mov eax,DWORD PTR [eax+edx*1]',0x10012d56:'or eax,0xffffffff',
0x1007b959:'je 0x1007ba16',0x1007b9d8:'mov DWORD PTR ds:0x10559508,0x42700000',0x1007b9ea:'mov DWORD PTR ds:0x10559508,0xc2700000',0x1007b9f7:'mulss xmm0,DWORD PTR ds:0x1013e428',0x1007ba03:'movss DWORD PTR [ebp-0x20],xmm1',0x1007ba08:'movss DWORD PTR [ebp-0x1c],xmm0',0x1007ba0d:'call DWORD PTR ds:0x101b2694',
0x100789e3:'cmp DWORD PTR ds:0x105436d8,0x0',0x100789ec:'push 0x1014f824',0x100789f1:'call DWORD PTR ds:0x101b2654',0x10078cc1:'cmp DWORD PTR ds:0x105436d8,0x0',0x10078cca:'push 0x1014f824',0x10078ccf:'call DWORD PTR ds:0x101b2654',0x10079a12:'cmp DWORD PTR ds:0x105436d8,0x0',0x10079a1b:'push 0x1014f824',0x10079a20:'call DWORD PTR ds:0x101b2654',
}
for a,t in anchors.items():assert ci[a]==t,(hex(a),ci.get(a),t)
for a,t in [(0x1007c9fa,0x10080850),(0x1007ca02,0x10080a10),(0x1007ca09,0x10080a10),(0x1007ca1d,0x10080a10),(0x1007ca31,0x10080a10),(0x100afd52,0x10012d30)]:
 assert client(a,1)==b'\xe8' and a+5+struct.unpack('<i',client(a+1,4))[0]==t
c=e['client_support']
assert len(e['ranges'])==1 and len(c['ranges'])==8
assert [q['value']for q in c['float_literals']]==[4096.,128.,20.,30.,60.,-60.,-1.]
for q in c['float_literals']:assert struct.unpack('<f',client(int(q['address'],16),4))[0]==q['value']
for q in c['literals']:assert client(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert [q['name']for q in c['api_slots']]==['pfnHookUserMsg','pfnServerCmd','pfnAngleVectors','SetViewAngles','GetEntityByIndex','PM_TraceLine']
assert e['sdk_layout']==layout and e['primary']==[]
assert json.loads((P/'notes.json').read_text())=={'functions':[]}
print(f'PASS 1 server + 8 client ranges / {srows+crows} byte rows; target condition, latch, wire and cancel links; 0 new cards; static only')
