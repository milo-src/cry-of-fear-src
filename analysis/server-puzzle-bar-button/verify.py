from pathlib import Path
import json,hashlib,struct,re,subprocess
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
primary='100187a0 100636c0 10063320 10063340 10063380 100633e0 10063460 10063590'.split()
assert e['primary']==primary and e['accounting']==dict(new_primary=primary,updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2245
assert [x['entry'][2:]for x in e['pending_checks']]==primary and all('[REVIEW server:'not in x['block']for x in e['pending_checks'])
for key,refs in e['saved_c_lexical_references'].items():
 for x in refs:
  t=(R/x['path']).read_text(encoding='utf8');assert h((R/x['path']).read_bytes())==x['sha256'];assert len(re.findall(r'FUN_'+key[2:]+r'\(',t))==x['occurrences']
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];z=struct.unpack('<5I',raw(col,20));name=b'.?AV'+t['name'].encode()+b'@@\0';assert raw(z[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(z[4],16))
 for bd in struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4)):
  x=struct.unpack('<6I',raw(bd,24));assert raw(x[0]+8,4)==b'.?AV'
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in {'iuser1':0x248,'targetname':0x1d0,'globalname':4,'message':0x1d8,'netname':0x1d4,'classname':0,'movetype':0x108,'solid':0x10c,'origin':8,'mins':0xdc,'maxs':0xe8,'model':0xb8}.items():assert v(fields['ENTVARS'][nm]['offset'])==off
for nm,off in [('m_flNextUse',0x180),('m_flNextCheck',0x184)]:
 f=fields['PUZZLEBUTTON'][nm];assert (f['type_id'],v(f['offset']),f['count'],f['flags'])==(15,off,1,0)
