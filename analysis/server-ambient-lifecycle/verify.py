from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
ss=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in ss:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for q in e['source_c']+e['support_documents']:assert sha(R/q['path'])==q['sha256']
rows=0
for q in e['ranges']:
 p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
 assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
 for line in p.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs);rows+=1
 assert pos==hi
for q in e['raw']:
 bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs

assert e['target_executed'] is False
assert e['primary']==['100fe830','100fd680','100fcef0','100fe6b0','100fddf0','100fd650','100fccc0']
assert len(e['source_c'])==len(e['ranges'])==17
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[304,357,1405,95,49,15,558]
v,=e['vtables'];assert v['address']=='0x101de4fc' and v['rtti']=='.?AVCAmbientGeneric@@'
assert [q['name']for q in v['bases']]==['.?AVCAmbientGeneric@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101de4fc+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0x2c:0x100fe830,0x30:0x100fd680,0x34:0x100fcef0,0x38:0x100fe6b0,0x3c:0x100fddf0,0x40:0x100fd650,0xe0:0x1000e2a0,0xe8:0x1000e2e0}.items():assert struct.unpack('<I',raw(0x101de4fc+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101de4f8,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
own,ent=e['save_tables'];assert own['name']=='CAmbientGeneric' and own['address']=='0x10219978'
expected=[('m_flAttenuation',0,0xdc,1,0),('m_fActive',12,0x144,1,0),('m_fLooping',12,0x148,1,0),('m_iChannel',10,0x150,1,0),('m_pPlayFrom',6,0x14c,1,0),('m_dpv',14,0xe0,100,0)]
assert [(f['name'],f['type_id'],int(f['offset'],16),f['count'],f['flags'])for f in own['fields']]==expected
assert ent['name']=='ENTVARS_SELECTED'
ent_expected={'classname':(1,0,0),'origin':(8,8,0),'solid':(10,0x10c,0),'movetype':(10,0x108,0),'health':(0,0x164,0),'spawnflags':(10,0x1a4,0),'target':(1,0x1cc,1),'targetname':(1,0x1d0,1),'message':(1,0x1d8,0)}
assert {f['name']for f in ent['fields']}==set(ent_expected)
for f in ent['fields']:assert (f['type_id'],int(f['offset'],16),f['flags'])==ent_expected[f['name']] and f['count']==1
for t in e['save_tables']:
 for f in t['fields']:
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
members='preset pitchrun pitchstart spinup spindown volrun volstart fadein fadeout lfotype lforate lfomodpitch lfomodvol cspinup cspincount pitch spinupsav spindownsav pitchfrac vol fadeinsav fadeoutsav volfrac lfofrac lfomult'.split()
assert e['modulation_layout']==[dict(offset=hex(0xe0+4*i),name=n)for i,n in enumerate(members)]
assert len(e['presets'])==27
for i,q in enumerate(e['presets'],1):
 a=0x10218e84+100*i;assert q['index']==i and int(q['address'],16)==a
 assert q['values']==dict(zip(members,struct.unpack('<25i',raw(a,100))))
 assert q['values']['preset']==i and all(q['values'][n]==0 for n in members[14:])
assert len(e['literals'])==17
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals'][3:]]=='channel preset pitch pitchstart spinup spindown volstart fadein fadeout lfotype lforate lfomodpitch lfomodvol cspinup'.split()
assert raw(0x101a1ee0,4)==struct.pack('<f',10.0) and raw(0x101a46f0,8)==struct.pack('<d',.01)
anchors={
 0x100fe83d:'a801',0x100fe84d:'a802',0x100fe85d:'a8047510a808740c',
 0x100fe841:'c786dc00000000000000',0x100fe851:'c786dc00000000000040',
 0x100fe865:'c786dc000000cdcc4c3f',0x100fe871:'c786dc0000000000a03f',
 0x100fe8a1:'83f9017259',0x100fe8bf:'c7467870d80f10',0x100fe8d0:'c78680000000b0f90f10',
 0x100fe8da:'c7864401000000000000',0x100fe8eb:'c1e805f7d083e001',0x100fe8f3:'898648010000',
 0x100fe8fc:'ff6030',0x100fe93d:'6a04ff153c302210',0x100fe94c:'c70424cdcccc3d',0x100fe953:'ff5008',0x100fe957:'c74678e0281010',
 0x100fd6ac:'83f901760e803f217409',0x100fd6c9:'f680a401000010',0x100fd6d2:'83be4801000000',
 0x100fd6db:'c7864401000001000000',0x100fd730:'6a01ff153c302210',0x100fd746:'89864c010000',
 0x100fd74c:'83be4401000000',0x100fd759:'83be4c01000000',0x100fd765:'f681a401000040',
 0x100fd77f:'6800010000',0x100fd795:'f30fe6c0',0x100fd799:'f20f5905f0461a10',
 0x100fd7bf:'c70424cdcccc3d',0x100fd7d1:'c7467800ed0f10',0x100fd7d8:'c70424cdcccc3d',
 0x100fcf39:'898650010000',0x100fcf88:'8986e0000000',0x100fcfea:'3dff0000007e11',
 0x100fd04b:'3dff0000007e11',0x100fd193:'83f80a7e07',0x100fd1a6:'8d048003c08986f8000000',
 0x100fd2dc:'83f8040f8e6b010000',0x100fd2e5:'c7860401000002000000',0x100fd31a:'3de80300007e07',
 0x100fd32f:'c1e008898608010000',0x100fd369:'83f8647e18',0x100fd3c9:'83f8647e18',0x100fd425:'83f8647e18',
 0x100fd450:'c7470c01000000',0x100fd45e:'578bce',
 0x100fccd5:'f30f5905e01e1a10',0x100fccdd:'f30f2cc8',
 0x100fcd1a:'85c00f84c300000083f81b0f8fba000000',0x100fcd2b:'6bc064b919000000',
 0x100fcd38:'8db0848e2110f3a5',0x100fcdbe:'c1e008',0x100fcdf1:'c7830001000000000000',
 0x100fce05:'898b2c010000',0x100fce11:'89bbec000000',0x100fce17:'c783f000000000000000',
 0x100fce4e:'c7833c01000000000000',0x100fce58:'c1e008',0x100fce75:'c7831801000001000000',
 0x100fce9e:'f7bb14010000',0x100fceb0:'0f4fc1',0x100fcede:'c7831c01000065000000',
 0x100fe6d2:'6a066878992110',0x100fde07:'8b4d086a066878992110566818e61d10',
 0x100fd650:'8b491485c974058b01ff504033c0c3',0x10116a34:'ff254c2f2210',
 0x101185a8:'68bc541e10',0x1000e1fa:'6a0051f30f110424ff5004'}
for a in [0x100fd0d3,0x100fd150,0x100fd216,0x100fd293]:anchors[a]='b8650000002bc1c1e0068bc8'
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fe8c6:0x10017ad0,0x100fd6b7:0x10116a30,0x100fd6c1:0x100fccc0,0x100fd6ff:0x10118590,0x100fd7b2:0x101182b0,
 0x100fd461:0x1000dba0,0x100fe6bb:0x10018000,0x100fe6f4:0x1011adc0,0x100fe704:0x1011adc0,0x100fddf9:0x10017f30,0x100fde17:0x10117010,
 0x10118599:0x10118980,0x101185b0:0x10118480}
for a in [0x100fcf31,0x100fcf80,0x100fcfcf,0x100fd030,0x100fd091,0x100fd10e,0x100fd18b,0x100fd1d4,0x100fd251,0x100fd2ce,0x100fd312,0x100fd35b,0x100fd3bb,0x100fd417]:calls[a]=0x1016b55e
for a in [0x100fd021,0x100fd082,0x100fd0ff,0x100fd17c,0x100fd1c5,0x100fd242,0x100fd2bf,0x100fd303,0x100fd34c,0x100fd3ac,0x100fd408]:calls[a]=0x1000aba0
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
assert raw(0x101e54bc,11)==b'targetname\0'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnPrecacheSound','pfnAlertMessage']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==7 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 17 C / 17 ASM / {rows} byte rows / 15 save fields / 27 presets / 7 cards; static only')

