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
assert e['primary']=='10035df0 10036620 10036540 10031dd0 10031f00'.split()
assert not e['target_executed']
assert e['exports']==[dict(name='?VP70Shoot@CDualWeapon@@QAEXXZ',entry='0x10036620',ordinal=356)]
for a,x in [(0x101a1e18,.25),(0x101a1e68,.8),(0x101a1e10,.2),(0x101ae088,.027)]:assert struct.unpack('<d',raw(a,8))[0]==x
for a,x in [(0x101ab670,40),(0x101a1f28,200),(0x101ab674,220),(0x101a1eec,20),(0x101a1f14,80),(0x101a1380,2),(0x101a9724,5)]:assert struct.unpack('<f',raw(a,4))[0]==x
assert struct.unpack('<I',raw(0x101a4da8+0x104,4))[0]==0x1000d5a0
assert struct.unpack('<I',raw(0x101a4da8+0x228,4))[0]==0x100e01e0
def remap(table,n,indices):
 ptrs=struct.unpack('<'+str(n)+'I',raw(table,n*4));return [ptrs[i] for i in raw(indices,21)]
cooldown=remap(0x10031e4c,11,0x10031e78)
expected={2:(0x10031dea,1),3:(0x10031df0,.2),5:(0x10031dfa,1.2),6:(0x10031e04,.8),7:(0x10031e0e,.25),12:(0x10031e2c,.9),14:(0x10031e36,.07),16:(0x10031e22,1.5),19:(0x10031e18,.55),21:(0x10031e2c,.9)}
for i,a in enumerate(cooldown,1):
 target,value=expected.get(i,(0x10031e40,.5));assert a==target
 if value==1:at(a,'fld1')
 else:
  assert raw(a,2)==b'\xd9\x05';ptr=struct.unpack('<I',raw(a+2,4))[0];assert raw(ptr,4)==struct.pack('<f',value)
 at(a+(2 if value==1 else 6)+1,'ret 0x4')
model_common={3:'glock/v_glock',6:'switchblade/v_switchblade',7:'p345/v_p345',12:'nightstick/v_nightstick',16:'branch/v_branch',19:'vp70/v_vp70',21:'revolver/v_revolver'}
for mode,table,n,indices in [(1,0x10031fe8,9,0x1003200c),(0,0x10032024,13,0x10032058)]:
 mapping=dict(model_common)
 if not mode:mapping.update({1:'flashlight/v_flashlight',2:'mobile/v_mobile',10:'lantern/v_lantern',13:'flare/v_flare'})
 for i,a in enumerate(remap(table,n,indices),1):
  assert raw(a,2)==b'\x5e\xb8';ptr=struct.unpack('<I',raw(a+2,4))[0]
  path='models/weapons/'+mapping[i]+'.mdl' if i in mapping else 'models/null.mdl'
  assert raw(ptr,len(path)+1)==path.encode()+b'\0'
  at(a+8,'ret 0x8')
