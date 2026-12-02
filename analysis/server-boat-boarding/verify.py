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
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode('cp1251')

assert e['primary']=='10022690 10022750 10022980 10022b20 10023130'.split()
assert not e['target_executed'] and len(e['source_c'])==19 and len(e['ranges'])==20
expected={}
def spec(s):
 for line in s.strip().splitlines():
  a,t=line.split(' ',1);expected[int(a,16)]=t
spec('''
10022697 mov esi,DWORD PTR [ebp+0x8]
1002269b mov edi,ecx
1002269d test esi,esi
1002269f je 0x10022748
100226a9 call DWORD PTR [eax+0xd0]
100226b1 je 0x10022748
100226b7 cmp DWORD PTR [edi+0x118],0x0
100226be jne 0x10022748
100226c4 mov DWORD PTR [edi+0x110],0x0
100226ce mov DWORD PTR [edi+0x114],0x0
100226d8 push DWORD PTR [esi+0x4]
100226db call 0x100125e0
100226e3 mov DWORD PTR [edi+0x118],eax
100226e9 mov ecx,eax
100226eb push 0x0
100226ed call 0x100deff0
100226f7 mov DWORD PTR [edi+0x78],0x10022980
100226fe mov DWORD PTR [esp],0x3f800000
10022705 call DWORD PTR [eax+0x8]
10022708 push 0x5
1002270a push 0xff
10022712 mov DWORD PTR [ebp-0xc],0x0
1002271c mov DWORD PTR [ebp-0x8],0x0
10022723 mov DWORD PTR [ebp-0x4],0x0
1002272a mov DWORD PTR [esp+0x4],0x40a00000
10022732 mov DWORD PTR [esp],0x3f800000
1002273a push DWORD PTR [edi+0x118]
10022740 call 0x10119c00
1002274d ret 0x10
10022759 mov eax,DWORD PTR [esi+0x118]
10022761 je 0x10022970
10022767 cmp DWORD PTR [esi+0x110],0x0
1002276e je 0x10022970
10022777 push DWORD PTR [eax+0x20c]
1002277d push 0x0
1002277f push DWORD PTR ds:0x10226640
10022785 push 0x1
10022787 call DWORD PTR ds:0x10223000
1002278d push 0xffffffff
1002278f call DWORD PTR ds:0x10223010
10022798 call DWORD PTR ds:0x10223004
100227a1 movq xmm0,QWORD PTR ds:0x10222f34
100227b0 movq QWORD PTR [ecx+0x20],xmm0
100227bd mov DWORD PTR [ecx+0x28],eax
100227c3 movq xmm0,QWORD PTR ds:0x10222f34
100227da movq QWORD PTR [ecx+0x5c],xmm0
100227e4 mov DWORD PTR [ecx+0x64],eax
100227cb mov DWORD PTR [esp+0x4],0x0
100227d3 mov DWORD PTR [esp],0x3f800000
10022806 call 0x10119c00
1002280b mov eax,DWORD PTR [esi+0x110]
10022814 add eax,0x8
10022818 push DWORD PTR [esi+0x118]
1002281e call 0x10119fe0
10022831 mov eax,DWORD PTR [edx+0x50]
10022836 mov eax,DWORD PTR [edx+0x54]
1002283c mov eax,DWORD PTR [edx+0x58]
10022842 push DWORD PTR [esi+0x118]
10022848 call 0x100c48e0
1002285b push 0x101aa610
10022860 movd xmm0,DWORD PTR [eax+0x248]
1002286b cvtdq2ps xmm0,xmm0
1002286e movss DWORD PTR [eax+0x8],xmm0
1002287c movd xmm0,DWORD PTR [eax+0x24c]
10022887 cvtdq2ps xmm0,xmm0
1002288a movss DWORD PTR [eax+0xc],xmm0
10022898 movd xmm0,DWORD PTR [eax+0x250]
100228a3 cvtdq2ps xmm0,xmm0
100228a6 movss DWORD PTR [eax+0x10],xmm0
100228b4 movd xmm0,DWORD PTR [eax+0x254]
100228bf cvtdq2ps xmm0,xmm0
100228c2 movss DWORD PTR [eax+0x54],xmm0
100228c7 call 0x10023130
100228cf push 0x1
100228d1 mov DWORD PTR [eax+0x114],0x1
100228db mov ecx,DWORD PTR [esi+0x118]
100228e1 call 0x100deff0
100228e9 cmp DWORD PTR [eax+0x250],0x1
100228f0 jne 0x1002290f
100228f3 mov DWORD PTR [eax+0x250],0x2
10022903 mov DWORD PTR [esp],0x40000000
1002290a call 0x100ea600
10022917 and DWORD PTR [eax+0x2500],0xfffffff7
10022924 add ecx,0x380
1002292a call 0x10017740
10022934 mov DWORD PTR [esi+0x118],0x0
1002293e mov DWORD PTR [esi+0x110],0x0
10022948 mov DWORD PTR [esi+0x80],0x10022690
10022952 mov DWORD PTR [esi+0x78],0x10021c40
10022959 mov DWORD PTR [esp],0x0
10022960 call DWORD PTR [eax+0x8]
10022966 mov DWORD PTR [eax+0x248],0x0
10022974 ret
10022989 cmp DWORD PTR [esi+0x118],0x0
10022990 je 0x10022b11
1002299a mov DWORD PTR [esi+0x80],0x10022690
100229a4 mov DWORD PTR [esi+0x78],0x10021c40
100229ab mov DWORD PTR [esp],0x0
100229b2 call DWORD PTR [eax+0x8]
100229b5 push 0x101aa6e4
100229ba push 0x0
100229bc call 0x10118460
100229c7 mov edi,eax
100229d4 push DWORD PTR ds:0x10226640
100229da push 0x1
100229dc call DWORD PTR ds:0x10223000
100229eb call DWORD PTR ds:0x10223064
100229f1 push eax
100229f2 call DWORD PTR ds:0x10223010
100229fb call DWORD PTR ds:0x10223004
10022a01 test edi,edi
10022a03 je 0x10022a1a
10022a08 add eax,0x8
10022a12 call 0x10119fe0
10022a1d push 0x64
10022a1f push 0x0
10022a24 mov DWORD PTR [esp+0x4],0x0
10022a2c mov DWORD PTR [esp],0x3f800000
10022a33 push 0x101aa6d0
10022a38 push 0x4
10022a40 call 0x100fc9f0
10022a4e add ecx,0x380
10022a54 push esi
10022a55 call 0x10017740
10022a5e cmp DWORD PTR [eax+0x250],0x0
10022a65 jne 0x10022a97
10022a67 mov DWORD PTR [eax+0x250],0x1
10022a77 mov DWORD PTR [esp],0x3f800000
10022a7e mov ecx,0x101aa6f4
10022a83 push 0x1
10022a85 sub ecx,DWORD PTR [eax+0x98]
10022a92 call 0x100ea5c0
10022a97 push 0x0
10022a99 push 0xff
10022ab9 mov DWORD PTR [esp+0x4],0x0
10022ac1 mov DWORD PTR [esp],0x3f800000
10022acf call 0x10119c00
10022add or DWORD PTR [eax+0x2500],0x8
10022ae7 cmp DWORD PTR [eax+0x254],0x0
10022aee jne 0x10022b11
10022af0 push 0x0
10022af2 push 0x5
10022af4 mov DWORD PTR [eax+0x254],0x1
10022afe push 0x101aa700
10022b09 call 0x10119810
10022b15 ret
10022b29 cmp DWORD PTR [esi+0x118],0x0
10022b30 je 0x10022c20
10022b36 cmp DWORD PTR [esi+0x110],0x0
10022b3d jne 0x10022c20
10022b4b mov DWORD PTR [esp],0x43960000
10022b53 push 0x0
10022b55 call 0x101186b0
10022b61 je 0x10022c1f
10022b73 mov edx,0x101aa604
10022b78 mov ecx,DWORD PTR [eax]
10022b7f add ecx,DWORD PTR [eax+0x98]
10022b85 mov al,BYTE PTR [ecx]
10022b87 cmp al,BYTE PTR [edx]
10022b89 jne 0x10022ba5
10022b8d je 0x10022ba1
10022b8f mov al,BYTE PTR [ecx+0x1]
10022b92 cmp al,BYTE PTR [edx+0x1]
10022b95 jne 0x10022ba5
10022b97 add ecx,0x2
10022b9a add edx,0x2
10022b9f jne 0x10022b85
10022ba1 xor eax,eax
10022ba5 sbb eax,eax
10022ba7 or eax,0x1
10022bac jne 0x10022bfd
10022bae push 0x5
10022bb0 push 0xff
10022bb8 mov DWORD PTR [ebp-0xc],eax
10022bbb mov DWORD PTR [ebp-0x8],eax
10022bbe mov DWORD PTR [ebp-0x4],eax
10022bc4 mov DWORD PTR [esi+0x110],edi
10022bca mov DWORD PTR [esp+0x4],0x40a00000
10022bd2 mov DWORD PTR [esp],0x3f800000
10022be0 call 0x10119c00
10022bec mov DWORD PTR [esi+0x78],0x10022750
10022bf3 mov DWORD PTR [esp],0x3f800000
10022bfa call DWORD PTR [eax+0x8]
10022c01 add eax,0x8
10022c04 mov DWORD PTR [esp],0x43960000
10022c0c push edi
10022c0d call 0x101186b0
10022c19 jne 0x10022b70
10022c24 ret
10023134 push DWORD PTR [ebp+0x8]
10023139 call 0x1000e9b0
10023141 cmp eax,0xffffffff
10023144 jle 0x10023176
10023146 cmp DWORD PTR [ecx+0x12c],eax
1002314c jne 0x10023157
1002314e cmp DWORD PTR [esi+0xfc],0x0
10023155 jne 0x10023164
10023157 mov DWORD PTR [ecx+0x134],0x0
10023164 mov DWORD PTR [ecx+0x12c],eax
1002316c call 0x1000e9e0
10023173 ret 0x4
1002317b push DWORD PTR [ebp+0x8]
10023184 add eax,DWORD PTR [ecx]
10023187 push 0x101a988c
1002318c push 0x2
1002318e call DWORD PTR ds:0x1022303c
1002319a mov DWORD PTR [eax+0x12c],0x0
100231a6 ret 0x4
100e6787 push 0xffffffff
100e6789 push 0x101daf40
100e6793 call DWORD PTR ds:0x10223074
100e67a0 mov ds:0x10226640,eax
1000e202 call DWORD PTR [eax+0x4]
1000e206 ret 0x4
10119feb call DWORD PTR [eax+0xd0]
10119ffc movq QWORD PTR [esi+0x618],xmm0
1011a007 mov DWORD PTR [esi+0x620],eax
1011a017 call DWORD PTR ds:0x10222fb8
10017756 mov DWORD PTR [esi],ecx
1001775a je 0x10017774
1001775f mov DWORD PTR [esi+0x4],ecx
10017767 mov DWORD PTR [esi],0x0
1001776d mov DWORD PTR [esi+0x4],0x0
101186d7 call DWORD PTR ds:0x10222f88
101186e7 call DWORD PTR ds:0x10223060
101186f4 mov eax,DWORD PTR [esi+0x7c]
101186fa xor eax,eax
''')
for a,t in expected.items():at(a,t)
direct={a:int(t.split()[1],16)for a,t in expected.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)}
for a,d in direct.items():rel(a,d)
primary_ranges=[(int(f['start'],16),int(f['end_exclusive'],16))for f in e['ranges']if f['entry'][2:]in e['primary']]
actual={a:int(t.split()[1],16)for a,t in ins.items()if re.fullmatch(r'call 0x[0-9a-f]+',t)and any(lo<=a<hi for lo,hi in primary_ranges)}
assert actual=={a:d for a,d in direct.items()if any(lo<=a<hi for lo,hi in primary_ranges)}
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,fl=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert (ty,off,n,fl,string(nm))==(f['type_id'],int(f['offset'],16),f['count'],f['flags'],f['name'])
  fields[f['name']]=(off,ty)
