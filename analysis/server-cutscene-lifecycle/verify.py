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
assert e['primary']==['1008ffe0','100aa460','1009d160','10099180','10095920','1009ace0','1009a490','10094d30']
assert len(e['source_c'])==11 and len(e['ranges'])==11 and e['target_executed'] is False
u=lambda a:struct.unpack('<I',raw(a,4))[0]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields[off]=(f['name'],ty)
assert fields=={0:('classname',1),8:('origin',8),0x74:('v_angle',7),0xb8:('model',16),0x10c:('solid',10),0x118:('effects',10),0x160:('renderfx',10),0x1d0:('targetname',1),0x1d8:('message',1),0x298:('euser1',6)}
t=e['save_tables'][0];assert t['name']=='CCoFMDLCutscene' and t['address']=='0x10213d30'
assert [(f['name'],f['offset'],f['type_id'],f['count'])for f in t['fields']]==[('m_iNumAnimations','0x3ec',10,1),('m_cAnimation','0x368',1,33),('m_iCurrentAnimation','0x3f0',10,1)]
for i,f in enumerate(t['fields']):
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(0x10213d30+16*i,16));assert (ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],0);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
assert len(e['vtables'])==1
t=e['vtables'][0];assert t['name']=='CCoFMDLCutscene' and t['address']=='0x101c7c7c'
assert u(0x101c7c78)==0x101fe3e4 and struct.unpack('<IIIII',raw(0x101fe3e4,20))[:4]==(0,0,0,0x1021e7d4)
rtti=b'.?AVCCoFMDLCutscene@@\0';assert raw(0x1021e7dc,len(rtti))==rtti
assert [(s['offset'],s['target'])for s in t['slots']]==[('0x8','0x1000e1f0'),('0x2c','0x1009d160'),('0x30','0x10099180'),('0x34','0x10095920'),('0x38','0x1009ace0'),('0x3c','0x1009a490'),('0xe8','0x100a4670')]
for s in t['slots']:assert u(0x101c7c7c+int(s['offset'],16))==int(s['target'],16)
assert e['exports']==[dict(name='?GetTargetEnt@CCoFMDLCutscene@@AAEXXZ',entry='0x10094d30',ordinal=137),dict(name='cof_mdlcutscene',entry='0x100aa460',ordinal=472)]
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0]
ex=struct.unpack('<IIHHIIIIIII',raw(0x10000000+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,funcs,names,ords=ex[5:]
for q in e['exports']:
 assert 0x10000000+u(0x10000000+funcs+4*(q['ordinal']-ob))==int(q['entry'],16)
 hits=[]
 for i in range(nn):
  oi=struct.unpack('<H',raw(0x10000000+ords+2*i,2))[0]
  if oi+ob==q['ordinal']:
   a=0x10000000+u(0x10000000+names+4*i);assert raw(a,len(q['name'])+1)==q['name'].encode()+b'\0';hits.append(i)
 assert len(hits)==1
for a,op in {
0x1008ffec:'jne 0x10090001',0x1008ffee:'call DWORD PTR ds:0x10222f9c',0x1008fff6:'je 0x1008fffe',0x1008fff8:'lea esi,[eax+0x80]',0x10090001:'mov ecx,DWORD PTR [esi+0x20c]',0x10090010:'jne 0x10090039',0x10090012:'push 0x3f4',0x10090018:'call DWORD PTR ds:0x10223044',0x10090028:'mov DWORD PTR [eax],0x101c7c7c',0x1009002e:'mov DWORD PTR [eax+0x4],esi',0x10090034:'xor eax,eax',0x10090036:'mov DWORD PTR [eax+0x4],esi',
0x1009d165:'call DWORD PTR [eax+0x30]',0x1009d16b:'add eax,0x8',0x1009d16e:'push eax',0x1009d16f:'push esi',0x1009d17b:'mov DWORD PTR [eax+0x10c],0x0',0x1009d188:'mov DWORD PTR [eax+0x118],0x80',0x1009d195:'movq xmm0,QWORD PTR ds:0x10222f34',0x1009d19d:'add ecx,0x74',0x1009d1af:'cmp DWORD PTR [eax+0x160],0xb8',0x1009d1bb:'mov DWORD PTR [eax+0x160],0x46',0x1009d1c8:'cmp DWORD PTR [eax+0x1d8],0x0',0x1009d1d6:'mov DWORD PTR [esi+0x78],0x10094d30',0x1009d1dd:'mov DWORD PTR [esp],0x40000000',0x1009d1e4:'call DWORD PTR [eax+0x8]',0x1009d1e7:'cmp DWORD PTR [esi+0x3f0],0x1',0x1009d1ee:'jge 0x1009d1fa',0x1009d1f0:'mov DWORD PTR [esi+0x3f0],0x1',
0x10099183:'mov ecx,DWORD PTR [eax+0xb8]',0x1009918b:'je 0x100991a1',0x10099192:'mov eax,DWORD PTR [eax+0x98]',0x10099198:'add eax,ecx',0x100991a0:'pop ecx',0x100991a1:'ret',
0x1009acf0:'test eax,eax',0x1009acf2:'jne 0x1009acfa',0x1009acf7:'ret 0x4',0x1009ad02:'push 0x3',0x1009ad04:'push 0x10213d30',0x1009ad09:'mov edx,DWORD PTR [ecx+0x1d0]',0x1009ad15:'push esi',0x1009ad16:'push 0x101c7ec0',0x1009ad1d:'je 0x1009ad2f',0x1009ad21:'mov ecx,edi',0x1009ad2f:'add eax,DWORD PTR [ecx]',0x1009ad31:'mov ecx,edi',0x1009ad3c:'ret 0x4',
0x1009a49e:'test eax,eax',0x1009a4a0:'jne 0x1009a4a7',0x1009a4a4:'ret 0x4',0x1009a4a7:'mov ecx,DWORD PTR [ebp+0x8]',0x1009a4aa:'push 0x3',0x1009a4ac:'push 0x10213d30',0x1009a4b1:'push esi',0x1009a4b2:'push 0x101c7ec0',0x1009a4be:'ret 0x4',
0x10094d36:'mov ecx,DWORD PTR [eax+0x1d8]',0x10094d3e:'je 0x10094d6e',0x10094d4e:'push 0x0',0x10094d5a:'je 0x10094d6e',0x10094d62:'mov eax,DWORD PTR [eax+0x20c]',0x10094d68:'mov DWORD PTR [ecx+0x298],eax',0x10094d6f:'ret',
0x101185a3:'jne 0x101185b8',0x101185a8:'push 0x101e54bc',0x101169a1:'cmp al,0x2a',0x101169a3:'je 0x101169d9',0x101169a5:'push 0x0',0x101169a8:'call DWORD PTR ds:0x102230c4',0x101169b6:'call DWORD PTR ds:0x102230c8',0x101169bd:'call DWORD PTR ds:0x10222f48',0x101169d9:'xor eax,eax'
}.items():at(a,op)
rel(0x100aa460,0x1008ffe0,0xe9)
for a,d in {0x1009d170:0x10119fe0,0x1009919b:0x10116990,0x1009aceb:0x10018000,0x1009ad24:0x1011adc0,0x1009ad34:0x1011adc0,0x1009a499:0x10017f30,0x1009a4b7:0x10117010,0x10094d50:0x10118590,0x10118599:0x10118980,0x101185b0:0x10118480,0x1009601a:0x1000dba0}.items():rel(a,d)
# Verify every recognized key's guard, literal, allocation/store and return block.
ordered=sorted((a,op)for a,op in ins.items()if 0x10095920<=a<0x10096026)
positions={a:i for i,(a,_)in enumerate(ordered)}
assert len(e['key_branches'])==30
for n,k in enumerate(e['key_branches'],1):
 assert k['key']==f'animation{n}' and int(k['offset'],16)==0x368+4*n
 lv=int(k['literal_va'],16);assert raw(lv,len(k['key'])+1)==k['key'].encode()+b'\0'
 c=int(k['comparison_start'],16);at(c,('mov ecx,'if n<=3 else 'push ')+hex(lv))
 ix=positions[int(k['store_va'],16)];body=ordered[ix-3:ix+9 if n!=13 else ix+8]
 expected=['push DWORD PTR [edi+0x8]','call DWORD PTR ds:0x10223054','add esp,0x4',f'mov DWORD PTR [esi+{hex(0x368+4*n)}],eax','mov DWORD PTR [edi+0xc],0x1']
 if n!=13:expected.append('inc DWORD PTR [esi+0x3ec]')
 expected+=['pop edi','pop esi','pop ebx','pop ebp','ret 0x4']
 # Slice by exact instruction count: byte continuation rows never become instructions.
 body=ordered[ix-3:ix-3+len(expected)]
 assert [op for _,op in body]==expected,(n,body)
 reject=int(e['key_branches'][n]['comparison_start'],16)if n<30 else 0x10096017
 assert ordered[ix-4][1]==('jne 'if n<=3 else 'je ')+hex(reject)
 assert k['counter_increments']==([hex(body[5][0])]if n!=13 else [])
 if n>3:
  ci=positions[c];assert [op for _,op in ordered[ci+1:ci+5]]==['push ebx','call 0x1000aba0','add esp,0x8','test eax,eax'];rel(ordered[ci+2][0],0x1000aba0)
assert sum(op=='inc DWORD PTR [esi+0x3ec]'for _,op in ordered)==29
assert sum(op=='call DWORD PTR ds:0x10223054'for _,op in ordered)==30
assert [op for _,op in ordered[-8:]]==['push edi','mov ecx,esi','call 0x1000dba0','pop edi','pop esi','pop ebx','pop ebp','ret 0x4']
api=(R/'external/hlsdk-portable/engine/eiface.h').read_text();names=re.findall(r'\(\s*\*\s*(pfn\w+)\s*\)',api[api.index('typedef struct enginefuncs_s'):api.index('} enginefuncs_t')])
for va,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x102230c4:'pfnLoadFileForMe',0x102230c8:'pfnFreeFile',0x10222f48:'pfnPrecacheModel'}.items():assert names[(va-0x10222f48)//4]==name
try:raw(0x10222f34,12)
except AssertionError:pass
else:raise AssertionError('runtime vector unexpectedly raw-backed')
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==8 and {r['address'][2:]for r in notes}==set(e['primary'])
assert all(r['module']=='server' and r['confidence']=='high' and all((R/f).is_file()for f in r['evidence_paths'])for r in notes)
print(f'PASS MDLCutscene lifecycle: 8 new addresses (including 1 export thunk); 11 C / 11 ASM / {rows} byte rows; 30 key branches and animation13 omission, 33-slot save layout, RTTI/2 exports, base/serializer ABI, model precache, delayed target lookup verified. Camera consumers/cleanup and runtime remain open.')
