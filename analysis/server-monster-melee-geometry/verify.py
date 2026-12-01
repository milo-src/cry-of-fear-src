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
for r in e['source_c']+e['ranges']+e['support_documents']+e['bounded_callers']+[e['index'],e['api_binding']['header'],e['const_header'],e['usermessage_registry'],e['baseline_report']]:assert h((R/r['path']).read_bytes())==r['sha256']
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
assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==0x10223060)=='pfnEntOffsetOfPEntity'
assert next(x['name']for x in e['api_binding']['slots']if v(x['address'])==0x10223064)=='pfnIndexOfEdict'
for f in e['explicit_strings']:assert raw(v(f['address']),len(f['text_latin1'])+1)==f['text_latin1'].encode('latin1')+b'\0'




assert e['primary']=='10087950 10088180'.split()
assert e['accounting']==dict(new_primary=e['primary'],updated_existing=[])
assert len(json.loads((R/e['baseline_report']['path']).read_text(encoding='utf8')))==2261
assert e['baseline']['reviewed']==2261 and e['baseline']['pending']==6394
assert [x['entry'][2:]for x in e['pending_checks']]==e['primary'] and all('REVIEW'not in x['block']for x in e['pending_checks'])
vt={t['name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20));name=('.?AV'+t['name']+'@@').encode()+b'\0';assert raw(f[3]+8,len(name))==name
 ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));bn=[]
 for d in ds:
  x=struct.unpack('<6I',raw(d,24));assert x[2]==0;n=0
  while raw(x[0]+8+n,1)!=b'\0':n+=1
  bn.append(raw(x[0]+8,n).decode())
 if t['name']!='CHalfLifeMultiplay':assert '.?AVCBaseMonster@@'in bn and bn[-1]=='.?AVCBaseEntity@@'
 else:assert bn==['.?AVCHalfLifeMultiplay@@','.?AVCGameRules@@']
for nm in ['CGenericMonster','CBasePlayer']:assert vt[nm][0x150]==0x10088180 and vt[nm][0x154]==0x100880a0
assert vt['CGenericMonster'][0xbc]==0x10013550 and vt['CGenericMonster'][0xd0]==0x1000db80 and vt['CGenericMonster'][0x64]==0x1008bc50
assert vt['CBasePlayer'][0xbc]==0x10013560 and vt['CBasePlayer'][0xd0]==0x100135b0 and vt['CBasePlayer'][0x64]==0x100f6030
assert vt['CHalfLifeMultiplay'][0x20]==0x100c90b0
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
for nm,off in [('origin',8),('angles',0x50),('v_angle',0x74),('size',0xf4),('health',0x164),('deadflag',0x174)]:assert v(fields['ENTVARS'][nm]['offset'])==off
assert (v(fields['MONSTER']['m_flFieldOfView']['offset']),fields['MONSTER']['m_flFieldOfView']['type_id'])==(0x208,0)
apis={v(x['address']):x['name']for x in e['api_binding']['slots']}
for a,n in [(0x10222f94,'pfnMakeVectors'),(0x10222fd0,'pfnTraceHull'),(0x10222fd4,'pfnTraceModel'),(0x10223068,'pfnPEntityOfEntIndex')]:assert apis[a]==n
assert raw(0x101a1e48,8)==struct.pack('<d',.5) and raw(0x101a1390,4)==struct.pack('<f',1) and raw(0x101a1370,4)==struct.pack('<f',0)
assert raw(0x101a13e0,4)==struct.pack('<I',0x80000000)
for x in e['mutable_inputs']:
 sec=next(s for s in sections if s[2]<=v(x['address'])-base<s[2]+s[1]);assert v(x['address'])-base-sec[2]+x['size']>sec[3] and x['raw_backed']==False
assert e['exports']==[]
def asm(a):return (O/(a+'-0.asm')).read_text()
def anchor(a,ss):
 t=asm(a);assert all(x in t for x in ss),(a,[x for x in ss if x not in t]);return t
for a,n in [('10087950',419),('10088180',207)]:
 r=next(r for r in e['ranges']if r['entry']=='0x'+a);assert v(r['end_exclusive'])-v(r['start'])==n
