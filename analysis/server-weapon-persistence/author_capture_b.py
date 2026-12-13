"""PASS280 B: read-only static PE capture of ten persistence wrappers."""
from pathlib import Path
import struct,hashlib,json,re,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
PAIRS=[('CCSFlashbang',0x1011e960,0x1011f080,0x1021b7c0,4,0x101e6830,None),('CCSG3SG1',0x1011e9a0,0x1011f0e0,0x1021b800,1,0x101e6840,None),('CCSM4A1',0x1011e9e0,0x1011f140,0x1021b810,1,0x101e684c,None),('CM16',0x1011eae0,0x1011f2c0,0x1021b730,1,0x101e67e4,0x101b2264),('CMobile',0x1011eb20,0x1011f320,0x1021b540,3,0x101e6784,0x101b26c8)]
sha=lambda x:hashlib.sha256(x).hexdigest()
def run():
 b=BINARY.read_bytes();assert sha(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0';op=nt+24;num=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,op+28)[0];assert struct.unpack_from('<H',b,op)[0]==0x10b
 se=[struct.unpack_from('<8sIIII',b,op+sz+40*i)for i in range(num)]
 def raw(a,n):
  for _,vs,rva,rs,rp in se:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 def u(a):return struct.unpack('<I',raw(a,4))[0]
 def string(a):
  out=b''
  while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1);assert len(out)<256
  return out.decode('ascii')
 e={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'primary_bodies':10,'primary_bytes':720,'ranges':[],'raw':[],'points':[],'pairs':[],'dependencies':[]};seen=set();allins={}
 def pin(a,n,meaning):
  if(a,n)not in seen:
   v=raw(a,n);e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':v.hex(),'sha256':sha(v),'meaning':meaning});seen.add((a,n))
 def textpin(a):
  text=string(a);pin(a,len(text)+1,text);return text
 def occurrences(a):
  hits=[]
  for name,vs,rva,rs,rp in se:
   start=rp
   while True:
    at=b.find(struct.pack('<I',a),start,rp+rs)
    if at<0:break
    hits.append({'section':name.strip(b'\0').decode(),'address':hex(base+rva+at-rp)});start=at+1
  return hits
 cat=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 for name,rest,save,tab,count,label,vp in PAIRS:
  assert textpin(label)==name
  pair={'section_name':name,'section_literal':hex(label),'restore':hex(rest),'save':hex(save),'descriptor_table':hex(tab),'descriptor_count':count,'fields':[],'exact_pointer_occurrences':{},'vtable':hex(vp)if vp else None}
  pin(tab,count*16,name+' descriptor table')
  for i in range(count):
   at=tab+i*16;ty,na,off,cn,fl=struct.unpack('<IIIhH',raw(at,16));na_text=textpin(na);width=u(0x1021b140+4*ty)
   pair['fields'].append({'descriptor':hex(at),'type':ty,'name':na_text,'name_pointer':hex(na),'offset':hex(off),'count':cn,'flags':fl,'generic_element_bytes':width,'interval':[hex(off),hex(off+cn*width)]})
  if vp:
   assert u(vp+0x38)==save and u(vp+0x3c)==rest;pin(vp-4,0x44,name+' vtable prefix and COL predecessor');col=u(vp-4);pin(col,20,name+' COL');td=u(col+12);pin(td,8+len(string(td+8))+1,name+' type descriptor');assert string(td+8)=='.?AV'+name+'@@';ch=u(col+16);pin(ch,16,name+' class hierarchy');num=u(ch+8);ba=u(ch+12);pin(ba,4*num,name+' base descriptor pointers');bases=[]
   for i in range(num):
    bc=u(ba+4*i);pin(bc,24,'RTTI base class descriptor');bt=u(bc);bn=string(bt+8);pin(bt,8+len(bn)+1,'RTTI base type '+bn);bases.append({'descriptor':hex(bc),'type_descriptor':hex(bt),'name':bn})
   pair['rtti']={'col':hex(col),'type_descriptor':hex(td),'class_hierarchy':hex(ch),'base_array':hex(ba),'bases':bases,'save_slot':'0x38','restore_slot':'0x3c'}
  else:
   spelling=('.?AV'+name+'@@').encode();assert spelling not in b;pair['rtti_exact_name_occurrences']=0;pair['identity_limit']='Section-name evidence only; no direct LE32 entry references or matching RTTI type-name found. Runtime linkage not established.'
  for a,size,kind in[(rest,49,'Restore'),(save,95,'Save')]:
   hits=occurrences(a);pair['exact_pointer_occurrences'][hex(a)]=hits
   if not vp:assert not hits
   end=a+size;src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';source=src.read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+)',source);assert int(m[1],16)==a and int(m[2],16)+1==end
   af=P/f'{a:08x}.asm';asm=af.read_text('utf8')if af.exists()else subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True)
   pos=a;ins=[]
   for line in asm.splitlines():
    m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
    if m:
     at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
    fs=line.split('\t')
    if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):
     at=int(fs[0][:-1],16);t=' '.join(fs[2].split());ins.append({'address':hex(at),'instruction':t});allins[at]=t
   assert pos==end
   e['ranges'].append({'entry':hex(a),'end_exclusive':hex(end),'bytes':size,'native_hex':raw(a,size).hex(),'native_sha256':sha(raw(a,size)),'assembly':asm,'instructions':ins,'source':src.relative_to(ROOT).as_posix(),'source_sha256':sha(src.read_bytes()),'proposed_name':name+'_'+kind})
   offsets={4:'Initial caller reader argument',9:'Call shared Weapon Restore',14:'Test complete EAX, not AL',23:'Reread reader after parent',26:'Own descriptor count',34:'Immutable section name',39:'ReadFields full four-DWORD ABI',46:'RET4 preserves full EAX'}if kind=='Restore'else{5:'Cache writer before parent',11:'Call shared Weapon Save',16:'Test complete EAX, not AL',26:'Fresh object pev after parent',41:'Read targetname at V+1d0',47:'Fresh global stringbase',61:'Branch targetname zero only',63:'ADD32 targetname pointer',68:'WriteFields five-DWORD ABI',79:'ADD32 classname fallback',84:'WriteFields same cached writer',92:'RET4 preserves full EAX'}
   for off,meaning in offsets.items():e['points'].append({'address':hex(a+off),'instruction':allins[a+off],'meaning':name+' '+kind+': '+meaning})
  e['pairs'].append(pair)
 pin(0x1021b140,72,'All 18 serializer generic field widths')
 for at in[0x1021aae0,0x1021af50]:
  pin(at,16,'Native ENTVARS classname/targetname descriptor');textpin(u(at+4))
 for a in[0x1011e7a0,0x1011ede0,0x10117010,0x1011adc0]:
  marker='[REVIEW server:'+hex(a)+']';start=cat.index(marker);end=cat.index('[/REVIEW]',start)+9;src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c'
  e['dependencies'].append({'address':hex(a),'reviewed':True,'catalog_review':cat[start:end],'source':src.relative_to(ROOT).as_posix(),'source_sha256':sha(src.read_bytes())})
 for path in['analysis/server-spread-callers/contract.md','analysis/server-serializer/contract.md','analysis/server-customdecal-senders/native_vm.py']:
  f=ROOT/path;e['dependencies'].append({'path':path,'sha256':sha(f.read_bytes()),'new_primary':False})
 e['instruction_count']=len(allins);e['ranges'].sort(key=lambda r:int(r['entry'],16));out=P/'audit-b.json';out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 fp=P/'fixtures_b.py';fm=P/'fixtures_b.md'
 if fp.exists():
  import sys
  result=json.loads(subprocess.check_output([sys.executable,'-X','utf8',str(fp)],text=True,encoding='utf8'));e['fixtures']={'script':fp.relative_to(ROOT).as_posix(),'script_sha256':sha(fp.read_bytes()),'report':fm.relative_to(ROOT).as_posix(),'report_sha256':sha(fm.read_bytes()),**result}
  out.write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 return {'result':'PASS','bodies':10,'bytes':720,'instructions':len(allins),'raw_pins':len(e['raw']),'points':len(e['points'])}
if __name__=='__main__':print(json.dumps(run()))
