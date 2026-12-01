from pathlib import Path
import json,hashlib,struct,re
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent;e=json.loads((O/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes();h=lambda v:hashlib.sha256(v).hexdigest();v=lambda x:int(x,16)
assert h(b)==e['sha256'] and not e['target_executed']
nt=struct.unpack_from('<I',b,60)[0];opt=nt+24;base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in sections:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for r in e['source_c']+e['ranges']+e['support_documents']+e['bounded_callers']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['const_header'],e['usermessage_registry']]:assert h((R/r['path']).read_bytes())==r['sha256']
rows=0
for r in e['ranges']:
 a,end=v(r['start']),v(r['end_exclusive']);pos=a
 assert h(raw(a,end-a))==r['binary_range_sha256']
 for line in (R/r['path']).read_text().splitlines():
  m=re.match(r'^([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=v(m[1]);q=bytes.fromhex(m[2]);assert pos==at and raw(at,len(q))==q;pos+=len(q);rows+=1
 assert pos==end
for r in e['raw']:
 q=bytes.fromhex(r['bytes_hex']);assert raw(v(r['address']),len(q))==q and h(q)==r['sha256'];assert b[v(r['file_offset']):v(r['file_offset'])+len(q)]==q
for t in e['save_tables']:
 for i,f in enumerate(t['fields']):
  ty,nm,off,c,fl=struct.unpack('<IIIhh',raw(v(t['address'])+16*i,16));assert (ty,off,c,fl)==(f['type_id'],v(f['offset']),f['count'],f['flags']);assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
for t in e['vtables']:
 for f in t['slots']:assert struct.unpack('<I',raw(v(t['address'])+v(f['offset']),4))[0]==v(f['target'])
erv=struct.unpack_from('<I',b,opt+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40))
for f in e['exports']:
 i=f['name_index'];nm=base+struct.unpack('<I',raw(base+ex[9]+4*i,4))[0];ix=struct.unpack('<H',raw(base+ex[10]+2*i,2))[0];entry=base+struct.unpack('<I',raw(base+ex[8]+4*ix,4))[0]
 assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0' and ex[5]+ix==f['ordinal'] and entry==v(f['entry'])
for target,expected in e['exact_le32_data_refs']['targets'].items():
 found=[]
 for s in e['exact_le32_data_refs']['sections']:
  d=b[s['raw_offset']:s['raw_offset']+s['raw_size']];assert h(d)==s['sha256'];at=0
  while True:
   at=d.find(struct.pack('<I',v(target)),at)
   if at<0:break
   found.append(hex(base+v(s['rva'])+at));at+=1
 assert found==expected


header=(R/e['api_binding']['header']['path']).read_text()
names=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
for f in e['api_binding']['slots']:assert names[f['slot']]==f['name'] and v(f['address'])==v(e['api_binding']['base'])+4*f['slot']
assert e['primary']=='100866d0 10086860 100869a0 100870b0 10087210 10086c10 10086bb0'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2218
assert [r['entry'][2:]for r in e['pending_checks']]==e['primary'] and all('[REVIEW server:'not in r['block']for r in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for r in refs:
  t=(R/r['path']).read_text(encoding='utf8');assert h((R/r['path']).read_bytes())==r['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==r['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in {'origin':8,'velocity':0x20,'angles':0x50,'avelocity':0x5c,'v_angle':0x74,'sequence':0x12c,'frame':0x134,'animtime':0x138,'framerate':0x13c,'iuser1':0x248,'iuser2':0x24c,'fuser1':0x258,'fuser2':0x25c,'fuser3':0x260,'fuser4':0x264}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off in {'m_flFrameRate':0xec,'m_flGroundSpeed':0xf0,'m_flLastEventCheck':0xf4,'m_fSequenceFinished':0xf8,'m_fSequenceLoops':0xfc}.items():assert v(fields['ANIMATING'][nm]['offset'])==off
assert v(fields['PLAYER']['m_pActiveItem']['offset'])==0x252c and v(fields['PLAYER']['m_pWheelchair']['offset'])==0x390
assert v(fields['WHEELCHAIR']['m_bDead']['offset'])==0x368 and fields['WHEELCHAIR']['m_bDead']['type_id']==12
assert struct.unpack('<I',raw(0x1021b140+12*4,4))[0]==4
for i in range(1,5):assert fields['WHEELCHAIR']['wheelchairtime'+str(i)]['type_id']==15 and v(fields['WHEELCHAIR']['wheelchairtime'+str(i)]['offset'])==0x368+i*4
assert struct.unpack('<I',raw(0x101a7fdc+0x11c,4))[0]==0x100866d0
assert struct.unpack('<I',raw(0x101a8220,4))[0]==0x101f915c
assert e['exact_le32_data_refs']['targets']['0x100866d0']==['0x101a80f8']
for a in e['primary']:
 if a!='100866d0':assert not e['exact_le32_data_refs']['targets']['0x'+a]
assert not e['exports']
for q in e['native_direct_callers']:
 x=bytes.fromhex(q['bytes_hex']);a=v(q['address']);assert raw(a,5)==x and x[0]in(0xe8,0xe9) and a+5+struct.unpack('<i',x[1:])[0]==v(q['target'])
assert not any(x['target']=='0x10086bb0'for x in e['native_direct_callers'])
assert {(x['address'],x['target'])for x in e['native_direct_callers']if x['address']<'0x10020000'}=={('0x1001c011','0x100869a0'),('0x1001c074','0x10086860'),('0x1001c0d7','0x100870b0'),('0x1001c13a','0x10087210')}
for a,s in {0x101a8c60:'wheelchairup',0x101a8c70:'wheelchairdown',0x101a8c80:'wheelchairleft',0x101a8c90:'wheelchairright',0x101be8d0:'back',0x101afe38:'forward',0x101a988c:'%s has no sequence named:%f\n',0x101a615c:'Unable to fetch model pointer!\n',0x101be8d8:'player/wheelchair/wheelchair_move1.wav',0x101be900:'player/wheelchair/wheelchair_move2.wav',0x101be928:'player/wheelchair/wheelchair_move3.wav'}.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
for a,fmt,z in [(0x101bec38,'f',50.5),(0x101bec3c,'f',80.5),(0x101a1e10,'d',0.2),(0x101a1e48,'d',0.5),(0x101a1e18,'d',0.25),(0x101a1390,'f',1.0)]:assert struct.unpack('<'+fmt,raw(a,struct.calcsize(fmt)))[0]==z
for a,nm in [(0x10222f94,'pfnMakeVectors'),(0x102230b0,'pfnRandomLong'),(0x10222fbc,'pfnEmitSound'),(0x1022303c,'pfnAlertMessage'),(0x10223070,'pfnGetModelPtr'),(0x10222f5c,'pfnSetSize')]:assert next(f['name']for f in e['api_binding']['slots']if v(f['address'])==a)==nm
# Independent ABI layout calculation from the pinned SDK declarations; no C compiler/game execution.
studio=(R/'external/hlsdk-portable/engine/studio.h').read_text()
def layout(name):
 prefix=studio.split('} '+name+';',1)[0];body=prefix.rsplit('{',1)[1];body=re.sub(r'//[^\n]*','',body);off=0;out={}
 for m in re.finditer(r'\b(char|int|float|vec3_t)\s+(\w+)(?:\[(\d+)\])?\s*;',body):
  ty,n,c=m.groups();sz={'char':1,'int':4,'float':4,'vec3_t':12}[ty];al=1 if ty=='char' else 4;off=(off+al-1)//al*al;out[n]=off;off+=sz*int(c or 1)
 return out,(off+3)//4*4
hdr,_=layout('studiohdr_t');seq,sz=layout('mstudioseqdesc_t')
assert hdr['numseq']==0xa4 and hdr['seqindex']==0xa8 and sz==0xb0 and seq['bbmin']==0x60 and seq['bbmax']==0x6c
anchors={
 '100866d0':['cmp    BYTE PTR [esi+0x368],0x0','sub    eax,0x682','subss  xmm4,xmm0','addss  xmm3,DWORD PTR [ecx+0x20]','call   DWORD PTR ds:0x102230b0','call   0x100fc9f0','ret    0x4'],
 '10086860':['cmp    DWORD PTR [eax+0x248],0x1','call   0x10018440','cmp    DWORD PTR [eax+0x1f0],0x0','call   0x10017e70','push   0x101be8d0','addsd  xmm0,QWORD PTR ds:0x101a1e10','mov    DWORD PTR [edi+0x248],0x2'],
 '100869a0':['cmp    DWORD PTR [eax+0x248],0x2','call   0x10018440','call   0x10017e70','push   0x101afe38','addsd  xmm0,QWORD PTR ds:0x101a1e48','mov    DWORD PTR [edi+0x248],0x1'],
 '100870b0':['call   0x10119320','movss  xmm0,DWORD PTR [eax+0x264]','addss  xmm0,DWORD PTR [eax+0x60]','movss  xmm4,DWORD PTR [edi+0x25c]','cmp    eax,0x5','mov    DWORD PTR [edi+0x24c],0x1'],
 '10087210':['call   0x10119320','subss  xmm0,DWORD PTR [eax+0x264]','movss  xmm4,DWORD PTR [edi+0x25c]','cmp    eax,0x5','mov    DWORD PTR [edi+0x24c],0x2'],
 '10086c10':['call   0x1000e9b0','cmp    eax,0xffffffff','cmp    DWORD PTR [esi+0xfc],0x0','mov    DWORD PTR [ecx+0x134],0x0','call   0x1000e9e0','push   DWORD PTR [ebp+0x8]','push   0x101a988c','ret    0x4'],
 '10086bb0':['call   DWORD PTR ds:0x10223070','push   0x1','lea    eax,[esi+0x6c]','imul   ecx,DWORD PTR [edx+0x12c],0xb0','add    ecx,DWORD PTR [esi+0xa8]','lea    eax,[esi+0x60]','call   0x1011a030'],
 '10018440':['push   0x1f8','mov    DWORD PTR [eax],0x101a7804','xor    eax,eax','mov    DWORD PTR [eax+0x4],esi'],
 '10017e70':['mov    DWORD PTR [ecx+0x8],0x3f800000','divss  xmm0,xmm1','ret    0x4'],
 '100fc9f0':['cmp    esi,0x101a8e8c','mulsd  xmm0,QWORD PTR ds:0x101a1e18','call   DWORD PTR ds:0x10222fbc']}
for a,need in anchors.items():
 t=(O/(a+'-0.asm')).read_text();assert all(x in t for x in need),(a,[x for x in need if x not in t])
for a in ['10086860','100869a0','100870b0','10087210']:
 t=(O/(a+'-0.asm')).read_text();assert 'sqrtsd' in t and 'call   0x1016be90' in t and 'call   DWORD PTR [eax+0x8]'not in t
 assert t.index('call   0x10018440')<t.index('sqrtsd')
 if a in ['10086860','100869a0']:assert t.index('movss  DWORD PTR [esi+0x374],xmm0')<t.rindex('mov    DWORD PTR [edi+0x248]')
 else:assert t.index('movss  DWORD PTR [esi+0x378],xmm0')<t.index('cmp    eax,0x5')
t=(O/'100866d0-0.asm').read_text();assert t.index('mov    DWORD PTR [ecx+0x28],eax')<t.index('call   DWORD PTR ds:0x102230b0')<t.index('call   0x100fc9f0')
t=(O/'10086c10-0.asm').read_text();assert 'call   0x10086bb0'not in t
t=(O/'10086bb0-0.asm').read_text();assert t.index('lea    eax,[esi+0x6c]')<t.index('lea    eax,[esi+0x60]')
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==7 and [n['address'][2:]for n in notes]==e['primary']
for n in notes:
 assert n['subsystem']=='monsters'and n['summary_ru']in contract and all(d in contract for d in n['details_ru'])
 assert all((R/p).is_file()for p in n['evidence_paths'])
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'new cards')
