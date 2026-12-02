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
primary='100f3bf0 1013f5f0 101413ce'.split()
support='101186b0 10119fe0 100f1940 100f14c0 100ead70 10109d40 10013ef0 10013550'.split()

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
 if a=='100ead70':
  capture(a,0x100eb4ca,0x100eb521,a+'-placement-slice');continue
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('ascii')[:-1]

e['vtables']=[]
for v,count,expected in [(0x101ce36c,48,'.?AVCGenericMonster@@'),(0x101a4da8,53,'.?AVCBasePlayer@@')]:
 slots=struct.unpack('<'+'I'*count,keep(v,count*4,'vtable prefix'))
 col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name==expected
 ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
 for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
  f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
 e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='prefix through requested consumer slot; not total class vtable extent',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))






e['save_tables']=[]
for name,addr,count,wanted in [('ENTVARS',0x1021aae0,102,{0,8}),('MONSTER',0x10216e08,49,{0x1e4}),('PLAYER',0x10217fe8,207,{0x4c8})]:
 fields=[]
 for i in range(count):
  a=addr+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  if wanted is None or off in wanted:
   keep(a,16,name+' descriptor');fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(name=name,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101b0df0,0x101a60d8,0x101a60e4]]
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=n)for a,n in [(0x10222f88,'pfnFindEntityInSphere'),(0x10223060,'pfnEntOffsetOfPEntity'),(0x10222fb8,'pfnSetOrigin')]]
e['support_documents']=[ref(R/p)for p in ['analysis/server-monster-initialization/contract.md','analysis/server-targets/contract.md','analysis/server-changelevel-activation/contract.md','analysis/full-reverse-pass93-verification.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-postrestore-placement/instruction-notes.md']]
# This is a linear objdump audit of directly encoded offsets/addresses, not a complete dataflow proof.
full=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',str(B)],text=True)
hits=[x.strip()for x in full.splitlines()if re.search(r'\b0x4c8\b',x)]
e['direct_reference_audit']=dict(method='objdump -d -M intel, exact printed token0x4c8; includes negative stack displacements as explicit exclusions',objdump_version=subprocess.check_output([shutil.which('objdump'),'--version'],text=True).splitlines()[0],all_disassembly_sha256=sha(full.encode()),field_offset_candidates=hits,positive_field_candidates=[x for x in hits if '+0x4c8]'in x],restore_pending_candidates=[x.strip()for x in full.splitlines()if '0x10226476'in x],limits=['No alias/base-adjusted/indexed/bulk/serializer writer completeness claim. Linear disassembly may not establish all instruction boundaries in embedded data.'])
e['instruction_reference']=dict(url='https://www.intel.com/content/dam/develop/external/us/en/documents/d9156103-705230.pdf',title='Intel SSE4 Programming Reference, PCMPISTRI, printed p101 / PDF p107 and section5.3',observed='2026-12-01',purpose='PCMPISTRI immediate and non-arithmetic CF/ZF/SF/OF meanings; no borrowed implementation')
e['limits']=['Static primary bodies plus bounded PostThink slice and Restore/Save linkage. Full PostThink and engine save lifecycle remain separate. No target execution.','No claim that m_iPlayerSaveLock prevents saving solely from its native descriptor name.','CRT CPU-mode initializer and all indirect callers are separate; scalar, SSE2 and SSE4.2 paths of the selected strstr entry are covered.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
