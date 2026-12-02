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
server,si,srows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
client,ci,crows=module(e['client_support'],'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')

anchors={
0x100335f7:'cmp eax,0xb',0x100335fa:'ja 0x100336c3',0x10033600:'jmp DWORD PTR [eax*4+0x100336c8]',
0x10033692:'cmp BYTE PTR [ecx+0xc4],0x0',0x10033699:'jne 0x100336c3',0x1003369d:'push 0x0',0x1003369f:'call DWORD PTR [eax+0x24]',
0x10033704:'cmp BYTE PTR [ecx+0xc4],0x0',0x1003370b:'jne 0x1003377e',0x1003370e:'lea edi,[ecx+0xdc]',0x10033729:'cmp ecx,0xf',0x1003372c:'jae 0x1003377d',0x1003372f:'push 0xa',0x10033731:'lea eax,[ebp-0x4]',0x10033735:'push DWORD PTR [ebp+0x8]',0x1003375d:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',0x10033764:'rep movs BYTE PTR es:[edi],BYTE PTR ds:[esi]',
0x100337a9:'cmp edx,0x1',0x100337ac:'jb 0x1003384e',0x100337b2:'cmp BYTE PTR [esi+0xc4],al',0x100337b8:'jne 0x1003384e',0x100337bf:'call DWORD PTR ds:0x101b26d4',0x100337dd:'lea ecx,[esi+0xcc]',0x100337e7:'cmp al,BYTE PTR [edx]',0x100337f2:'cmp al,BYTE PTR [edx+0x1]',0x1003380e:'push 0x10144a34',0x10033815:'push 0x10144a44',0x1003381a:'call DWORD PTR ds:0x101b2654',0x10033825:'je 0x1003383d',0x10033831:'push 0x3',0x10033833:'push 0xffffffff',0x1003383d:'push 0x10',0x1003383f:'push 0x1013b108',
0x10033872:'movq QWORD PTR [esi+0xcc],xmm0',0x1003387f:'mov BYTE PTR [esi+0xd4],al',0x10033885:'lea eax,[esi+0xdc]',0x10033898:'push 0x0',0x1003389a:'call DWORD PTR [eax+0x24]',
0x100338c4:'je 0x100339e7',0x100338ca:'mov BYTE PTR [ecx+0xc4],0x0',0x100338d3:'jle 0x100339ee',0x100338dc:'jne 0x1003396c',0x100338f6:'jne 0x10033935',0x100338fd:'push 0x1',0x10033907:'call DWORD PTR [eax+0x24]',0x1003392b:'mov DWORD PTR [eax+0xc8],0x437f0000',0x10033951:'add edx,0xcc',0x1003395c:'mov BYTE PTR [edx],cl',0x10033963:'jne 0x10033957',
0x1003396c:'cmp eax,0x2',0x1003397c:'je 0x100339c8',0x1003398b:'push 0xffffffff',0x1003398d:'mov ecx,DWORD PTR [ecx+0x8]',0x10033995:'lea eax,[esi+0x2c0]',0x1003399b:'push 0x64',0x100339a2:'mov DWORD PTR [esp+0x4],0x0',0x100339aa:'mov DWORD PTR [esp],0x3f800000',0x100339b6:'push 0x3',0x100339c0:'mov eax,DWORD PTR [eax+0x4]',
0x100339d0:'cmp eax,0x3',0x100339e0:'mov BYTE PTR [eax+0xc4],0x1',0x10033a00:'cmp al,0x1',0x10033a02:'jne 0x10033a2c',0x10033a13:'call DWORD PTR [eax+0x24]',0x10033a55:'mov BYTE PTR [edx],cl',0x10033a5c:'jne 0x10033a50',
0x10033a70:'push 0x100338a0',0x10033a75:'push 0x101449a0',0x10033a7a:'call DWORD PTR ds:0x101b2650',0x10033a90:'push DWORD PTR [ecx+0x8]',0x10033a93:'mov ecx,DWORD PTR [ecx+0x4]',0x10033a9b:'ret 0x4',
0x10033ab2:'jbe 0x10033ad7',0x10033abf:'mulsd xmm0,QWORD PTR ds:0x10144a58',0x10033ada:'jbe 0x10033ae9',0x10033adc:'mov DWORD PTR [edi+0xc8],0x0',0x10033af2:'cvttss2si eax,xmm0',0x10033b1c:'mov ecx,0x80',0x10033b23:'cmovl eax,ecx',
0x10033b5d:'push 0x10',0x10033b5f:'lea edx,[edi+0xdc]',0x10033b75:'cmp BYTE PTR [ebp+0x8],0x0',0x10033b79:'je 0x10033bb9',0x10033b7d:'je 0x10033bb2',0x10033bb2:'push 0x10143760',0x10033bbb:'je 0x10033bd3',0x10033bd3:'push 0x10144348',0x10033bd8:'call DWORD PTR ds:0x101b2654',0x10033be3:'push DWORD PTR [ebp+0x8]',
0x100808bf:'jle 0x100808cf',0x100808c1:'mov DWORD PTR ds:0x105440c0,0x1',0x100808cb:'or eax,0xffffffff',0x100808da:'movzx eax,BYTE PTR [eax+ecx*1]',0x1008090a:'movsx eax,BYTE PTR [eax+ecx*1]',0x10080a79:'jg 0x10080a98',0x10080a80:'cmp eax,0xffffffff',0x10080a90:'cmp esi,0x7ff',0x10080aa1:'mov BYTE PTR [esi+0x105440c8],0x0',
0x1010c16f:'cmp DWORD PTR [ebp+0x10],0xa',0x1010c189:'push 0xffffffff',0x1010c196:'mov eax,DWORD PTR [ebp+0xc]',0x1010bbe4:'div DWORD PTR [ebp+0x14]',0x1010bbfa:'add al,0x30',0x1010bc31:'mov BYTE PTR [edx],0x0',0x1010bc40:'jb 0x1010bc34',
}
for a,t in anchors.items():assert ci[a]==t,(hex(a),ci.get(a),t)
def rel(reader,a,target,opcode=0xe8):
 assert reader(a,1)==bytes([opcode]) and a+5+struct.unpack('<i',reader(a+1,4))[0]==target,hex(a)
