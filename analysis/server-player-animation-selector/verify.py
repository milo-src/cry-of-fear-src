"""Read-only verification with independent PE mapping and all native branch checks."""
from pathlib import Path
import hashlib,json,re,struct
ROOT=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes();h=lambda x:hashlib.sha256(x).hexdigest();v=lambda x:int(x,16)
assert h(b)==e['sha256'] and not e['target_executed']
nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];os=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
sections=[struct.unpack_from('<4I',b,nt+24+os+i*40+8)for i in range(n)]
def raw(a,n):
 for vs,rva,sz,off in sections:
  d=a-base-rva
  if 0<=d and d+n<=sz:return b[off+d:off+d+n]
 raise ValueError(hex(a))
refs=e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['pending_baseline']]
for r in refs:assert h((ROOT/r['path']).read_bytes())==r['sha256'],r['path']
rows=0
for r in e['ranges']:
 a=v(r['start']);end=v(r['end_exclusive']);pos=a;assert h(raw(a,end-a))==r['binary_range_sha256']
 for line in (ROOT/r['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16);x=bytes.fromhex(m[2]);assert at==pos and raw(at,len(x))==x;pos+=len(x);rows+=1
 assert pos==end
for r in e['raw']:
 x=bytes.fromhex(r['bytes_hex']);off=v(r['file_offset']);assert raw(v(r['address']),len(x))==x and h(x)==r['sha256'] and b[off:off+len(x)]==x
for table in e['save_tables']:
 for i,r in enumerate(table['fields']):
  ty,nm,off,c,fl=struct.unpack('<IIIhh',raw(v(table['address'])+16*i,16))
  assert(ty,off,c,fl)==(r['type_id'],v(r['offset']),r['count'],r['flags'])
  assert raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'

for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20))
 assert col==v(t['col']) and raw(f[3]+8,len(t['rtti_name'])+1)==t['rtti_name'].encode()+b'\0'
 for r in t['slots']:assert struct.unpack('<I',raw(v(t['address'])+v(r['offset']),4))[0]==v(r['target'])
names=re.findall(r'\(\*(pfn\w+)\s*\)',(ROOT/e['api_binding']['header']['path']).read_text().split('typedef struct enginefuncs_s',1)[1])
for r in e['api_binding']['slots']:assert names[r['slot']]==r['name'] and v(r['address'])==v(e['api_binding']['base'])+4*r['slot']