assert len(fields['PUZZLEBUTTON'])==2 and struct.unpack('<I',raw(0x1021b140+15*4,4))[0]==4
slots={t['name']:{v(s['offset']):v(s['target'])for s in t['slots']}for t in e['vtables']}
for off,a in {0x2c:0x100633e0,0x30:0x10063320,0x38:0x10063380,0x3c:0x10063340,0xd0:0x1000db80,0xe8:0x10063590}.items():assert slots['CPuzzleBarButton'][off]==a
assert slots['CBasePlayer'][0xd0]==0x100135b0 and slots['CBasePlayer'][0xd4]==0x100135a0
assert raw(0x100135a0,6)==bytes.fromhex('b801000000c3')
assert any(x['name']=='cof_puzzlebarbutton'and x['entry']=='0x100636c0'for x in e['exports'])
assert e['dispatch_table']['targets']==['0x10063485','0x10063498','0x100634ab','0x100634be']
assert raw(0x10063578,16)==struct.pack('<4I',0x10063485,0x10063498,0x100634ab,0x100634be)
for a,s in {0x101a86a4:'cof_puzzlebar',0x101a86b4:'cof_puzzlebar2',0x101a86d0:'cof_puzzlebar3',0x101a86ec:'cof_puzzlebar4',0x101b6410:'cof_puzzlebar5',0x101b6d54:'CPuzzleBarButton',0x101b6d68:'keypad/keypad_press.wav',0x101b6d80:'ambience/asy_puzzlebar_slide.wav',0x101a8bb0:'boilercheck',0x101dad7c:'Puzzlebar',0x101daecc:'ModelAttach'}.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
literal=e['solved_message_literal']['latin1'].encode('latin1')
assert raw(0x101b6da4,len(literal)+1)==literal+b'\0' and literal.endswith(b'`.')
for a,nm in [(0x10223060,'pfnEntOffsetOfPEntity'),(0x10223064,'pfnIndexOfEdict'),(0x102230b8,'pfnSetView'),(0x10223094,'pfnCmd_Argv'),(0x10222f4c,'pfnPrecacheSound'),(0x10222f50,'pfnSetModel'),(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData')]:assert next(f['name']for f in e['api_binding']['slots']if v(f['address'])==a)==nm
def asm(a):return (O/(a+'-0.asm')).read_text()
def anchors(a,ss):
 t=asm(a);assert all(x in t for x in ss),(a,[x for x in ss if x not in t]);return t
for a,n,ret in [('100187a0',92,b'\xc3'),('100636c0',5,None),('10063320',24,b'\xc3'),('10063340',49,b'\xc2\x04\x00'),('10063380',95,b'\xc2\x04\x00'),('100633e0',128,b'\xc3'),('10063460',280,b'\xc2\x08\x00'),('10063590',294,b'\xc2\x10\x00')]:
 rng=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(rng['end_exclusive'])-v(rng['start'])==n
 if ret:assert raw(v(rng['end_exclusive'])-len(ret),len(ret))==ret
assert raw(0x100636c0,5)==bytes.fromhex('e9db50fbff')
anchors('100187a0',['push   0x188','mov    DWORD PTR [eax],0x101a8344','mov    eax,DWORD PTR [ecx+0x7c]','100187f4:\t33 c0','100187f6:\t89 70 04'])
t=anchors('10063320',['push   0x101b6d68','push   0x101b6d80']);assert t.count('call   0x10116a30')==2
t=anchors('10063340',['call   0x10102890','test   eax,eax','push   0x2','push   0x10212af0','call   0x10117010']);assert t.index('call   0x10102890')<t.index('call   0x10117010')
t=anchors('10063380',['call   0x10102b20','mov    edx,DWORD PTR [ecx+0x1d0]','add    eax,DWORD PTR [ecx]','push   0x10212af0']);assert t.count('call   0x1011adc0')==2
t=anchors('100633e0',['call   DWORD PTR [eax+0x30]','mov    DWORD PTR [eax+0x10c],0x4','mov    DWORD PTR [eax+0x108],0x7','call   0x10119fe0','call   0x1011a030','call   DWORD PTR ds:0x10222f50','mov    DWORD PTR [esi+0x180],0x0','mov    DWORD PTR [esi+0x184],0x40000000'])
order=['call   DWORD PTR [eax+0x30]','call   0x10119fe0','call   0x1011a030','call   DWORD PTR ds:0x10222f50','mov    DWORD PTR [esi+0x180]','mov    DWORD PTR [esi+0x184]'];assert [t.index(x)for x in order]==sorted(t.index(x)for x in order)
t=anchors('10063460',['mov    edi,DWORD PTR [ebp+0xc]','dec    eax','cmp    eax,0x3','ja     0x10063573','jmp    DWORD PTR [eax*4+0x10063578]','mov    ebx,eax','mov    DWORD PTR [esp],0x3f4ccccd','mov    DWORD PTR [esp],0x3f800000'])
assert t.count('call   0x10118460')==5 and t.count('call   0x100fc9f0')==2
assert t.index('call   0x10118460',t.index('100634cf:'))<t.index('call   DWORD PTR [edx+0xe8]')<t.index('call   DWORD PTR [eax+0xe8]')<t.index('call   0x100fc9f0')
assert not re.search(r'\[(?:ecx|esi)\+0x18[04]\]',t)
t=anchors('10063590',['call   DWORD PTR [eax+0xd0]','comiss xmm0,DWORD PTR [eax]','ja     0x100636b0','call   0x100125e0','lea    ecx,[edi+0x378]','call   0x10017740','cmp    DWORD PTR [eax+0x248],0x0','call   0x10119810','mov    ecx,DWORD PTR [eax+0x1d8]','call   0x10118590','call   DWORD PTR ds:0x10223060','call   0x10117180','push   DWORD PTR ds:0x10226594','movss  xmm0,DWORD PTR [esi+0x184]','addss  xmm0,DWORD PTR [eax]','movss  DWORD PTR [esi+0x180],xmm0'])
assert t.index('call   0x10017740')<t.index('cmp    DWORD PTR [eax+0x248]') and t.index('call   0x10117180')<t.index('push   DWORD PTR ds:0x10226594')<t.index('movss  xmm0,DWORD PTR [esi+0x184]')
assert raw(0x100635c1,9)==bytes.fromhex('0f2f000f87e6000000')
t=(O/'boilercheck-1001b8a4.asm').read_text();assert t.count('call   0x10063460')==1
for x in ['call   0x1000aba0','call   0x10017780','call   DWORD PTR ds:0x10223094','call   0x1016b55e','cmp    eax,0x5','call   0x10117180','call   0x10017740','call   0x100177a0','call   0x100187a0']:assert x in t
assert '0x10226594'not in t and '0x180]'not in t and '0x248]'not in t
assert next(r for r in e['ranges']if r.get('scope')=='bounded boilercheck only')['start']=='0x1001b8a4'
assert raw(0x1001b957,1)==b'\xc3'
listing=subprocess.check_output([e['objdump'],'-d','-M','intel','-j','.text',e['binary']],text=True);edges=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in primary:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):
   assert raw(a,5)==q and (a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(m[4]);edges.append(dict(address=hex(a),target='0x'+m[4],bytes_hex=q.hex()))
assert edges==e['native_direct_callers']
notes=json.loads((O/'notes.json').read_text(encoding='utf8'));contract=(O/'contract.md').read_text(encoding='utf8')
assert [c['address'][2:]for c in notes['functions']]==primary and len(notes['functions'])==8
for c in notes['functions']:
 assert c['module']=='server'and c['confidence']=='high'and all(x in contract for x in c['details_ru'])
 for p in c['evidence_paths']:assert (R/p).is_file()
assert 'CPuzzleBarButton_Restore' in contract and 'CPuzzleBarButton_Save' in contract
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes['functions']),'cards')