for a,t in [(0x10033689,0x10033790),(0x10033738,0x1010c169),(0x10033845,0x100fe800),(0x1003388c,0x100fe800),(0x100338a9,0x10080850),(0x100338b1,0x100808b0),(0x10033940,0x10080a60),(0x10033a37,0x10080a60),(0x10033a96,0x100335f0),(0x10033b6d,0x100fe800),(0x10033be6,0x100b34a0),(0x100335b3,0x10033860),(0x1010c191,0x1010bba9)]:rel(client,a,t)
digits=[0x10033607+13*i for i in range(10)]
c=e['client_support'];assert c['action_table']==digits+[0x10033689,0x10033692]
assert list(struct.unpack('<12I',client(0x100336c8,48)))==c['action_table']
for ix,a in enumerate(digits):
 assert client(a,3)==b'\xc7\x45\x08' and struct.unpack('<I',client(a+3,4))[0]==(ix+1)%10
 rel(client,a+8,0x10033700,0xe9)
assert c['panel_vtable'][9]==0x10033b50 and c['action_vtable']==[0x10033a90]
assert struct.unpack('<I',client(0x10144738+0x24,4))[0]==0x10033b50
assert c['fade_rate']==struct.unpack('<d',client(0x10144a58,8))[0]==700.
for doc,reader in [(e,server),(c,client)]:
 for q in doc['literals']:assert reader(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert [q['name']for q in c['api_slots']]==['pfnHookUserMsg','pfnServerCmd','pfnPlaySoundByName','GetLocalPlayer']
assert client(0x101449ac,9)==b'19357185\0'
assert si[0x1001953d]=='cmp eax,0x400' and si[0x10019544]=='push 0x0'
assert si[0x1001960c]=='cmp eax,0x400' and si[0x10019613]=='push 0x1'
for a,t in [(0x1001951c,0x1000aba0),(0x10019535,0x1016b55e),(0x10019547,0x100125e0),(0x10019551,0x100deff0),(0x100195eb,0x1000aba0),(0x10019604,0x1016b55e),(0x10019616,0x100125e0),(0x10019620,0x100deff0)]:rel(server,a,t)
assert len(e['ranges'])==2 and len(c['ranges'])==17 and e['primary']==[]
assert json.loads((P/'notes.json').read_text())=={'functions':[]}
print(f'PASS telephone bridge: 2 server + 17 client ranges / {srows+crows} byte rows; digit mapping, comparison, message, audio and freeze links; 0 new cards; static only')
