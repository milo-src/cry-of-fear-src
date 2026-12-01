"""Static CCalcSubVelocity evaluator, adjustment and angle bridge evidence."""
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
primary=['100b7e70','100b9fe0','100b89e0','100b9020','100b91a0'];support=['100b81e0','100b8240','1000e7c0','10119320','1016be90','10102c40','1000dba0']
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
v=0x101d30ec;slots=struct.unpack('<71I',keep(v,0x11c,'CCalcSubVelocity slots'))
assert slots[7]==0x100b89e0 and slots[0x2c//4]==0x10102c40 and slots[0x34//4]==0x1000dba0
col=struct.unpack('<I',keep(v-4,4,'COL pointer'))[0];c=struct.unpack('<5I',keep(col,20,'COL'));name=st(c[3]+8);assert name=='.?AVCCalcSubVelocity@@'
ch=struct.unpack('<4I',keep(c[4],16,'class hierarchy'));bases=[]
for d in struct.unpack('<'+'I'*ch[2],keep(ch[3],ch[2]*4,'base descriptor pointers')):
 f=struct.unpack('<6I',keep(d,24,'base descriptor'));bases.append(dict(name=st(f[0]+8),mdisp=f[2],pdisp=f[3],vdisp=f[4]))
e['vtables']=[dict(address=hex(v),rtti=name,col=list(c),bases=bases,slots=[dict(offset=hex(i*4),target=hex(t))for i,t in enumerate(slots)])]
e['one']=struct.unpack('<f',keep(0x101a1390,4,'one constant'))[0];assert e['one']==1.0
e['sign_mask']=list(struct.unpack('<4I',keep(0x101a13e0,16,'XOR sign mask')));assert e['sign_mask'][0]==0x80000000
e['save_tables']=[dict(name='ENTVARS_SELECTED',address='0x1021aae0',fields=[])]
for i in range(102):
 at=0x1021aae0+16*i;f=struct.unpack('<IIIhH',raw(at,16))
 if f[2]in [0x20,0x50,0x74,0x188,0x1a4,0x1d4,0x1d8,0x1ec]:
  keep(at,16,'entvars descriptor');e['save_tables'][0]['fields'].append(dict(record_va=hex(at),type_id=f[0],name=st(f[1]),offset=hex(f[2]),count=f[3],flags=f[4]))
nt=struct.unpack_from('<I',b,60)[0];rva=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',keep(base+rva,40,'export directory'));ob,nf,nn,fs,ns,os=ex[5:];e['exports']=[]
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target==0x100b9fe0:
  nr=struct.unpack('<I',keep(base+ns+4*i,4,'export name RVA'))[0];keep(base+os+2*i,2,'ordinal');keep(base+fs+4*ordinal,4,'export address')
  e['exports'].append(dict(name=st(base+nr),entry=hex(target),ordinal=ob+ordinal))
assert e['exports']==[dict(name='calc_subvelocity',entry='0x100b9fe0',ordinal=400)]
header=R/'external/hlsdk-portable/engine/eiface.h';names=re.findall(r'\(\*(pfn\w+)\s*\)',header.read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=names[(a-0x10222f48)//4])for a in [0x10222f94,0x10222f9c,0x10223044,0x1022309c]]
for p in ['analysis/server-calculation-resolvers/contract.md','analysis/server-entity-defaults/contract.md','analysis/server-targets/contract.md','analysis/server-pendulum-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-calc-position/contract.md','analysis/full-reverse-pass46-verification.json']:e['support_documents'].append(ref(R/p))
e['cases']=[dict(impulse=i+1,target=hex(t))for i,t in enumerate(struct.unpack('<8I',keep(0x100b8b24,32,'impulse switch')))]
e['limits']=['Five primary local bodies; no runtime validation or complete calc-family coverage.','Whole retained support bodies captured; transitive policy uses named prior contracts. CRT sqrt error handling and engine MakeVectors/GetAttachment implementation remain explicit boundaries.']
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('PASS 12 C / 12 ASM / 5 primary / native RTTI, switch and export')
