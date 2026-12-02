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
assert e['primary']=='10012550 1000fd40 10011730 10010cc0 10012370 10010960'.split()
assert len(e['source_c'])==len(e['ranges'])==14
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,216,303,37,15]
v,=e['vtables'];at=0x101a4310;assert int(v['address'],16)==at and v['rtti']=='.?AVCFuncTrainButts@@'
assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in ['CFuncTrainButts','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity']]
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(at+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={8:0x1000e1f0,0x2c:0x10011730,0x30:0x1000df90,0x34:0x10102480,0x38:0x10102b20,0x3c:0x10102890,0x40:0x10010960,0xd0:0x1000db80,0xe0:0x1000e2a0,0xe8:0x10012370}
for off,fn in slots.items():assert struct.unpack('<I',raw(at+off,4))[0]==fn
col=struct.unpack('<I',raw(at-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
ent,=e['save_tables'];assert ent['name']=='ENTVARS_SELECTED'
ef={'classname':(1,0,0),'origin':(8,8,0),'model':(16,0xb8,1),'mins':(7,0xdc,1),'maxs':(7,0xe8,1),'solid':(10,0x10c,0),'movetype':(10,0x108,0),'iuser1':(10,0x248,0),'iuser2':(10,0x24c,0),'iuser3':(10,0x250,0),'fuser1':(0,0x258,0),'vuser1':(7,0x268,0)}
assert {f['name']for f in ent['fields']}==set(ef)
for f in ent['fields']:
 assert(f['type_id'],int(f['offset'],16),f['flags'])==ef[f['name']] and f['count']==1
 ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),1,f['flags'])
 assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
factory=bytes.fromhex('558bec568b750889750885f67513ff159c2f221085c074068db0800000008975088b8e0c02000085c974078b417c85c07527688001000051ff154430221083c40889450885c0740cc70010431a108970045e5dc333c08970045e5dc3')
assert len(factory)==92 and raw(0x1000fd40,92)==factory
assert raw(0x10012550,5)==bytes.fromhex('e9ebd7ffff')
assert raw(0x10010960,15)==bytes.fromhex('8b491485c974058b01ff504033c0c3')
anchors={0x10011737:'c7800801000007000000',0x10011744:'c7800c01000000000000',0x10011769:'ff15502f2210',
 0x10011772:'8d81e8000000508d81dc0000005051',0x10011786:'8b470483c0085057',
 0x10011799:'8b814802000083e800742e83e801741783e801753e',
 0x100117ae:'660f6e81500200000f5bc0f30f584110',0x100117c0:'660f6e81500200000f5bc0f30f58410c',
 0x100117d2:'660f6e81500200000f5bc0f30f584108',0x100117e2:'f30f2cc089814c020000',
 0x100117f1:'f30f7e4108660fd681680200008b4110898170020000c3',
 0x10010cc0:'558bec83ec0c568bf1',0x10010ccc:'8b824802000083e800746e83e801743983e8010f85b4000000',
 0x10010cf5:'0f2fc17614',0x10010d25:'0f2fc17614',0x10010d55:'0f2fc17614',
 0x10010cfa:'f30f108258020000f30f58c1f30f1142108b5604',
 0x10010d2a:'f30f108258020000f30f58c1f30f11420c8b5604',
 0x10010d5a:'f30f108258020000f30f58c1f30f1142088b5604',
 0x10010d73:'660f6e8a500200000f5bc90f2fc17216',
 0x10010d83:'f30f7e8268020000660fd642088b8270020000894210',
 0x10010d99:'8b4e0483ec10660f6e81500200008b81480200000f5bc0f30f114485f4',
 0x10010db8:'f30f1081580200008bcef30f1144240c',
 0x10010dc8:'f30f1045f4f30f1100f30f1045f8f30f114004f30f1045fcf30f114008',
 0x10012373:'837d0800568bf17414',0x1001237f:'c70424cdcccc3dff5008c74678c00c0110',0x10012392:'c21000',
 0x101025e7:'c74178e0261010',0x101025f7:'c21000',0x1011a042:'ff155c2f2210',0x1011a017:'ff15b82f2210'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x10011781:0x1011a030,0x1001178e:0x10119fe0,0x10010de5:0x101025c0}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target
observed={}
for q in e['ranges']:
 if q['entry'][2:]not in e['primary']:continue
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):.*\bcall\s+0x([0-9a-f]+)\s*$',line)
  if m:observed[int(m[1],16)]=int(m[2],16)
assert observed==calls


exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
ex={'func_trainbutts':(600,0x10012550),'?PropThink@CFuncTrainButts@@QAEXXZ':(232,0x10010cc0)}
assert {q['name']for q in e['exports']}==set(ex)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==ex[q['name']][0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==ex[q['name']][1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnSetSize','pfnSetOrigin']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==6 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 14 C / 14 ASM / {rows} byte rows / 12 save fields / 1 RTTI owner / 2 PE exports / 6 cards; static only')

