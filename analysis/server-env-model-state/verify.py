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

primary='10091960 10094c80 10098900 1009a7d0 1009b1d0 100a9ce0 100aa780'.split()
ends=[0x100919bc,0x10094c93,0x1009890f,0x1009a801,0x1009b22f,0x100a9e0e,0x100aa785]
assert e['primary']==primary and len(e['source_c'])==19 and len(e['ranges'])==19 and not e['target_executed']
for a,end in zip(primary,ends):
 q=next(q for q in e['ranges']if q['entry']=='0x'+a);assert(int(q['start'],16),int(q['end_exclusive'],16))==(int(a,16),end)
a=raw(0x10091960,92);b=raw(0x100125e0,92)
assert a[:0x33]+a[0x37:0x4a]+a[0x4e:]==b[:0x33]+b[0x37:0x4a]+b[0x4e:]
assert struct.unpack('<I',a[0x33:0x37])[0]==0x120 and struct.unpack('<I',a[0x4a:0x4e])[0]==0x101c00a0
assert struct.unpack('<I',raw(0x101c009c,4))[0]==0x101fc898
assert struct.unpack('<5I',raw(0x101fc898,20))[3]==0x1021ddf8 and string(0x1021de00)=='.?AVCEnvModel@@'
slots={4:0x10017110,8:0x1000e1f0,0x2c:0x1009e640,0x30:0x10099570,0x34:0x10096bc0,0x38:0x1009b1d0,0x3c:0x1009a7d0,0x40:0x10098900,0x58:0x1000d9d0,0x5c:0x10094c80,0xe0:0x100a0b90,0xe4:0x1000e2b0,0xe8:0x100a8e80}
assert {int(x['offset'],16):int(x['target'],16)for x in e['vtables'][0]['slots']}==slots
for off,dst in slots.items():assert struct.unpack('<I',raw(0x101c00a0+off,4))[0]==dst
points="""10094c80|mov eax,DWORD PTR [ecx+0x4]
10094c83|movzx eax,BYTE PTR [eax+0x1a4]
10094c8a|xor eax,0xffffffff
10094c8d|and eax,0x1
10094c90|add eax,eax
10094c92|ret
10098900|mov ecx,DWORD PTR [ecx+0x14]
10098903|test ecx,ecx
10098905|je 0x1009890c
10098909|call DWORD PTR [eax+0x40]
1009890c|xor eax,eax
1009890e|ret
1009a7de|test eax,eax
1009a7e0|jne 0x1009a7e7
1009a7e4|ret 0x4
1009a7e7|mov ecx,DWORD PTR [ebp+0x8]
1009a7ea|push 0x8
1009a7ec|push 0x102140d8
1009a7f1|push esi
1009a7f2|push 0x101c1148
1009a7fe|ret 0x4
1009b1e0|test eax,eax
1009b1e2|jne 0x1009b1ea
1009b1e7|ret 0x4
1009b1f2|push 0x8
1009b1f4|push 0x102140d8
1009b1f9|mov edx,DWORD PTR [ecx+0x1d0]
1009b1ff|mov eax,DWORD PTR [eax+0x98]
1009b205|push esi
1009b206|push 0x101c1148
1009b20b|test edx,edx
1009b20d|je 0x1009b21f
1009b20f|add eax,edx
1009b211|mov ecx,edi
1009b21c|ret 0x4
1009b21f|add eax,DWORD PTR [ecx]
1009b221|mov ecx,edi
1009b22c|ret 0x4
100a9cec|cmp DWORD PTR [eax+0x248],0x0
100a9cf3|je 0x100a9e09
100a9cfb|push 0x101c1160
100a9d02|call DWORD PTR ds:0x1022302c
100a9d08|fstp DWORD PTR [ebp-0x8]
100a9d19|comiss xmm0,xmm1
100a9d1c|mov eax,0x1
100a9d21|mov esi,eax
100a9d23|cmova ebx,eax
100a9d2b|mov dl,bl
100a9d2d|mov BYTE PTR [ebp-0x3],bl
100a9d30|mov dh,bl
100a9d32|cmp DWORD PTR [eax+0x90],esi
100a9d38|jl 0x100a9dd5
100a9d50|test eax,eax
100a9d52|je 0x100a9dbd
100a9d5a|movss xmm0,DWORD PTR [eax+0x264]
100a9d62|ucomiss xmm0,xmm1
100a9d65|lahf
100a9d66|test ah,0x44
100a9d69|jp 0x100a9dbd
100a9d6b|lea eax,[esi-0x1]
100a9d6e|cmp eax,0x3
100a9d71|ja 0x100a9dbd
100a9d76|jmp DWORD PTR [eax*4+0x100a9e10]
100a9d7d|mov bl,0x1
100a9d84|mov dl,0x1
100a9d89|and DWORD PTR [eax+0x118],0xffffff7f
100a9d98|mov dh,0x1
100a9da0|and DWORD PTR [eax+0x118],0xffffff7f
100a9dac|mov BYTE PTR [ebp-0x3],0x1
100a9db3|and DWORD PTR [eax+0x118],0xffffff7f
100a9dc9|cmp esi,DWORD PTR [eax+0x90]
100a9dcf|jle 0x100a9d47
100a9dd8|mov eax,DWORD PTR [ecx+0x248]
100a9dde|dec eax
100a9ddf|cmp eax,0x3
100a9de2|ja 0x100a9e07
100a9de4|jmp DWORD PTR [eax*4+0x100a9e20]
100a9deb|test bl,bl
100a9def|test dl,dl
100a9df3|test dh,dh
100a9df7|cmp BYTE PTR [ebp-0x3],0x0
100a9dfb|jne 0x100a9e07
100a9dfd|or DWORD PTR [ecx+0x118],0x80
100a9e0d|ret
1000d9d2|call DWORD PTR [eax+0x5c]
1000d9d5|ret 0x4
1009bef0|je 0x1009bfae
1009bef6|call 0x100a9ce0
1009bf6c|mov DWORD PTR [eax+0x134],0x0
1009bf89|cmp DWORD PTR [esi+0x11c],0x1
1009bf91|sete al
1009bf94|mov DWORD PTR [esi+0xfc],eax
1009bf9e|cmp DWORD PTR [esi+0x118],0x1
1009bfa5|sete al
1009bfa8|mov DWORD PTR [esi+0xfc],eax
1009e808|call DWORD PTR ds:0x102230b0
1009e812|mov DWORD PTR [edi+0x108],eax
1009e818|call DWORD PTR ds:0x102230b0
1009e821|mov DWORD PTR [edi+0x10c],eax
100a8eee|mov eax,DWORD PTR [ebx+0x4]
100a8ef9|not eax
100a8efb|and eax,0x1
100a8f02|call 0x100183a0
100a8f09|je 0x100a8f42
100a8f27|mov DWORD PTR [edi+0x1a4],esi
100a8f2d|call 0x1009bed0
100a8f51|ret 0x10
100a0d26|call 0x1000eda0
100a0d2b|cmp DWORD PTR [esi+0xf8],0x0
100a0d36|cmp DWORD PTR [esi+0xfc],0x0
100a0d5d|sub eax,0x2
100a0d60|jne 0x100a0da8
100a0d77|call 0x1009bed0
10119686|test ecx,ecx
10119688|jle 0x101196af
10119695|jg 0x101196af
101196a5|cmp DWORD PTR [eax],0x0
101196a8|jne 0x101196af
101196aa|mov eax,DWORD PTR [eax+0x7c]"""
points={int(a,16):t for a,t in (s.split('|')for s in points.splitlines())}
for a,t in points.items():at(a,t)
calls={0x1009a7d9:0x1000ea60,0x1009a7f7:0x10117010,0x1009b1db:0x1000eaa0,0x1009b214:0x1011adc0,0x1009b224:0x1011adc0,0x100a9d48:0x10119680}
for a,d in calls.items():rel(a,d)
rel(0x100aa780,0x10091960,0xe9)
assert {a:int(t[7:],16)for a,t in ins.items()if any(int(lo,16)<=a<hi for lo,hi in zip(primary,ends)) and re.fullmatch(r'call 0x[0-9a-f]+',t)}==calls
branches=0
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if start<=a<end and re.fullmatch(r'j\w+ 0x[0-9a-f]+',t):
   dest=int(t.split('0x')[1],16);op=raw(a,1)[0]
   if op==0xe9:n=5;d=struct.unpack('<i',raw(a+1,4))[0]
   elif 0x70<=op<=0x7f or op==0xeb:n=2;d=struct.unpack('<b',raw(a+1,1))[0]
   else:assert raw(a,1)==b'\x0f';n=6;d=struct.unpack('<i',raw(a+2,4))[0]
   assert a+n+d==dest;assert start<=dest<end or a==0x100aa780;branches+=1