# Independent semantic bindings; no imports from capture or writer.
assert e['primary']==['100f2a50','100e03a0'] and len(e['vtables'])==1
vt=e['vtables'][0];assert(vt['class_name'],vt['address'],vt['col'],vt['rtti_name'])==('CBasePlayer','0x101a4da8','0x101f8a7c','.?AVCBasePlayer@@')
assert struct.unpack('<I',raw(0x101a4da8+0xbc,4))[0]==0x10013560
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('velocity',0x20),('sequence',0x12c),('frame',0x134),('animtime',0x138),('framerate',0x13c),('flags',0x1a8),('fuser3',0x260),('health',0x164),('deadflag',0x174)]:assert v(fields['ENTVARS'][name]['offset'])==off
for name,off in [('m_pActiveItem',0x252c),('m_bWaitingToFall',0x50c)]:assert v(fields['PLAYER'][name]['offset'])==off
assert v(fields['ITEM']['m_iId']['offset'])==0x168
for name,off in [('m_flFrameRate',0xec),('m_flGroundSpeed',0xf0),('m_flLastEventCheck',0xf4),('m_fSequenceFinished',0xf8),('m_fSequenceLoops',0xfc)]:assert v(fields['ANIMATING'][name]['offset'])==off
assert sum(len(t['fields'])for t in e['save_tables'])==362
progdefs=(ROOT/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
assert re.search(r'int\s+sequence;.*?int\s+gaitsequence;.*?float\s+frame;',progdefs,re.S)
assert v(fields['ENTVARS']['frame']['offset'])-v(fields['ENTVARS']['sequence']['offset'])==8
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
expected=[(0x101a1eb8,4.0),(0x101a1380,2.0),(0x101bb130,25.0),(0x101a1ee0,10.0),(0x101a1370,0.0),(0x101a1390,1.0)]
assert [(v(x['address']),x['value'])for x in e['float_constants']]==expected
for a,value in expected:assert struct.unpack('<f',raw(a,4))[0]==value
api={r['address']:r['name']for r in e['api_binding']['slots']};assert names[143]=='pfnGetPlayerAuthId' and api['0x10223070']=='pfnGetModelPtr'
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes'] and not e['messages']
# Independently decode all 26 switch entries including holes/default.
targets=[0x100e040f,0x100e03f7,0x100e03d3,0x100e044b,0x100e043f,0x100e03eb,0x100e041b,0x100e03df,0x100e0427,0x100e0457,0x100e0433,0x100e0403,0x100e0463,0x100e046f]
indices=[0,1,2,13,3,1,4,5,6,7,8,13,9,13,6,13,10,11,13,1,0,13,13,13,5,12]
labels=['radio_idle','pistol_idle','shotgun_idle','switchblade_idle','syringe_idle','m16_idle','branch_idle','rifle_idle','nightstick_idle','tmp_idle','sledgehammer_idle','vp70_idle','mp5_idle','idle']
assert list(struct.unpack('<14I',raw(0x100e047c,56)))==targets and list(raw(0x100e04b4,26))==indices
ws=e['weapon_switch'];assert ws['jump_targets']==[hex(x)for x in targets] and ws['default_target']=='0x100e046f'
assert ws['index_base']=='0x100e04b4' and ws['jump_base']=='0x100e047c' and len(ws['cases'])==26
for i,slot in enumerate(indices):
 t=targets[slot];q=raw(t,12);assert q[0]==0xb8 and q[5:7]==b'\x50\xe8' and q[11]==0xc3
 label=struct.unpack('<I',q[1:5])[0];assert raw(label,len(labels[slot])+1)==labels[slot].encode()+b'\0'
 assert t+11+struct.unpack('<i',q[7:11])[0]==0x1000e9b0
 assert ws['cases'][i]==dict(weapon_id=i+2,dispatch_index=slot,target=hex(t),literal=hex(label),label=labels[slot])
# Critical raw branches/ABI, independent of disassembly text.
anchors={0x100f2a67:'0f2e05b81e1a109ff6c4440f8b7e020000',0x100f2a78:'80be0005000001',0x100f2a8e:'0f2f000f875f020000',0x100f2a97:'80be9803000000741c',0x100f2aa0:'c78330010000ffffffff',0x100f2aad:'c7802c010000ffffffff',0x100f2ab7:'e928020000',0x100f2ac6:'f30f59c0f30f59c9f30f58c1',0x100f2ad8:'660f2ec87706f20f51c0',0x100f2b06:'0f2fc17711',0x100f2b0b:'0f2e0d30b11b109ff6c4440f8aa3010000',0x100f2b1c:'8d8e98260000',0x100f2b2f:'38860c050000',0x100f2b3f:'ff90bc000000',0x100f2b53:'0f2f05e01e1a107676',0x100f2b65:'f7c1000004007413',0x100f2b86:'f7c100000800',0x100f2bfe:'85ff782785c97823',0x100f2c1a:'0f2f86040500007606',0x100f2c2c:'f780a801000000400000',0x100f2c44:'0f2f05e01e1a10',0x100f2c97:'85c07824',0x100f2cb0:'0f2f86040500007606',0x100f2cc2:'39b92c010000742c',0x100f2cd7:'0f2f00771a',0x100f2cdc:'89b92c0100008bce',0x100f2ce7:'c7803401000000000000',0x100f2cfc:'c20400',0x100e03a0:'80b99803000000740483c8ffc3',0x100e03ad:'8b812c2500008b8068010000',0x100e03b9:'83c0fe83f8190f87aa000000',0x100e03c5:'0fb680b4040e10ff24857c040e10'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100f2a50');assert not re.search(r'\[ebp\+0x',a) and a.count('call   0x100e03a0')==5 and a.count('call   0x1000e9e0')==1
assert a.index('[ebx+0x260]')<a.index('[esi+0x500]')<a.index('[esi+0x398]')<a.index('[esi+0x2698]')<a.index('[esi+0x50c]')<a.index('call   DWORD PTR [eax+0xbc]')
assert a.count('call   0x1000e9b0')==8
assert 'mov    DWORD PTR [esi+0x4f4]'not in a and 'mov    DWORD PTR [esi+0x504]'not in a
z=asm('100e03a0');assert not re.search(r'\[e[bs]p\+',z) and z.count('call   0x1000e9b0')==14
# Primary export absence and all retained native references.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
assert e['exports']==[] and e['data_refs']==[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0];assert target not in [int(a,16)for a in e['primary']]
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])
assert len([x for x in e['direct_edges']['matches']if x['target']=='0x100f2a50'])==23
assert {x['address']for x in e['direct_edges']['matches']if x['target']=='0x100e03a0'}=={'0x100f2b94','0x100f2bb5','0x100f2bdd','0x100f2c57','0x100f2c78'}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==2 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2231
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
