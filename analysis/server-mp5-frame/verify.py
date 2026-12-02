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
assert e['primary']==['1005ab10','1005c390'] and not e['target_executed']
assert len(e['source_c'])==3 and len(e['ranges'])==5
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d):assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
def seq(lo,hi):return [t for a,t in sorted(ins.items())if lo<=a<hi]
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return raw(a,n).decode()
# Every conditional branch in the complete primary: detects lost cases and unordered paths.
expected_branches={
0x1005ab26:'jne 0x1005ab41',0x1005ab2f:'jne 0x1005abd8',0x1005ab43:'jne 0x1005abd8',0x1005ab50:'jne 0x1005abd8',0x1005ab66:'jbe 0x1005abd8',0x1005ab6f:'jbe 0x1005abd8',0x1005ab78:'jbe 0x1005abd8',0x1005ab9d:'jp 0x1005abd8',0x1005aba6:'je 0x1005abd8',0x1005abc5:'jne 0x1005abd8',
0x1005abdf:'je 0x1005ac6c',0x1005abf2:'jne 0x1005ac6c',0x1005ac08:'ja 0x1005ac6c',0x1005ac15:'ja 0x1005ac6c',0x1005ac22:'ja 0x1005ac6c',0x1005ac2f:'ja 0x1005ac6c',0x1005ac38:'jne 0x1005ac6c',0x1005ac41:'jne 0x1005ac6c',0x1005ac4e:'je 0x1005ac5f',
0x1005ac73:'jne 0x1005ad9c',0x1005accd:'je 0x1005ad84',0x1005ad3f:'jne 0x1005ad84',0x1005ad90:'jl 0x1005ad9c',0x1005adab:'jne 0x1005ae62',0x1005adb9:'je 0x1005ae38',0x1005adcb:'jbe 0x1005ae38',0x1005ae48:'jbe 0x1005ae62',0x1005ae4c:'jne 0x1005ae62',
0x1005ae8b:'ja 0x1005ae93',0x1005aea9:'jne 0x1005b2ac',0x1005aeb6:'jne 0x1005b2ac',0x1005aec3:'je 0x1005b2ac',0x1005aed9:'jbe 0x1005b2ac',0x1005aee8:'je 0x1005afa3',0x1005aef5:'jne 0x1005afa3',0x1005af0b:'jbe 0x1005afa3',0x1005af18:'jne 0x1005b01f',0x1005afaa:'jne 0x1005b01f',
0x1005b02b:'jbe 0x1005b0f1',0x1005b044:'je 0x1005b0f1',0x1005b053:'je 0x1005b0f1',0x1005b05c:'je 0x1005b0f1',0x1005b106:'je 0x1005b1db',0x1005b10f:'jbe 0x1005b1db',0x1005b11e:'je 0x1005b1db',0x1005b127:'jne 0x1005b1db',0x1005b13d:'jbe 0x1005b1db',0x1005b163:'ja 0x1005b16b',0x1005b17e:'jnp 0x1005b1de',0x1005b1eb:'je 0x1005b1f8',0x1005b1f2:'jb 0x1005b2ac',0x1005b208:'jbe 0x1005b2ac',0x1005b217:'je 0x1005b2ac',0x1005b220:'jne 0x1005b2ac'}
assert {a:t for a,t in ins.items()if 0x1005ab10<=a<0x1005b2b9 and t.startswith('j')and not t.startswith('jmp')}==expected_branches
for a,t in {
0x1005ab13:'and esp,0xfffffff8',0x1005ab1a:'mov esi,ecx',0x1005ab1d:'mov eax,DWORD PTR [esi+0x128]',0x1005ab23:'cmp eax,0x2',0x1005ab28:'cmp DWORD PTR [esi+0x1f0],0x0',0x1005ab35:'mov DWORD PTR [esi+0x128],0x0',0x1005ab49:'cmp DWORD PTR [esi+0x140],0x0',0x1005ab5f:'comiss xmm0,DWORD PTR [esi+0x1cc]',0x1005ab68:'comiss xmm0,DWORD PTR [esi+0x1d0]',0x1005ab71:'comiss xmm0,DWORD PTR [esi+0x1d4]',0x1005ab7a:'push 0x101aec8c',0x1005ab92:'ucomiss xmm0,DWORD PTR ds:0x101a1370',0x1005ab99:'lahf',0x1005ab9a:'test ah,0x44',0x1005ab9f:'cmp BYTE PTR [esi+0x178],0x0',0x1005abb1:'mov eax,DWORD PTR [eax+0x184]',0x1005abb7:'or eax,DWORD PTR [ecx+0x22b4]',0x1005abbd:'or eax,DWORD PTR [ecx+0x22b0]',0x1005abc3:'test al,0x40',0x1005abcb:'mov BYTE PTR [esi+0x178],0x0',
0x1005abd8:'cmp BYTE PTR [esi+0x1a4],0x0',0x1005abeb:'cmp BYTE PTR [ecx+0x1ee8],0x0',0x1005abf9:'movss xmm0,DWORD PTR [ecx+0x1ee4]',0x1005ac01:'movss xmm1,DWORD PTR [eax]',0x1005ac31:'cmp DWORD PTR [esi+0x128],0x0',0x1005ac3a:'cmp DWORD PTR [esi+0x140],0x0',0x1005ac43:'cmp BYTE PTR [esi+0x178],0x0',0x1005ac50:'mov BYTE PTR [esi+0x178],0x0',0x1005ac5f:'mov BYTE PTR [esi+0x1a4],0x0',
0x1005ac6c:'cmp DWORD PTR [esi+0x140],0x2',0x1005ac79:'push 0x0',0x1005ac7b:'push 0x80',0x1005ac83:'mov DWORD PTR [esp+0x24],0x0',0x1005ac8b:'lea eax,[esp+0x24]',0x1005ac8f:'mov DWORD PTR [esp+0x28],0x0',0x1005ac97:'mov DWORD PTR [esp+0x2c],0x0',0x1005ac9f:'mov DWORD PTR [esp+0x4],0x3f000000',0x1005aca7:'mov DWORD PTR [esp],0x3f000000',0x1005acae:'push eax',0x1005acaf:'push DWORD PTR [esi+0x160]',0x1005acc0:'add esp,0x18',0x1005acc3:'test DWORD PTR [eax+0x22b0],0x801',0x1005acd3:'inc DWORD PTR [esi+0x148]',
0x1005acdc:'mov DWORD PTR [esp+0x4],0x40000000',0x1005ace4:'mov DWORD PTR [esp],0x3e19999a',0x1005aceb:'push 0x9',0x1005aced:'push 0x5',0x1005acf5:'add esp,0x4',0x1005acf8:'movd xmm0,eax',0x1005acfc:'cvtdq2ps xmm0,xmm0',0x1005acff:'movss DWORD PTR [esp],xmm0',0x1005ad04:'push 0x9',0x1005ad06:'push 0x5',0x1005ad0e:'add esp,0x4',0x1005ad11:'movd xmm0,eax',0x1005ad1b:'cvtdq2ps xmm0,xmm0',0x1005ad21:'add eax,0x8',0x1005ad24:'movss DWORD PTR [esp],xmm0',0x1005ad29:'push eax',0x1005ad2f:'push 0x2',0x1005ad31:'push 0x0',0x1005ad39:'add esp,0x1c',0x1005ad3c:'cmp eax,0x2',0x1005ad41:'push 0xf',0x1005ad43:'push 0x0',0x1005ad4e:'add eax,0x5a',0x1005ad51:'push eax',0x1005ad58:'push 0x0',0x1005ad60:'mov DWORD PTR [esp+0x4],0x3f4ccccd',0x1005ad68:'mov DWORD PTR [esp],0x3f800000',0x1005ad6f:'push 0x101a8b30',0x1005ad74:'push 0x0',0x1005ad76:'push DWORD PTR [eax+0x20c]',0x1005ad84:'mov eax,DWORD PTR [esi+0x148]',0x1005ad8a:'cmp eax,DWORD PTR [esi+0x144]',
0x1005ad9c:'cmp DWORD PTR [esi+0x140],0x1',0x1005ada3:'movsd xmm1,QWORD PTR ds:0x101a9900',0x1005adb1:'mov ecx,DWORD PTR [esi+0x128]',0x1005adc4:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1005adcd:'cvtps2pd xmm0,xmm0',0x1005add8:'addsd xmm0,xmm1',0x1005addc:'cvtpd2ps xmm0,xmm0',0x1005ade0:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005adf4:'addsd xmm0,QWORD PTR ds:0x101a1e28',0x1005ae00:'movss DWORD PTR [esi+0x1d8],xmm0',0x1005ae16:'mov DWORD PTR [esi+0x128],0x0',0x1005ae20:'addsd xmm0,xmm1',0x1005ae28:'movss DWORD PTR [esi+0x12c],xmm0',0x1005ae41:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1005ae4a:'test ecx,ecx',0x1005ae52:'mov DWORD PTR [esi+0x140],0x2',
0x1005ae62:'mov edi,DWORD PTR [esi+0x160]',0x1005ae98:'cmp DWORD PTR [esi+0x1f0],0x0',0x1005ae9f:'cvtsd2ss xmm0,xmm0',0x1005aea3:'movss DWORD PTR [esp+0x10],xmm0',0x1005aeaf:'cmp DWORD PTR [esi+0x140],0x0',0x1005aebc:'cmp DWORD PTR [esi+0x128],0x2',0x1005aed2:'comiss xmm0,DWORD PTR [esi+0x1cc]',0x1005aedf:'mov ecx,edi',0x1005aee6:'test eax,eax',0x1005aeee:'cmp BYTE PTR [esi+0x178],0x0',0x1005af04:'comiss xmm0,DWORD PTR [esi+0x1d4]',0x1005af11:'cmp DWORD PTR [esi+0x128],0x0',0x1005af28:'mov DWORD PTR [esi+0x128],0x5',0x1005afa3:'cmp DWORD PTR [esi+0x128],0x5',0x1005b00a:'mov DWORD PTR [esi+0x128],0x0',
0x1005b01f:'movss xmm1,DWORD PTR [esp+0x10]',0x1005b025:'xorps xmm0,xmm0',0x1005b028:'comiss xmm1,xmm0',0x1005b03a:'test DWORD PTR [eax+0x1a8],0x40000',0x1005b050:'cmp eax,0x5',0x1005b059:'cmp eax,0x1',0x1005b06c:'mov DWORD PTR [esi+0x128],0x1',0x1005b0f1:'mov ecx,DWORD PTR [esi+0x160]',0x1005b0f7:'mov edi,ecx',0x1005b0fc:'test DWORD PTR [edx+0x1a8],0x40000',0x1005b10c:'comiss xmm1,xmm0',0x1005b11b:'cmp eax,0x5',0x1005b124:'cmp eax,0x1',0x1005b136:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1005b174:'xorps xmm1,xmm1',0x1005b177:'ucomiss xmm0,xmm1',0x1005b17a:'lahf',0x1005b17b:'test ah,0x44',0x1005b1bf:'mov edi,DWORD PTR [esi+0x160]',0x1005b1cf:'addss xmm0,DWORD PTR [eax]',0x1005b1d3:'movss DWORD PTR [esi+0x12c],xmm0',0x1005b1db:'xorps xmm1,xmm1',0x1005b1de:'mov eax,DWORD PTR [edi+0x4]',0x1005b1e1:'test DWORD PTR [eax+0x1a8],0x40000',0x1005b1ed:'comiss xmm1,DWORD PTR [esp+0x10]',0x1005b201:'comiss xmm0,DWORD PTR [esi+0x12c]',0x1005b214:'cmp eax,0x5',0x1005b21d:'cmp eax,0x1',0x1005b262:'fstp st(0)',0x1005b26e:'addsd xmm0,QWORD PTR ds:0x101a9900',0x1005b27a:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005b28e:'mov DWORD PTR [esi+0x128],0x0',0x1005b298:'addsd xmm0,QWORD PTR ds:0x101a1e28',0x1005b2a4:'movss DWORD PTR [esi+0x1d8],xmm0',0x1005b2ac:'mov ecx,esi',0x1005b2b8:'ret'
}.items():at(a,t)
for a,d in [(0x1005acb5,0x10119c00),(0x1005ad2a,0x10119de0),(0x1005ad7c,0x100fc9f0),(0x1005ae93,0x1016be90),(0x1005b16b,0x1016be90),(0x1005aee1,0x100f5da0),(0x1005b2ae,0x1011d560)]:rel(a,d)
assert [t for a,t in ins.items()if 0x1005ab10<=a<0x1005b2b9 and re.fullmatch(r'call DWORD PTR \[eax\+0x[0-9a-f]+\]',t)]==[
'call DWORD PTR [eax+0x130]','call DWORD PTR [eax+0x130]','call DWORD PTR [eax+0x1c0]','call DWORD PTR [eax+0x17c]','call DWORD PTR [eax+0x198]','call DWORD PTR [eax+0x178]',*['call DWORD PTR [eax+0x198]']*5]
for a,n in [(0x1005add4,15),(0x1005af26,16),(0x1005afb4,17),(0x1005b06a,13),(0x1005b188,14),(0x1005b22e,15)]:at(a,f'push {hex(n)}');at(a-2,'push 0x1');at(a-4,'push 0x0')
# Model/sequence argument separation, five exact call sites and scalar duration rounding.
for a in [0x1005af41,0x1005afc5,0x1005b085,0x1005b199,0x1005b23f]:
 at(a,'push DWORD PTR [eax+0x21c]');at(a+6,'mov eax,DWORD PTR [esi+0x4]');at(a+9,'push DWORD PTR [eax+0x20c]');at(a+15,'call DWORD PTR ds:0x10223070');at(a+21,'add esp,0x4');at(a+24,'push eax');rel(a+25,0x1000f390)