anchors={
0x10035df3:'mov al,BYTE PTR [ebp+0x8]',0x10035df9:'mov BYTE PTR [esi+0x1fc],al',0x10035dff:'cmp DWORD PTR [esi+0x128],0x0',0x10035e0c:'cmp DWORD PTR ds:0x102119d0,0x0',0x10035e29:'test edx,0x40000',0x10035e35:'test edx,0x200',0x10035e41:'mov edx,DWORD PTR [ecx+0x22b0]',0x10035e4b:'test dl,0x1',0x10035e65:'comiss xmm0,xmm1',0x10035e68:'ja 0x10035f2e',0x10035e6e:'cmp DWORD PTR [ecx+0x5dc],0x0',0x10035e75:'jg 0x10035edb',0x10035e77:'comiss xmm1,DWORD PTR ds:0x102119ac',0x10035e7e:'jbe 0x10035f2e',0x10035e88:'call DWORD PTR [eax+0x190]',0x10035e9c:'addsd xmm0,QWORD PTR ds:0x101a1e18',0x10035ea8:'movss DWORD PTR ds:0x102119ac,xmm0',0x10035eb4:'test edx,0x800',0x10035ed0:'ja 0x10035f2e',0x10035ed2:'cmp DWORD PTR [ecx+0x5e0],0x0',0x10035ed9:'jle 0x10035ee4',0x10035edb:'cmp DWORD PTR [edi+0x1c4],0x3',0x10035ee4:'comiss xmm1,DWORD PTR [esi+0x1b0]',0x10035eeb:'jbe 0x10035f2e',0x10035ef1:'call DWORD PTR [eax+0x190]',0x10035f04:'addsd xmm0,QWORD PTR ds:0x101a1e68',0x10035f10:'movss DWORD PTR [esi+0x1b0],xmm0',0x10035f1f:'mov DWORD PTR [esi+0x1f8],0x0',
0x10036629:'cmp DWORD PTR [esi+0x128],0x0',0x10036636:'cmp DWORD PTR ds:0x102119d0,0x0',0x10036652:'test ecx,0x40000',0x1003665e:'test ecx,0x200',0x10036674:'cmp DWORD PTR [eax+0x5dc],0x0',0x100366c2:'cmp DWORD PTR [eax+0x5e0],0x0',0x100366c9:'jmp 0x1003667b',0x10036686:'comiss xmm0,DWORD PTR ds:0x102119ac',0x1003668d:'jbe 0x10036df7',0x10036697:'call DWORD PTR [eax+0x190]',0x100366a9:'addsd xmm0,QWORD PTR ds:0x101a1e18',0x100366b5:'movss DWORD PTR ds:0x102119ac,xmm0',0x100366cb:'cmp DWORD PTR [edx+0x1c4],0x3',0x100366df:'jbe 0x10036df7',0x100366e9:'call DWORD PTR [eax+0x190]',0x100366fb:'addsd xmm0,QWORD PTR ds:0x101a1e68',
0x1003675d:'push 0x1',0x100367a1:'push DWORD PTR [esi+0x21c]',0x100367f4:'mov eax,DWORD PTR [esi+0x4]',0x1003683e:'subss xmm5,DWORD PTR [ebp-0x8]',0x10036843:'subss xmm4,xmm6',0x10036855:'subss xmm0,xmm7',0x1003685e:'movss xmm0,DWORD PTR [eax+0x54]',0x10036882:'push 0x1',0x100368c6:'push DWORD PTR [esi+0x21c]',0x10036963:'addss xmm5,DWORD PTR [ebp-0x8]',0x10036968:'addss xmm4,xmm6',0x1003697a:'addss xmm0,xmm7',0x10036983:'movss xmm0,DWORD PTR [eax+0x54]',0x1003699a:'add esp,0x14',0x100369a4:'jne 0x10036a18',0x100369b7:'push DWORD PTR ds:0x10226490',0x100369bd:'push 0x1',0x100369db:'push 0x101ab5e4',0x100369e6:'push 0x1',0x100369f3:'push 0x0',0x100369f5:'push DWORD PTR [esi+0x200]',0x10036a07:'push 0x0',
0x10036a18:'push 0x2',0x10036a1a:'push 0x0',0x10036a1c:'call DWORD PTR ds:0x102230b0',0x10036a37:'mov DWORD PTR [esp+0x8],0xbf800000',0x10036a44:'mov DWORD PTR [esp+0x8],0x3f800000',0x10036a4c:'mov DWORD PTR [esp+0x4],0x3f800000',0x10036a54:'mov DWORD PTR [esp],0xbf800000',0x10036a60:'mov DWORD PTR [esp+0x8],0x3f800000',0x10036a68:'mov DWORD PTR [esp+0x4],0x3f800000',0x10036a70:'mov DWORD PTR [esp],0x3f800000',0x10036a8b:'test DWORD PTR [eax+0x1a8],0x4000',0x10036aca:'mov DWORD PTR [esp+0xc],0x40000000',0x10036ad2:'movss DWORD PTR [esp+0x8],xmm2',0x10036ad8:'movss DWORD PTR [esp+0x4],xmm0',0x10036ade:'movss DWORD PTR [esp],xmm1',0x10036af2:'push 0x5',0x10036b02:'or DWORD PTR [eax+0x118],0x2',
0x10036b57:'call DWORD PTR [eax+0x228]',0x10036b67:'mov DWORD PTR [esp],0x3e31d0d4',0x10036b81:'mov DWORD PTR [esi+0x19c],0x40000000',0x10036b8b:'mov ecx,DWORD PTR [eax+0x2288]',0x10036b91:'mov eax,DWORD PTR [eax+0x4]',0x10036b94:'push ecx',0x10036b95:'push eax',0x10036b9e:'push DWORD PTR [esi+0x210]',0x10036ba6:'push DWORD PTR [esi+0x218]',0x10036bac:'push 0x2',0x10036bae:'push 0x3',0x10036bb5:'mov DWORD PTR [esp+0xc],0x46000000',0x10036bfd:'push 0x1',0x10036c17:'lea eax,[ebp-0x38]',0x10036c1a:'mov ecx,DWORD PTR [esi+0x160]',
0x10036c40:'movss DWORD PTR ds:0x102119b0,xmm0',0x10036c48:'jmp 0x10036c52',0x10036c4a:'movss DWORD PTR [esi+0x1d8],xmm0',0x10036c59:'mov DWORD PTR [esp],0x40400000',0x10036c65:'push 0xa',0x10036c67:'push 0x0',0x10036c69:'call DWORD PTR ds:0x102230b0',0x10036c78:'mov eax,DWORD PTR [ecx]',0x10036c7a:'push 0x1',0x10036c7c:'push ecx',0x10036c7d:'sub esp,0xc',0x10036c80:'push esp',0x10036c81:'call DWORD PTR [eax+0x104]',0x10036c87:'push 0x1',0x10036c89:'push 0x0',0x10036c8b:'push 0x101aded4',0x10036c9b:'add esp,0x20',0x10036c9e:'mov DWORD PTR [eax+0x2298],0x1',0x10036cba:'addsd xmm0,QWORD PTR ds:0x101a1e10',0x10036cc6:'movss DWORD PTR [eax+0x22a0],xmm0',
0x10036cdb:'mov cl,BYTE PTR [eax+0x21ea]',0x10036ce5:'jne 0x10036ced',0x10036ce7:'dec DWORD PTR [eax+0x5dc]',0x10036ced:'push DWORD PTR [esi+0x204]',0x10036cff:'fadd DWORD PTR [eax]',0x10036d01:'fstp DWORD PTR [esi+0x1cc]',0x10036d0b:'jne 0x10036d13',0x10036d0d:'dec DWORD PTR [eax+0x5e0]',0x10036d13:'push DWORD PTR [esi+0x200]',0x10036d25:'fadd DWORD PTR [eax]',0x10036d27:'fstp DWORD PTR [esi+0x1d0]',0x10036d3d:'push 0x4',0x10036d45:'mov ecx,0x102118c0',0x10036d55:'push 0x0',0x10036d57:'push 0x1',0x10036d59:'push 0x4',0x10036d5b:'call DWORD PTR [eax+0x198]',0x10036d7b:'push DWORD PTR ds:0x10226614',0x10036d81:'push 0x1',0x10036d89:'push 0x0',0x10036d9a:'inc DWORD PTR [esi+0x1f8]',0x10036da0:'cmp DWORD PTR [esi+0x1f8],0x3',0x10036da7:'jge 0x10036df7',0x10036db7:'mov DWORD PTR [esp],0x3cdd2f1b',0x10036dbe:'call DWORD PTR [eax+0x8]',0x10036dc1:'mov DWORD PTR [esi+0x78],0x10036620',0x10036dd9:'mov DWORD PTR ds:0x102119d8,0xb',0x10036de3:'addsd xmm0,QWORD PTR ds:0x101ae088',0x10036def:'movss DWORD PTR ds:0x102119dc,xmm0',
0x10039170:'call 0x10036620',0x10039175:'mov DWORD PTR [esi+0x118],0x0',
0x10036545:'mov ebx,0x2514',0x10036564:'call DWORD PTR [eax+0x174]',0x10036574:'cmp ecx,DWORD PTR [edi+0x204]',0x10036582:'mov ecx,DWORD PTR [ecx+0x5dc]',0x10036588:'mov DWORD PTR [eax+0x1e4],ecx',0x1003658e:'mov esi,DWORD PTR [esi+0x164]',0x10036598:'add ebx,0x4',0x1003659b:'cmp ebx,0x252c',0x100365a1:'jl 0x10036550',0x100365a3:'mov ebx,0x2514',0x100365c4:'call DWORD PTR [eax+0x174]',0x100365d4:'cmp ecx,DWORD PTR [edi+0x200]',0x100365e2:'mov ecx,DWORD PTR [ecx+0x5e0]',0x100365e8:'mov DWORD PTR [eax+0x1e4],ecx',0x100365ee:'mov esi,DWORD PTR [esi+0x164]',0x100365fb:'cmp ebx,0x252c',0x10036601:'jl 0x100365b0',0x10036606:'ret',
0x10031dd6:'dec eax',0x10031dd7:'cmp eax,0x14',0x10031dda:'ja 0x10031e40',0x10031f03:'mov ecx,DWORD PTR [ecx+0x160]',0x10031f0a:'mov bl,BYTE PTR [ebp+0xc]',0x10031f1b:'mov ecx,DWORD PTR [eax+0x16c]',0x10031f23:'je 0x10031f38',0x10031f2c:'mov eax,DWORD PTR [eax+0x98]',0x10031f32:'add eax,ecx',0x10031f3b:'cmp eax,0x14',0x10031f3e:'ja 0x10031fdd',0x10031f46:'je 0x10031f56',0x10031f35:'ret 0x8',
}
for a,t in anchors.items():at(a,t)
calls=[(0x10036995,0x1011cf70),(0x100369fb,0x10031f00),(0x10036a7d,0x100f91b0),(0x10036ae4,0x10119de0),(0x10036af4,0x100f2a50),(0x10036b43,0x10119320),(0x10036b6f,0x100dfea0),(0x10036c21,0x10088ca0),(0x10036c60,0x100f9100),(0x10036c90,0x10116a40),(0x10036cf5,0x10031dd0),(0x10036d1b,0x10031dd0),(0x10036d2f,0x10036540),(0x10036d4a,0x10038f10)]
for a,d in calls+[(0x10035f29,0x10036620),(0x10031f12,0x100e0310),(0x10039170,0x10036620)]:rel(a,d)
body={a:t for a,t in ins.items()if 0x10036620<=a<0x10036dfc}
assert [(a,int(t[5:],16))for a,t in body.items()if t.startswith('call 0x')]==calls
assert not any('0x22b0' in t for t in body.values())
assert [a for a,t in body.items()if t=='ret']==[0x100366c1,0x10036713,0x10036dcc,0x10036dfb]
assert not any('0x1f8' in t for a,t in body.items()if a<0x10036d9a)
# Native argument areas, including the 3 by-value vectors, remain byte-pinned above.
for a,t in [(0x10036b96,'mov eax,DWORD PTR [esi+0x18c]'),(0x10036bc2,'mov eax,DWORD PTR [esi+0x190]'),(0x10036bcb,'mov eax,DWORD PTR [esi+0x194]'),(0x100dfebe,'ret 0x8')]:at(a,t)
assert any(t=='ret 0x44' for a,t in ins.items()if 0x10088ca0<=a<0x10089700)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert len(notes)==5 and {q['address'][2:]for q in notes}==set(e['primary'])
old=(P/'prior-review.txt').read_text(encoding='utf8');assert old.startswith('[REVIEW server:0x10036620]')
for p in re.findall(r'^  Основание: (.+)$',old,re.M):assert p in next(q for q in notes if q['address']=='0x10036620')['evidence_paths']
print(f'PASS Dual VP70: 16 C / 16 ASM / {rows} byte rows; 4 new + 1 refined; shot ABI, mode gates, tables, clip sync and deferred overwrite')
