"""PASS280 group A: static original PE capture, never executes the target."""
from pathlib import Path
import struct,re,hashlib,json,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
PAIRS=[('CCSAWP',0x1011e820,0x1011eea0,0x101e6808,0x1021b750,1),('CCSAug',0x1011e860,0x1011ef00,0x101e6800,0x1021b740,1),('CCSBomb',0x1011e8a0,0x1011ef60,0x101e6810,0x1021b760,3),('CCSElites',0x1011e8e0,0x1011efc0,0x101e6818,0x1021b790,1),('CCSFamas',0x1011e920,0x1011f020,0x101e6824,0x1021b7a0,2)]
sha=lambda x:hashlib.sha256(x).hexdigest()
def load_pe():
 b=BINARY.read_bytes();assert sha(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0';o=nt+24;assert struct.unpack_from('<H',b,o)[0]==0x10b
 n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0];secs=[struct.unpack_from('<8sIIII',b,o+sz+i*40)for i in range(n)]
 def raw(a,n):
  for _,vs,rva,rs,rp in secs:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError(hex(a))
 return b,raw

def run():
 b,raw=load_pe();e={'binary':BINARY.as_posix(),'binary_sha256':SHA,'target_executed':False,'primary_bodies':10,'primary_bytes':720,'ranges':[],'raw':[],'dependencies':[],'points':[],'classes':[],'save_tables':[],'vtables':[]};seen=set()
 def pin(a,n,label):
  data=raw(a,n)
  if(a,n)not in seen:e['raw'].append({'address':hex(a),'bytes':n,'bytes_hex':data.hex(),'sha256':sha(data),'label':label});seen.add((a,n))
  return data
 def string(a,label):
  data=bytearray()
  while True:
   v=raw(a+len(data),1);data+=v
   if v==b'\0':break
  pin(a,len(data),label);return data[:-1].decode('ascii')
 for name,restore,save,block,table,count in PAIRS:
  assert string(block,'block '+name)==name;descs=[]
  for i in range(count):
   a=table+16*i;data=pin(a,16,name+' descriptor');typ,np,offset,c,flags=struct.unpack('<IIIhH',data);field=string(np,'field name '+name)
   assert c==1 and flags==0
   descs.append({'address':hex(a),'type':typ,'name_pointer':hex(np),'name':field,'offset':hex(offset),'count':c,'flags':flags,'generic_width':struct.unpack('<I',raw(0x1021b140+typ*4,4))[0]})
  e['save_tables'].append({'name':name,'address':hex(table),'count':count,'descriptors':descs})
  refs={hex(a):b.count(struct.pack('<I',a))for a in [restore,save]};assert list(refs.values())==[0,0]
  rtti={s:b.find((s+name+'@@').encode())for s in ['.?AV','.?AU']};assert all(x==-1 for x in rtti.values())
  e['classes'].append({'section_name':name,'identity_scope':'Literal block name; no class RTTI/vtable attachment established','block_pointer':hex(block),'restore':hex(restore),'save':hex(save),'table':hex(table),'count':count,'exact_le32_entry_occurrences':refs,'rtti_mangled_byte_search':rtti,'limits':'Negative byte searches do not prove dead code, unreachable methods, or absence of indirect construction.'})
  for a,length,kind in[(restore,49,'Restore'),(save,95,'Save')]:
   src=ROOT/f'decompiled/server/partial-pass/functions/0x{a:08x}.c';source=src.read_text('utf8');m=re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',source);assert int(m[1],16)==a and int(m[2],16)+1==a+length
   end=a+length;asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel',f'--start-address={a:#x}',f'--stop-address={end:#x}',str(BINARY)],text=True);ins=[];pos=a
   for line in asm.splitlines():
    m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
    if m:
     at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code)
    fs=line.split('\t')
    if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):ins.append({'address':hex(int(fs[0][:-1],16)),'instruction':' '.join(fs[2].split())})
   assert pos==end;data=raw(a,length)
   e['ranges'].append({'entry':hex(a),'start':hex(a),'end_exclusive':hex(end),'bytes':length,'name':name+'_'+kind+'Fields','kind':kind,'section_name':name,'block_pointer':hex(block),'table':hex(table),'count':count,'native_hex':data.hex(),'native_sha256':sha(data),'assembly':asm,'instructions':ins,'source':src.relative_to(ROOT).as_posix(),'source_sha256':sha(src.read_bytes())})
   # Every original instruction retained as a semantic checkpoint; meanings of sequences are in audit.
   e['points'] += [dict(x,body=hex(a),meaning=name+' '+kind+' original instruction')for x in ins]
 pin(0x1021b140,72,'Generic serializer type sizes; type12/type15/type10 each four bytes')
 for a in [0x1021aae0,0x1021af50]:
  row=pin(a,16,'Native ENTVARS name selector descriptor');typ,np,off,c,f=struct.unpack('<IIIhH',row);string(np,'ENTVARS field name')
 for path in ['analysis/server-spread-callers/contract.md','analysis/server-serializer/contract.md','analysis/server-customdecal-senders/native_vm.py']+[f'decompiled/server/partial-pass/functions/0x{a:08x}.c'for a in [0x1011ede0,0x1011e7a0,0x1011adc0,0x10117010]]:
  f=ROOT/path;e['dependencies'].append({'path':path,'sha256':sha(f.read_bytes()),'new_primary':False})
 e['ranges'].sort(key=lambda x:int(x['entry'],16));e['instruction_count']=sum(len(x['instructions'])for x in e['ranges']);(P/'audit-a.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf8')
 return {'result':'PASS','bodies':10,'bytes':720,'instructions':e['instruction_count'],'raw':len(e['raw']),'tables':len(e['save_tables']),'fields':sum(x['count']for x in e['save_tables']),'runtime_class_attachment':'not established'}
if __name__=='__main__':print(json.dumps(run()))