switches={0x100a9e10:[0x100a9d7d,0x100a9d81,0x100a9d95,0x100a9dac],0x100a9e20:[0x100a9deb,0x100a9def,0x100a9df3,0x100a9df7]}
assert {int(t['address'],16):[int(a,16)for a in t['targets']]for t in e['switch_tables']}==switches
for a,dsts in switches.items():assert list(struct.unpack('<4I',raw(a,16)))==dsts and all(d in ins for d in dsts)
fields=[(1,0x110,'m_iszSequence_On'),(1,0x114,'m_iszSequence_Off'),(10,0x118,'m_iAction_On'),(10,0x11c,'m_iAction_Off'),(10,0x104,'m_ChestNumbers'),(10,0x108,'number1'),(10,0x10c,'number2'),(12,0x100,'m_bIssuedNote')]
assert len(e['save_tables'])==1 and e['save_tables'][0]['address']=='0x102140d8'
assert len(e['save_tables'][0]['fields'])==8
for i,((typ,ofs,name),q) in enumerate(zip(fields,e['save_tables'][0]['fields'])):
 a=0x102140d8+i*16;t,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
 assert (t,off,n,flags,string(nm))==(typ,ofs,1,0,name)
 assert q==dict(record_va=hex(a),type_id=t,name=name,offset=hex(off),count=n,flags=flags)
