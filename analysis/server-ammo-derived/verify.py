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

# Hand-authored semantic instruction sequences, including every branch/return.
# Labels resolve by instruction position, independently of capture's byte mapper.
checked=0
def body(a,template):
 global checked
 q=next(x for x in e['ranges'] if int(x['entry'],16)==a)
 actual=[(k,v) for k,v in sorted(ins.items()) if int(q['start'],16)<=k<int(q['end_exclusive'],16)]
 lines=[];labels={}
 for line in template.strip().splitlines():
  line=line.strip()
  if line.endswith(':'):labels[line[:-1]]=len(lines)
  else:lines.append(line)
 assert len(lines)==len(actual),(hex(a),len(lines),len(actual))
 for (addr,op),want in zip(actual,lines):
  want=re.sub(r'@([a-z]+)',lambda m:hex(actual[labels[m[1]]][0]),want)
  assert op==want,(hex(addr),op,want)
 checked+=len(lines)

groups=e['groups'];assert groups==json.loads((P/'groups.json').read_text())
assert len(groups)==9 and len(e['primary'])==44 and len(set(e['primary']))==44
assert len(e['source_c'])==len(e['ranges'])==45 and e['target_executed'] is False
assert set(e['primary'])=={f'{v:08x}' for g in groups for v in g['entries'].values()}-{'10045640'}
models=[0x101af658,0x101b04f0,0x101b09f8,0x101b26a8,0x101b5874,0x101b744c,0x101b79a0,0x101b93cc,0x101bcfe4]
model_names=['models/weapons/flashlight/flashlight_battery.mdl','models/ammo/ammo_g43.mdl','models/ammo/clip.mdl','models/ammo/ammo_m16.mdl','models/ammo/p345_clip.mdl','models/ammo/ammo_revolver.mdl','models/ammo/ammo_rifle.mdl','models/ammo/ammo_shotshells.mdl','models/ammo/ammo_tmp.mdl']
names=[0x101a8cb0,0x101b0394,0x101adf18,0x101b256c,0x101adf40,0x101b72d8,0x101b77fc,0x101b91e0,0x101bce94]
name_text=['flashlight','g43','glock','m16','p345','револьвера','rifle','дробовика','tmp']
counts=[100,10,15,20,8,5,5,9,30];sp=[200,40,150,200,80,50,50,50,300];mp=[200,30,45,60,24,15,15,27,90]
classes=['CFlashlightAmmo','CG43Ammo','CGlockAmmo','CM16Ammo','CP345Ammo','CRevolverAmmo','CRifleAmmo','CShotgunAmmo','CTMPAmmo']
assert string(0x101ab53c)=='weapons/item_get.wav'
sound='''mov eax,DWORD PTR [esi+0x4]
push 0x64
push 0x0
sub esp,0x8
mov DWORD PTR [esp+0x4],0x3f4ccccd
mov DWORD PTR [esp],0x3f800000
push 0x101ab53c
push 0x3
push DWORD PTR [eax+0x20c]
call 0x100fc9f0
add esp,0x1c
mov eax,0x1
pop esi
pop ebp
ret 0x4'''
fail='''fail:
xor eax,eax
pop esi
pop ebp
ret 0x4'''
for i,g in enumerate(groups):
 d=g['entries'];vp=g['vptr'];assert string(models[i])==model_names[i] and string(names[i])==name_text[i]
 col=struct.unpack('<I',raw(vp-4,4))[0];tp=struct.unpack('<5I',raw(col,20))[3]
 assert string(tp+8)=='.?AV'+classes[i]+'@@'
 for off,target in [(0x2c,d['spawn']),(0x30,d['precache']),(0x11c,d['add']),(0x38,0x1011ed20),(0x3c,0x1011e720),(0x40,0x1003fc60)]:assert struct.unpack('<I',raw(vp+off,4))[0]==target
 body(d['factory'],f'''push ebp
mov ebp,esp
push esi
mov esi,DWORD PTR [ebp+0x8]
mov DWORD PTR [ebp+0x8],esi
test esi,esi
jne @entity
call DWORD PTR ds:0x10222f9c
test eax,eax
je @save
lea esi,[eax+0x80]
save:
mov DWORD PTR [ebp+0x8],esi
entity:
mov ecx,DWORD PTR [esi+0x20c]
test ecx,ecx
je @alloc
mov eax,DWORD PTR [ecx+0x7c]
test eax,eax
jne @done
alloc:
push 0xe0
push ecx
call DWORD PTR ds:0x10223044
add esp,0x8
mov DWORD PTR [ebp+0x8],eax
test eax,eax
je @null
mov DWORD PTR [eax],{hex(vp)}
mov DWORD PTR [eax+0x4],esi
pop esi
pop ebp
ret
null:
xor eax,eax
mov DWORD PTR [eax+0x4],esi
done:
pop esi
pop ebp
ret''')
 body(d['precache'],f'''push {hex(models[i])}
call 0x10116990
push 0x101ab53c
call 0x10116a30
add esp,0x8
ret''')
 spawn=f'''push esi
mov esi,ecx
mov eax,DWORD PTR [esi]
call DWORD PTR [eax+0x30]
mov eax,DWORD PTR [esi+0x4]
push {hex(models[i])}
push DWORD PTR [eax+0x20c]
call DWORD PTR ds:0x10222f50
add esp,0x8
mov ecx,esi
'''
 if i==7:spawn+='''call 0x1011f7d0
mov eax,DWORD PTR [esi+0x4]
pop esi
mov DWORD PTR [eax+0x248],0x9
ret'''
 else:spawn+='''pop esi
jmp 0x1011f7d0'''
 body(d['spawn'],spawn)
 body(d['export'],f"jmp {hex(d['factory'])}");rel(d['export'],d['factory'],0xe9)
 intro='''push ebp
mov ebp,esp
push esi
mov esi,ecx
'''
 if i==0:
  add=intro+'''mov ecx,DWORD PTR [ebp+0x8]
push 0x0
push 0xc8
push 0x101a8cb0
mov eax,DWORD PTR [ecx]
push 0x64
call DWORD PTR [eax+0x94]
cmp eax,0xffffffff
je @fail
'''+sound+'\n'+fail
 elif i==7:
  add=intro+'''mov eax,DWORD PTR [esi+0x4]
mov edx,DWORD PTR [eax+0x1d8]
test edx,edx
je @rules
push 0x0
push 0x32
push 0x101b91e0
push edx
give:
mov ecx,DWORD PTR [ebp+0x8]
mov eax,DWORD PTR [ecx]
call DWORD PTR [eax+0x94]
result:
cmp eax,0xffffffff
je @fail
'''+sound+'''
rules:
mov ecx,DWORD PTR ds:0x10222ee4
test ecx,ecx
je @single
mov eax,DWORD PTR [ecx]
call DWORD PTR [eax+0x20]
test eax,eax
je @single
mov ecx,DWORD PTR [ebp+0x8]
mov eax,DWORD PTR [esi+0x4]
push 0x0
push 0x1b
mov edx,DWORD PTR [ecx]
push 0x101b91e0
push DWORD PTR [eax+0x248]
call DWORD PTR [edx+0x94]
jmp @result
single:
push 0x0
push 0x32
push 0x101b91e0
push 0x9
jmp @give
'''+fail
 else:
  add=intro+f'''mov ecx,DWORD PTR ds:0x10222ee4
test ecx,ecx
je @single
mov eax,DWORD PTR [ecx]
call DWORD PTR [eax+0x20]
test eax,eax
je @single
push 0x0
push {hex(mp[i])}
give:
mov ecx,DWORD PTR [ebp+0x8]
push {hex(names[i])}
push {hex(counts[i])}
mov eax,DWORD PTR [ecx]
call DWORD PTR [eax+0x94]
cmp eax,0xffffffff
je @fail
'''+sound+f'''
single:
push 0x0
push {hex(sp[i])}
jmp @give
'''+fail
 body(d['add'],add)