assert raw(0x10087ae6,3)==raw(0x10087af0,3)==bytes.fromhex('c21400') and raw(0x1008824c,3)==bytes.fromhex('c20400')
t=anchor('10087950',['call   DWORD PTR [eax+0xd0]','lea    eax,[ecx+0x50]','call   0x10119320','call   0x10119240','mulsd  xmm1,QWORD PTR ds:0x101a1e48','addsd  xmm1,xmm0','cvtpd2ps xmm4,xmm1','mulss  xmm0,xmm1','addss  xmm0,xmm5','call   0x1011a7e0','mov    ecx,DWORD PTR ds:0x10222ee4','call   DWORD PTR [eax+0x20]','mov    edi,0x1','call   0x10119680','call   DWORD PTR [edx+0xbc]','call   0x1011a860','cmovne ecx,eax','cmp    BYTE PTR [ebp+0x14],0x0','call   DWORD PTR [edx+0x64]','cvtdq2ps xmm0,xmm0'])
assert '[ebp+0x18]'not in t and t.count('call   0x1011a7e0')==1 and t.count('call   0x1011a860')==1
assert raw(0x10087a89,3)==bytes.fromhex('0f45c8') and raw(0x10087aa9,3)==bytes.fromhex('8b767c')
assert raw(0x10087ac1,2)==bytes.fromhex('7e1c') and raw(0x10087adf,2)==bytes.fromhex('8bc6')
assert t.index('call   0x1011a7e0')<t.index('call   DWORD PTR [eax+0x20]')<t.index('call   0x1011a860')<t.index('cmp    BYTE PTR [ebp+0x14]')<t.index('call   DWORD PTR [edx+0x64]')
t=anchor('10088180',['call   0x10119320','subss  xmm0,DWORD PTR [edx+0x8]','subss  xmm2,DWORD PTR [edx+0xc]','addss  xmm1,xmm0','cvtps2pd xmm0,xmm1','ucomisd xmm1,xmm0','sqrtsd xmm0,xmm0','call   0x1016be90','cvtsd2ss xmm1,xmm0','ucomiss xmm1,xmm2','lahf','test   ah,0x44','jp     0x10088201','divss  xmm0,xmm1','comiss xmm1,DWORD PTR [esi+0x208]','seta   al'])
assert 'call   0x10119240'not in t and '0x10222fd0'not in t and '0x10222fd4'not in t and '[eax+0x8]'not in t
assert raw(0x10088230,2)==bytes.fromhex('33c0') and raw(0x10088246,3)==bytes.fromhex('0f97c0')
assert raw(0x10087940,3)==bytes.fromhex('c20000') and raw(0x1008ac70,5)==bytes.fromhex('33c0c20400')
anchor('1011a7e0',['cmp    DWORD PTR [ebp+0x10],0x1','sete   al','mov    DWORD PTR [ebp+0x10],eax','jmp    DWORD PTR ds:0x10222fd0'])
anchor('10013560',['cmp    DWORD PTR [eax+0x174],0x0','comiss xmm0,DWORD PTR ds:0x101a1370','jbe    0x10013583'])
for name in ['caller-10040bba.asm','caller-10040cd2.asm']:
 t=(O/name).read_text();assert t.count('push   0x0')==2 and 'push   0x4'in t and 'cvttss2si'in t and 'mov    DWORD PTR [esp],0x425c0000'in t and 'call   0x10087950'in t
# Reproduce entire instruction-aligned static direct call scan, excluding computed/virtual calls.
import subprocess,shutil
listing=subprocess.check_output(e['direct_edge_scan']['command'],text=True);matches=[]
assert h(listing.encode())==e['direct_edge_scan']['listing_sha256']
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in e['primary']:
  a=v(m[1]);q=bytes.fromhex(m[2])
  if len(q)==5 and q[0]in(0xe8,0xe9):assert raw(a,5)==q;matches.append(dict(address=hex(a),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert matches==e['direct_edge_scan']['matches'] and len(matches)==58 and all(x['target']=='0x10087950'for x in matches)
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];c=(O/'contract.md').read_text(encoding='utf8')
assert [n['address'][2:]for n in notes]==e['primary'] and len(notes)==2
for n in notes:
 assert n['subsystem']=='monsters' and n['confidence']=='high' and n['summary_ru']in c and all(x in c for x in n['details_ru'])
 for x in n['evidence_paths']:assert (R/x).is_file()
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'fields',len(notes),'cards')