for lo,hi in [(0x1005ae6b,0x1005ae87),(0x1005b143,0x1005b15f)]:
 x=seq(lo,hi);assert [t.split(' ')[0]for t in x]==['movss','movss','mulss','mulss','addss','xorps','cvtps2pd']
for lo,hi in [(0x1005af64,0x1005afa1),(0x1005b0ab,0x1005b0f1)]:
 x=seq(lo,hi);assert any(t.startswith('fstp DWORD PTR ')for t in x)
 assert 'mulsd xmm1,QWORD PTR ds:0x101a1e48'in x and 'addsd xmm1,xmm0'in x and 'cvtpd2ps xmm0,xmm1'in x
 assert 'movss DWORD PTR [esi+0x1cc],xmm0'in x and 'addss xmm2,DWORD PTR [eax]'in x and 'movss DWORD PTR [esi+0x12c],xmm2'in x
for a,t in {0x1005afe8:'fstp DWORD PTR [esp+0x14]',0x1005aff5:'addss xmm0,DWORD PTR [eax]',0x1005aff9:'movss DWORD PTR [esi+0x1cc],xmm0',0x1005b006:'addss xmm1,DWORD PTR [eax]',0x1005b014:'movss DWORD PTR [esi+0x1d8],xmm1',0x1005b1c5:'fstp DWORD PTR [esp+0xc]'}.items():at(a,t)
assert raw(0x1005c390,6)==bytes.fromhex('b8 01 00 00 00 c3')
assert raw(0x100f5da0,12)==bytes.fromhex('33 c0 38 81 aa 03 00 00 0f 95 c0 c3')
for a,t in {0x100daf17:'mov edi,DWORD PTR [ebp+0x8]',0x100daf1a:'mov ebx,ecx',0x100daf1c:'mov ecx,edi',0x100daf20:'call DWORD PTR [eax+0x180]',0x100daf26:'mov esi,DWORD PTR [ebx+eax*4+0x2514]',0x100e2419:'mov esi,ecx',0x100e241b:'mov ecx,edi',0x100e241f:'call DWORD PTR [eax+0x180]',0x100e2425:'mov esi,DWORD PTR [esi+eax*4+0x2514]'}.items():at(a,t)
slots={int(s['offset'],16):int(s['target'],16)for s in e['vtables'][0]['slots']}
assert slots=={0x130:0x1005a550,0x158:0x1005ab10,0x178:0x1005bf40,0x17c:0x1005c0c0,0x180:0x1005c390,0x198:0x1011f5d0,0x1c0:0x1005bb60}
for off,target in slots.items():assert struct.unpack('<I',raw(0x101b4288+off,4))[0]==target
assert string(0x1021d62c)=='.?AVCMp5@@'
fields={}
for f in e['field_descriptors']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']);assert string(nm)==f['name'];fields[(f['table'],off)]=f['name']
for key,name in {('ITEM',0x128):'m_iSprintState',('ITEM',0x12c):'m_iNextSprintAnim',('ITEM',0x140):'m_iSuicideState',('ITEM',0x144):'m_iSuicideButtonsNeeded',('ITEM',0x148):'m_iSuicideButtonsPressed',('WEAPON',0x1a4):'m_bWaitingToReloadIronsights',('WEAPON',0x178):'m_bIronSights',('PLAYER',0x22b0):'m_afButtonPressed',('PLAYER',0x22b4):'m_afButtonReleased',('PLAYER',0x1ee4):'m_fPhoneCallTime',('PLAYER',0x1ee8):'m_bInPhoneCall',('PLAYER',0x3aa):'m_bJustJumped'}.items():assert fields[key]==name
assert ('WEAPON',0x1f0)not in fields
assert [q['value']for q in e['literals']]==['ironsights_toggle','weapons/mobile/punch_swing.wav']
for q in e['literals']:assert string(int(q['address'],16))==q['value']
assert [struct.unpack(q['format'],raw(int(q['address'],16),struct.calcsize(q['format'])))[0]for q in e['constants']]==[0,0.33,0.35,0.5]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h.split('typedef struct enginefuncs_s',1)[1].split('} enginefuncs_t',1)[0]
names=[m[1]for line in h.splitlines()if(m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',line))]
assert [names[(a-0x10222f48)//4]for a in [0x1022302c,0x10223070,0x102230b0]]==['pfnCVarGetFloat','pfnGetModelPtr','pfnRandomLong']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions'];assert {q['address']for q in notes}=={'0x'+a for a in e['primary']}
assert all((R/p).is_file()for q in notes for p in q['evidence_paths'])
print(f'PASS MP5 frame: 2 primary + 1 support C / 5 ASM / {rows} byte rows; {len(expected_branches)} conditional branches, state/timer order, native FP, RNG/effect ABI, shared tail and inventory index verified. Static only.')
