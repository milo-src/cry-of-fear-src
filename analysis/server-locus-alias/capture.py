"""Static CLocusAlias active/pending handle and save/dispatch evidence."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
h=lambda x:hashlib.sha256(x).hexdigest()
assert h(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b);base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=h(p.read_bytes()))
primary=['100b7f90','100ba010','100b97d0','100b9710','100b96c0','100b9990','100b9200','100b91e0'];support=['10017740','10017780','10017790','100177a0','101172e0','1000e0c0','1000e000','10118590','10017ba0','10118700']

e=dict(module='server',binary=B.as_posix(),sha256=h(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c';s=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi)in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',s)):
  start=int(lo,16);end=int(hi,16)+1;cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
  text=subprocess.check_output(cmd,text=True);p=O/f'{a}-{k}.asm';p.write_text(text,encoding='utf8',newline='\n');pos=start
  for line in text.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs)
  assert pos==end
  e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(p),binary_range_sha256=h(raw(start,end-start))))
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def st(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'string').decode('ascii')[:-1]
v=0x101d2c44;slots=struct.unpack('<75I',keep(v,0x12c,'CLocusAlias slots'))
assert slots[0x48//4]==0x100b96c0 and slots[0xe8//4]==0x100b9990 and slots[0x11c//4]==0x100b9200 and slots[0x128//4]==0x100b91e0
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=st(c[3]+8);assert name=='.?AVCLocusAlias@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=st(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
e['vtables']=[dict(address=hex(v),rtti=name,col=list(c),bases=bases,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)])]
e['save_tables']=[dict(name='ENTVARS_SELECTED',address='0x1021aae0',fields=[])]
for i in range(102):
 at=0x1021aae0+16*i;f=struct.unpack('<IIIhH',raw(at,16))
 if f[2]in [0,0x1a4,0x1d0,0x1d4]:
  keep(at,16,'entvars descriptor');e['save_tables'][0]['fields'].append(dict(record_va=hex(at),type_id=f[0],name=st(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
nt=struct.unpack_from('<I',b,60)[0];rva=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',keep(base+rva,40,'export directory'));ob,nf,nn,fs,ns,os=ex[5:];e['exports']=[]
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target==0x100ba010:
  nr=struct.unpack('<I',keep(base+ns+4*i,4,'export name RVA'))[0];keep(base+os+2*i,2,'ordinal');keep(base+fs+4*ordinal,4,'export address')
  e['exports'].append(dict(name=st(base+nr),entry=hex(target),ordinal=ob+ordinal))
assert e['exports']==[dict(name='locus_alias',entry='0x100ba010',ordinal=662)]
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10223060]]
for p in ['analysis/server-entity-defaults/contract.md','analysis/server-targets/contract.md','external/hlsdk-portable/engine/eiface.h','analysis/full-reverse-pass49-verification.json']:e['support_documents'].append(ref(R/p))
table=dict(name='CLocusAlias',address='0x10216c18',fields=[])
for i in range(2):
 at=0x10216c18+16*i;f=struct.unpack('<IIIhH',keep(at,16,'CLocusAlias save descriptor'))
 table['fields'].append(dict(record_va=hex(at),type_id=f[0],name=st(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
e['save_tables'].append(table)
for path in ['analysis/server-alias-state/contract.md','analysis/server-serializer/contract.md']:e['support_documents'].append(ref(R/path))
e['block_name']=st(0x101d2d70)
e['limits']=['Eight primary local bodies; no runtime validation or full alias subsystem completeness.','Whole retained support bodies captured; transitive policy uses named prior contracts. EHANDLE, pending queue and base save paths are pinned; serializer transitive policy uses named prior contracts.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS 18 C / 18 ASM / 8 primary / native RTTI, descriptors and export')