for q in e['literals']:assert string(int(q['address'],16))==q['value']
for i,(ix,ty,name,off) in enumerate([(73,1,'message',0x1d8),(86,10,'iuser1',0x248)]):
 a=0x1021aae0+16*ix;t,n,o,c,f=struct.unpack('<IIIhH',raw(a,16))
 assert(t,string(n),o,c,f)==(ty,name,off,1,0)
 assert e['entvars_fields'][i]==dict(address=hex(a),type_id=ty,name=name,offset=hex(off),count=1,flags=0)
# Independently enumerate PE exports, not just label names copied from Ghidra.
blob=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',blob,60)[0];erva=struct.unpack_from('<I',blob,nt+120)[0]
ob,nf,nn,ft,ntab,ot=struct.unpack('<IIHHIIIIIII',raw(0x10000000+erva,40))[5:];exports={}
for i in range(nn):
 nm=string(0x10000000+struct.unpack('<I',raw(0x10000000+ntab+4*i,4))[0]);oi=struct.unpack('<H',raw(0x10000000+ot+2*i,2))[0];target=0x10000000+struct.unpack('<I',raw(0x10000000+ft+4*oi,4))[0];exports[nm]=(target,ob+oi)
assert len(e['exports'])==9
for g in groups:assert exports['ammo_'+g['name']][0]==g['entries']['export']
for q in e['exports']:assert exports[q['name']]==(int(q['entry'],16),q['ordinal'])
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==44 and {q['address'][2:] for q in notes}==set(e['primary'])
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS derived ammunition:44 new primary+1 full support;45 C/45 ASM/{rows} byte rows;{checked} full-body instruction checkpoints,9 RTTI classes/54 vslots/9 exports,ammo limits,CP1251 names,shell message/iuser1 branching and ABI verified. Static only; no runtime parity claimed.')

