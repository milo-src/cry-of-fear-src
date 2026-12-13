"""PASS289 C PE/support capture, stdout only; never executes the target."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,shutil
ROOT=Path(__file__).resolve().parents[2];HERE=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY=[0x1006c710,0x1006c750]
SUPPORT=[0x100c19a0,0x100c1ec0,0x10117010,0x1011adc0,0x1011b3c0,0x10116c50,0x1006c560,0x1006c940]
def capture():
 b=BINARY.read_bytes();assert H(b)==SHA;nt=struct.unpack_from('<I',b,60)[0];o=nt+24;ss=o+struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,o+28)[0]
 secs=[struct.unpack_from('<8sIIII',b,ss+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,_,va,size,pos in secs:
   k=a-base-va
   if 0<=k and k+n<=size:return b[pos+k:pos+k+n]
  raise AssertionError((a,n))
 def offset(a):
  for _,_,va,size,pos in secs:
   if 0<=a-base-va<size:return pos+a-base-va
  raise AssertionError(a)
 ranges=[]
 for a in PRIMARY+SUPPORT:
  source=f'decompiled/server/partial-pass/functions/0x{a:08x}.c';sb=(ROOT/source).read_bytes();m=re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive',sb);assert int(m[1],16)==a;end=int(m[2],16)+1
  asm=subprocess.check_output([shutil.which('objdump'),'-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={end}',str(BINARY)],text=True);ins=[];pc=a
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pc and raw(at,len(code))==code;pc+=len(code);ins.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
  assert pc==end;code=raw(a,end-a)
  ranges.append(dict(entry=hex(a),end_exclusive=hex(end),bytes=end-a,file_offset=offset(a),native_hex=code.hex(),native_sha256=H(code),source=source,source_sha256=H(sb),instructions=ins,assembly=asm,primary=a in PRIMARY))
 pins=[(0x10212c28,16,'one own TYPEDESCRIPTION'),(0x101b8bb8,20,'m_flElectrocuteTime NUL'),(0x101b8e6c,11,'CSewerboss NUL'),(0x101b8e90,8,'double2.5'),(0x1011b0e8,4,'writer switch type15 target'),(0x10116ffc,4,'reader switch type15 target'),(0x1021b17c,4,'generic size type15')]
 rawpins=[dict(address=hex(a),size=n,file_offset=offset(a),bytes_hex=raw(a,n).hex(),sha256=H(raw(a,n)),label=label)for a,n,label in pins]
 paths=['analysis/server-customdecal-senders/native_vm.py','analysis/server-serializer/contract.md','analysis/server-serializer/10116c50.asm','analysis/server-serializer/1011adc0.asm','analysis/server-save-dispatch/contract.md']
 return dict(binary=BINARY.as_posix(),binary_sha256=SHA,image_base=hex(base),sections=[dict(name=s[0].rstrip(b'\0').decode(),virtual_size=s[1],rva=s[2],raw_size=s[3],raw_offset=s[4])for s in secs],target_executed=False,new_review_credit=0,primary_count=2,primary_bytes=144,ranges=ranges,raw=rawpins,dependencies=[dict(source=p,source_sha256=H((ROOT/p).read_bytes()))for p in paths])
if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
