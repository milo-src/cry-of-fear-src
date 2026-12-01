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
primary=['1007c3e0','1007cb90','1007c5b0','1007c710','1007c730','1007c790','1007c7d0','1007c830','1007c930']
support=['1007c440','1000ea60','1000eaa0','100125e0','100e2240','10119810','10119c00','10119fe0','1011a030','1001f160','1016b55e','10116990','10116a30','100e5fc0']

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

e['vtables']=[]
v=0x101bc250;count=71
slots=struct.unpack('<'+'I'*count,keep(v,count*4,'CTapeRecorder vtable prefix'))
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=string(c[3]+8);assert name=='.?AVCTapeRecorder@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=string(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
e['vtables'].append(dict(address=hex(v),rtti=name,col=list(c),bases=bases,scope='first 71 slots only',slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)]))
e['save_tables']=[]
for label,addr,count,selected in [('CTapeRecorder',0x10212f10,4,None),('PLAYER_SELECTED',0x10217fe8,207,{0x21d8,0x1ef4}),('BASE_SELECTED',0x10211760,22,{0x18,0x60,0x64,0x78,0x80}),('ENTVARS_SELECTED',0x1021aae0,102,{8,0xb8,0x10c,0x160,0x1a4,0x1d0,0x1d8})]:
 fields=[]
 for i in range(count):
  at=addr+16*i;f=struct.unpack('<IIIhH',raw(at,16))
  if selected is None or f[2]in selected:
   keep(at,16,label+' descriptor');fields.append(dict(record_va=hex(at),type_id=f[0],name=string(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
 e['save_tables'].append(dict(name=label,address=hex(addr),fields=fields))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101bc370,0x101bc380,0x101a247c,0x101a2488,0x101a2490,0x101b4ac8,0x101bc38c,0x101bc3a0,0x101bc3b4,0x101bc3c8,0x101a8818,0x101bc4a8,0x101bc558,0x101dae50]]
e['localized_literals']=[]
for a in [0x101bc3e0,0x101bc460,0x101bc4c8,0x101bc4ec,0x101bc524]:
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 x=keep(a,n+1,'localized tape text');e['localized_literals'].append(dict(address=hex(a),bytes_hex=x.hex(),encoding='cp1251',text=x[:-1].decode('cp1251')))
e['constants']=[dict(address=hex(a),bytes_hex=keep(a,4,label).hex(),label=label)for a,label in [(0x101a1390,'one'),(0x101a1380,'two'),(0x101a1eb8,'four')]]
nt=struct.unpack_from('<I',b,60)[0];rva=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',keep(base+rva,40,'export directory'));ob,nf,nn,fs,ns,os=ex[5:];e['exports']=[]
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target in [0x1007cb90,0x1007c930]:
  nr=struct.unpack('<I',keep(base+ns+4*i,4,'export name RVA'))[0];keep(base+os+2*i,2,'ordinal');keep(base+fs+4*ordinal,4,'export address')
  e['exports'].append(dict(name=string(base+nr),entry=hex(target),ordinal=ob+ordinal))
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f50,0x10222fb0,0x10222fb8,0x10223054,0x1022302c,0x10223000,0x10223008,0x10223020,0x10223004,0x10223074]]
for p in ['analysis/server-sprite-consumers/contract.md','analysis/server-inventory-drop/contract.md','analysis/server-client-effects/contract.md','analysis/client-profont/contract.md','analysis/server-serializer/contract.md','analysis/server-parent-tree/contract.md','analysis/menu/switching.md','analysis/menu/vgui.md','analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','analysis/full-reverse-pass56-verification.json']:e['support_documents'].append(ref(R/p))
e['limits']=['Nine CTapeRecorder bodies; BlinkThink already reviewed in pass56 and not counted again.', 'SaveLoad receiver, later cassette consumption, file serialization, engine callbacks and actual save completion remain explicit dependencies.', 'Localized text preserves raw CP1251 bytes. Static only; no target execution, source reconstruction or runtime-equivalence claim.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} C / {len(e['ranges'])} ASM / {len(primary)} primary")
