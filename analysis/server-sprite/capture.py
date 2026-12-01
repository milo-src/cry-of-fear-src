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
primary=['10092200','100aa800','1009f460','1009f400','1009f110','10099840','10098950','10094d10','100a9b50','1009b5f0','1009aa90','10092590','10092610','10092660','100946a0','100946f0','100a1b20','100a1960']
support=['100183a0','10102a80','10017ad0','10018000','10017f30','10116990','10119900','1000e1f0','10017110','10017250','10118590']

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
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('ascii')[:-1]

for a,end,label in [(0x10171670,0x1017167a,'crt-remainder-entry'),(0x10171680,0x1017168e,'crt-fprem-core'),(0x101822f0,0x10182340,'crt-two-operand-wrapper'),(0x10187535,0x101875cf,'crt-two-operand-dispatch')]:
 capture(f'{a:08x}',a,end,label)
keep(0x101ede50,80,'CRT remainder descriptor and dispatch table')
keep(0x101f1c1e,16,'CRT FXAM class translation')
v=0x101c0404;slots=struct.unpack('<71I',keep(v,0x11c,'CSprite slots'))
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name=='.?AVCSprite@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
e['vtables']=[dict(address=hex(v),rtti=name,col=list(c),bases=bases,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)])]
e['save_tables']=[]
for label,addr,count,selected in [('CSprite',0x10214330,2,None),('ENTVARS_SELECTED',0x1021aae0,102,{0,8,0x50,0xb4,0xb8,0x10c,0x110,0x114,0x118,0x12c,0x134,0x138,0x13c,0x148,0x14c,0x150,0x154,0x168,0x198,0x19c,0x1a4,0x1a8,0x1cc,0x1d0,0x1d4,0x1d8,0x108,0x160,0x164,0x1e4,0x1e8,0x1fc,0x20c})]:
 fields=[]
 for i in range(count):
  at=addr+16*i;f=struct.unpack('<IIIhH',raw(at,16))
  if selected is None or f[2]in selected:
   keep(at,16,label+' descriptor');fields.append(dict(record_va=hex(at),type_id=f[0],name=string(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
 e['save_tables'].append(dict(name=label,address=hex(addr),fields=fields))
e['constants']=[dict(address=hex(a),bytes_hex=keep(a,4,label).hex(),label=label)for a,label in [(0x101a1370,'zero'),(0x101a1390,'one')]]
e['block_name']=string(0x101c1140)
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101c0f30]]
nt=struct.unpack_from('<I',b,60)[0];rva=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',keep(base+rva,40,'export directory'));ob,nf,nn,fs,ns,os=ex[5:];e['exports']=[]
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target in [0x100aa800,0x10092610,0x10092660,0x100946f0]:
  nr=struct.unpack('<I',keep(base+ns+4*i,4,'export name RVA'))[0];keep(base+os+2*i,2,'ordinal');keep(base+fs+4*ordinal,4,'export address')
  e['exports'].append(dict(name=string(base+nr),entry=hex(target),ordinal=ob+ordinal))
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f50,0x10222f58,0x10222f9c,0x10223044,0x10223054,0x10223064]]
for p in ['analysis/server-entity-damage-visibility/contract.md','analysis/server-laser/contract.md','analysis/server-lightning/contract.md','analysis/server-beam-lifecycle/contract.md','analysis/server-locus-beam/contract.md','analysis/server-targets/contract.md','analysis/server-parent-tree/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-serializer/contract.md','analysis/server-calculation-resolvers/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/common/const.h','analysis/full-reverse-pass54-verification.json']:e['support_documents'].append(ref(R/p))
e['limits']=['Eighteen CSprite bodies, full saved C and native ranges; support captures do not add REVIEW.', 'CRT ordinary finite remainder dispatch is retained; exceptional arithmetic/error-policy helpers remain external boundaries.', 'Engine allocation/ModelFrames/SetModel, scheduler internals, serializer and renderer are dependencies, not runtime equivalence claims. No target execution.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