assert {int(q['address'],16):q['value']for q in e['literals']}=={0x101c1148:'CEnvModel',0x101c1160:'mp_copsalwaysvisible'}
assert string(0x101c1148)=='CEnvModel' and string(0x101c1160)=='mp_copsalwaysvisible'
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text();part=header[header.index('typedef struct enginefuncs_s'):header.index('} enginefuncs_t')];names=re.findall(r'\(\s*\*\s*(\w+)\s*\)',part)
apis={0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x1022302c:'pfnCVarGetFloat',0x10223068:'pfnPEntityOfEntIndex',0x102230b0:'pfnRandomLong'}
for a,n in apis.items():assert names[(a-0x10222f48)//4]==n
assert re.search(r'#define\s+EF_NODRAW\s+128\b',(R/'external/hlsdk-portable/common/const.h').read_text())
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(ib+erv,40));ob,nf,nn,funcs,names,ords=ex[5:];found={}
for i in range(nn):
 nm=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0];target=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
 if target in [int(a,16)for a in primary]:found[nm]=(ob+oi,target)
assert found=={'env_model':(553,0x100aa780)}
assert {q['name']:(q['ordinal'],int(q['entry'],16))for q in e['exports']}==found
doc=e['map_followup'];blob=Path(doc['binary_path']).read_bytes();assert hashlib.sha256(blob).hexdigest()==doc['file_sha256']
assert struct.unpack_from('<i',blob,0)[0]==30
off,n=struct.unpack_from('<ii',blob,4);assert(off,n)==(doc['entity_lump_offset'],doc['entity_lump_size']);lump=blob[off:off+n];assert hashlib.sha256(lump).hexdigest()==doc['entity_lump_sha256']
# Independent token walk rather than the capture's block regex.
tokens=list(re.finditer(rb'"([^"\r\n]*)"|[{}]',lump));parsed=[];i=0
while i<len(tokens):
 start=tokens[i];assert start[0]==b'{';i+=1;pairs=[]
 while tokens[i][0]!=b'}':
  k,v=tokens[i],tokens[i+1];assert k[1]is not None and v[1]is not None;pairs.append([k[1].decode('cp1251'),v[1].decode('cp1251')]);i+=2
 end=tokens[i];i+=1;parsed.append(dict(index=len(parsed),lump_offset=start.start(),text=lump[start.start():end.end()].decode('cp1251'),pairs=pairs))
assert doc['matches']==[parsed[i]for i in [191,315,318,319,322,323]]
entities=[dict(x['pairs'])for x in parsed]
want={191:('e1simonmdl','models/cutscene/doctor_irl3.mdl','doc3_scene1','doc3_scene1','0'),319:('doormdl','models/cutscene/mandoor.mdl','e1kam1idle','e1kam1','0.9'),322:('polis2mdl','models/cutscene/epolis2.mdl','e1kam1','e1kam1','1'),323:('polis1mdl','models/cutscene/epolis1.mdl','e1kam1','e1kam1','1')}
for i,(name,model,on,off,delay)in want.items():
 q=entities[i];assert (q['classname'],q['targetname'],q['model'],q['m_iszSequence_On'],q['m_iszSequence_Off'])==('env_model',name,model,on,off)
 assert [k for k,x in enumerate(entities)if x.get('targetname')==name]==[i]
 assert all(k not in q for k in ['spawnflags','m_iAction_On','m_iAction_Off','chestnums','iuser1'])
 assert entities[318][name]==delay and name not in entities[315]
assert [i for i,q in enumerate(entities)if q.get('targetname')=='multiend1']==[315,318]
assert entities[318]['polis1mdl_vis']==entities[318]['polis2mdl_vis']=='1'
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==7 and {q['address'][2:]for q in notes}==set(primary)
assert all((R/q).is_file()for n in notes for q in n['evidence_paths'])
print(f'PASS env_model state:7 new,19 C/19 ASM/{rows} byte rows,{len(points)} checkpoints,{branches} primary branches,6 direct calls,1 tail,13 virtual slots,5 API slots,8 save descriptors,2 switch tables,2 literals,1 export,6 BSP snippets; static only')
