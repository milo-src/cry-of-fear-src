"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary=['100b7ff0','100ba020','100b98f0','100b96f0','100b9270','100b9830','100b9750','100b99c0','100926a0','10094640','10098b90','10098bf0','1008f620','10092850','1009bfc0','1009be80','1009a0e0','10094b10','10094ac0']
support=['100b8110','100b8240','10118500','10116990','1000aba0','1000dba0','10018000','10017f30','1011a030','10119fe0','101028e0','1000e1f0','10017110','1000db80','1016b55e']
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')
capture('1016f5ec',0x1016f5ec,0x1016f5ff,'1016f5ec-parser-wrapper')
records=[]
def keep(a,n,label):
 x=raw(a,n);records.append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def st(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'string').decode('ascii')[:-1]
v=0x101d2d80;slots=struct.unpack('<71I',keep(v,0x11c,'CLocusBeam slots'))
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=st(c[3]+8);assert name=='.?AVCLocusBeam@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=st(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
fields=[]
for i in range(12):
 at=0x10216c38+16*i;f=struct.unpack('<IIIhH',keep(at,16,'CLocusBeam descriptor'));fields.append(dict(record_va=hex(at),type_id=f[0],name=st(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
entvars=[]
for i in range(102):
 at=0x1021aae0+16*i;f=struct.unpack('<IIIhH',raw(at,16))
 if f[2]in [0,8,0x50,0xb4,0xb8,0xdc,0xe8,0x110,0x114,0x12c,0x134,0x138,0x148,0x14c,0x150,0x154,0x168,0x188,0x198,0x19c,0x1a4,0x1a8,0x1cc,0x1d0,0x1e4]:
  keep(at,16,'ENTVARS descriptor');entvars.append(dict(record_va=hex(at),type_id=f[0],name=st(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
cases=list(struct.unpack('<4I',keep(0x100b9de8,16,'impulse cases 0..3')))
keys=[dict(address=hex(a),value=st(a))for a in [0x101d2b28,0x101c1338,0x101d2b34,0x101d2b40,0x101d2b4c,0x101d2b58,0x101d2b68,0x101bfc10,0x101d2b74,0x101d2b80,0x101d2b8c]]
block=st(0x101d2e9c);beam_class=st(0x101c0d3c)
nt=struct.unpack_from('<I',b,60)[0];rva=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',keep(base+rva,40,'export directory'));ob,nf,nn,fs,ns,os=ex[5:];exports=[]
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target==0x100ba020:
  nr=struct.unpack('<I',keep(base+ns+4*i,4,'export name RVA'))[0];keep(base+os+2*i,2,'ordinal');keep(base+fs+4*ordinal,4,'export address')
  exports.append(dict(name=st(base+nr),entry=hex(target),ordinal=ob+ordinal))
j=dict(status='RECON_ONLY_NOT_CATALOG_REVIEW',sha256=hashlib.sha256(b).hexdigest(),vtable=hex(v),rtti=name,col=list(c),bases=bases,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)],save_fields=fields,entvars=entvars,cases=[hex(t)for t in cases],keys=keys,block_name=block,beam_class=beam_class,exports=exports,raw=records)
v=0x101c0524;slots=struct.unpack('<71I',keep(v,0x11c,'CBeam slots'))
col=struct.unpack('<I',keep(v-4,4,'CBeam COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'CBeam COL'));name=st(c[3]+8);assert name=='.?AVCBeam@@'
ch=struct.unpack('<4I',keep(c[4],16,'CBeam class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'CBeam base pointers')):
 f=struct.unpack('<6I',keep(d,24,'CBeam base descriptor'));bases.append(dict(name=st(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
j['beam_vtable']=dict(address=hex(v),rtti=name,col=list(c),bases=bases,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)])

e['raw']=records
e['vtables']=[dict(address=j['vtable'],rtti=j['rtti'],col=j['col'],bases=j['bases'],slots=j['slots']),j['beam_vtable']]
e['save_tables']=[dict(name='CLocusBeam',address='0x10216c38',fields=j['save_fields']),dict(name='ENTVARS_SELECTED',address='0x1021aae0',fields=j['entvars'])]
for k in ['cases','keys','block_name','beam_class','exports']:e[k]=j[k]
header=R/'external/hlsdk-portable/engine/eiface.h'
names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f48,0x10222f5c,0x10222f9c,0x10222fa0,0x10222fb8,0x10223044,0x10223054,0x10223064,0x10223068,0x102230c4,0x102230c8]]
for p in ['analysis/server-calculation-resolvers/contract.md','analysis/server-targets/contract.md','analysis/server-serializer/contract.md','analysis/server-parent-tree/contract.md','analysis/server-entity-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/full-reverse-pass50-verification.json']:e['support_documents'].append(ref(R/p))
e['limits']=['Nineteen local primary bodies, not the complete CBeam class or complete game.','Support native bodies retained; deeper scheduler/serializer/resolver/CRT policy uses named prior contracts and explicit boundaries.','Static review only; no target execution, runtime equivalence or resource existence claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS 34 C / 35 ASM / 19 primary / two RTTI tables, save fields and export')
