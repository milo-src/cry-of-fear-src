"""PASS294 bounded support, readonly PE/source capture; stdout only, no DLL execution."""
from pathlib import Path
import json,re,struct
from capture import PE,disassemble,ROOT,OUT,BINARY,EXPECTED,H

def capture_support():
 p=PE(); j=dict(binary=BINARY.as_posix(),binary_sha256=EXPECTED,target_executed=False,new_review_credit=0,raw=[],ranges=[],dependencies=[],prior_reviews=[])
 def pin(a,n,label):j['raw'].append(p.pin(a,n,label))
 def string(a,label):
  s=p.z(a);pin(a,len(s)+1,label);return s
 def dep(path,**extra):
  j['dependencies'].append(dict(source=path,source_sha256=H((ROOT/path).read_bytes()),**extra))
 prior=(OUT/'prior_reviews.txt').read_text('utf8')
 addresses=[0x101186b0,0x10017790,0x10017ba0,0x10119c00,0x10119cc0,0x10119d40,0x101166d0,0x100fc9f0,0x100125e0,0x10013560,0x100ead70,0x100f6030,0x100af810,0x100fc6c0,0x100762b0]
 for a in addresses:
  m=re.search(r'^\[REVIEW server:'+hex(a)+r'\].*?\[/REVIEW\]',prior,re.M|re.S);assert m,hex(a)
  src=f'decompiled/server/partial-pass/functions/{hex(a)}.c';dep(src,entry=hex(a),review=m.group(0));j['prior_reviews'].append(dict(entry=hex(a),review_sha256=H(m.group(0).encode()),review=m.group(0)))
 for path in ['analysis/server-stranger-player-effect/capture.py','analysis/server-stranger-player-effect/native.json','analysis/server-stranger-player-effect/scope.json','analysis/server-stranger-player-effect/prior_reviews.txt','decompiled/server/partial-pass/functions/0x100e2560.c']:
  dep(path)
 def body(a):
  src=f'decompiled/server/partial-pass/functions/{hex(a)}.c';t=(ROOT/src).read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',t);assert int(m[1],16)==a
  d=disassemble(p,a,int(m[2],16)+1-a);d.update(source=src,source_sha256=H((ROOT/src).read_bytes()),scope='complete support body; zero new review credit');j['ranges'].append(d)
 for a in [0x101186b0,0x10017790,0x10017ba0,0x10119c00,0x10119cc0,0x10119d40,0x100fc9f0,0x100125e0,0x10013560,0x100762b0]:body(a)
 for a,n,owner,label in [(0x100ead70,30,0x100ead70,'PostThink prologue only'),(0x100ee754,7,0x100ead70,'PostThink direct call only'),(0x100afc74,16,0x100af810,'skill producer window only')]:
  d=disassemble(p,a,n);src=f'decompiled/server/partial-pass/functions/{hex(owner)}.c';d.update(source=src,source_sha256=H((ROOT/src).read_bytes()),owner=hex(owner),scope=label);j['ranges'].append(d);pin(a,n,label)
 v=0x101a4da8;col=p.u(v-4);td=p.u(col+12);pin(v-4,4,'player COL pointer');pin(col,20,'player COL');pin(td,8,'player RTTI descriptor prefix');name=string(td+8,'player RTTI type name');assert name=='.?AVCBasePlayer@@'
 slots=[]
 for off,target in [(0x64,0x100f6030),(0xbc,0x10013560),(0x250,0x100ead70)]:
  assert p.u(v+off)==target;pin(v+off,4,'player slot '+hex(off));slots.append(dict(offset=hex(off),entry=hex(target)))
 j['identity']=dict(name='CBasePlayer',vptr=hex(v),allocation_bytes=0x281c,factory='0x100125e0',rtti_col=hex(col),type_descriptor=hex(td),type_name=name,slots=slots,limit='Selected slots only; no complete player vtable closure claim. Factory reuses existing private without RTTI check.')
 skill=string(0x101cdfc0,'skill base cvar');assert skill=='sk_stranger_damage';j['skill_binding']=dict(global_address='0x10226830',base_cvar=skill,producer='0x100af810',push='0x100afc74',call='0x100afc79',lookup='0x100fc6c0',store='0x100afc7e',type='float32 FSTP from lookup ST0; runtime skill index appended by helper, no default value inferred')
 for a,label in [(0x101db3a8,'class selector'),(0x101a8fbc,'exact heartbeat asset spelling'),(0x101a8e8c,'sound attenuation pointer exception')]:string(a,label)
 pin(0x101a1e18,8,'sound scale double0.25');pin(0x101a1370,4,'alive comparison float zero')
 primary=json.loads((OUT/'native.json').read_text('utf8'))['ranges'][0];assert primary['entry']=='0x100e2560';assert p.raw(0x100e2560,primary['bytes']).hex()==primary['native_hex']
 fieldins=[];ins=primary['instructions'];keywords=['0x1f04','0x1ea4','0x1f00','0x10226474','0x10226830','0x180]','0x9]']
 for i,row in enumerate(ins):
  if any(k in row['instruction']for k in keywords):
   a=int(row['address'],16);end=int(ins[i+1]['address'],16)if i+1<len(ins)else int(primary['end_exclusive'],16);pin(a,end-a,'primary field/global access');fieldins.append(row)
 j['field_links']=fieldins
 # Bounded exact-target candidate scan, not whole-program disassembly or reachability proof.
 target=0x100e2560;rel=[];absolute=[];needle=struct.pack('<I',target)
 for name,vs,rva,rs,rp in p.sections:
  data=p.data[rp:rp+rs];va=p.base+rva
  for op in [0xe8,0xe9]:
   k=0
   while True:
    k=data.find(bytes([op]),k)
    if k<0:break
    if k+5<=len(data)and(va+k+5+struct.unpack_from('<i',data,k+1)[0])&0xffffffff==target:rel.append(dict(address=hex(va+k),opcode=hex(op),section=name.rstrip(b'\0').decode(),classification='proven direct CALL boundary'if va+k==0x100ee756 else 'unvalidated byte candidate'))
    k+=1
  k=0
  while True:
   k=data.find(needle,k)
   if k<0:break
   absolute.append(hex(va+k));pin(va+k,4,'exact target DWORD byte candidate');k+=1
 assert rel==[dict(address='0x100ee756',opcode='0xe8',section='.text',classification='proven direct CALL boundary')]
 j['callers']=dict(proven=[dict(entry='0x100ead70',call='0x100ee756',this_setup='0x100ee754 MOV ECX,EDI',vslot='0x250',scope='Only prologue and call window checked; PostThink remains partially reviewed.')],relative_candidates=rel,absolute_dword_candidates=absolute,scan_limit='Overlapping exact E8/E9 rel32 and DWORD bytes in file-backed PE sections; excludes indirect/computed/runtime references and is not proof of unique possible caller.')
 j['counts']=dict(raw=len(j['raw']),dependencies=len(j['dependencies']),prior_reviews=len(j['prior_reviews']),ranges=len(j['ranges']))
 return j

if __name__=='__main__':print(json.dumps(capture_support(),ensure_ascii=False,indent=2))