assert len(fields)==14 and fields['m_pBoat']==(0x380,4) and fields['m_fSequenceLoops']==(0xfc,12)
assert {k:fields[k][0]for k in ['origin','velocity','angles','avelocity','body','sequence','frame','iuser1','iuser2','iuser3','iuser4']}==dict(origin=8,velocity=0x20,angles=0x50,avelocity=0x5c,body=0x114,sequence=0x12c,frame=0x134,iuser1=0x248,iuser2=0x24c,iuser3=0x250,iuser4=0x254)
v=e['vtables'][0];assert int(v['address'],16)==0x101a7eb8
assert {int(x['offset'],16):int(x['target'],16)for x in v['slots']}=={4:0x10017110,8:0x1000e1f0,0x2c:0x100231b0,0x30:0x10022ff0}
for x in v['slots']:assert struct.unpack('<I',raw(0x101a7eb8+int(x['offset'],16),4))[0]==int(x['target'],16)
col=struct.unpack('<I',raw(0x101a7eb4,4))[0];typ=struct.unpack('<I',raw(col+12,4))[0]
assert string(typ+8)=='.?AVCBoat@@'==e['rtti'][0]['name']
literals={int(x['address'],16):x['value']for x in e['literals']}
for a,t in literals.items():assert string(a)==t
assert literals[0x101aa604]=='boat_exit' and literals[0x101aa610]=='idle' and literals[0x101aa6e4]=='boat_hide_spot'
assert literals[0x101aa6d0]=='boat/boat_idle.wav' and literals[0x101aa6f4]=='boat.mp3' and literals[0x101daf40]=='Boat'
assert literals[0x101a988c]=='%s has no sequence named:%f\n' and '`' in literals[0x101aa700]
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0]
erv=struct.unpack_from('<I',blob,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erv,40))
ob,nf,nn,funcs,names,ords=ex[5:];found=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(0x10000000+names+4*i,4))[0];oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0];fr=struct.unpack('<I',raw(0x10000000+funcs+4*oi,4))[0]
 if f'{fr+0x10000000:08x}'in e['primary']:found.append(dict(name=string(0x10000000+nr),entry=hex(fr+0x10000000),ordinal=ob+oi))
assert found==e['exports'] and [(x['entry'],x['ordinal'])for x in found]==[('0x10022690',25),('0x10022750',88),('0x10022980',100)]
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [n['address'][2:]for n in notes]==e['primary']
for n in notes:assert all((R/p).is_file()for p in n['evidence_paths'])
print(f'PASS CBoat boarding:5 new full bodies;19 C/20 ASM/{rows} byte rows;{len(expected)} instruction checkpoints,{len(actual)} primary direct calls,4 vslots,14 native fields,3 exports,Boat registration. BoatThink/client/runtime remain open.')





