"""Read-only PE mapping and complete objdump capture for PASS293; never loads DLL."""
from pathlib import Path
import hashlib,json,re,struct,subprocess
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
BINARY=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
EXPECTED='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda b:hashlib.sha256(b).hexdigest()

class PE:
 def __init__(self,path=BINARY):
  self.data=path.read_bytes();assert H(self.data)==EXPECTED
  nt=struct.unpack_from('<I',self.data,60)[0]
  n=struct.unpack_from('<H',self.data,nt+6)[0];sz=struct.unpack_from('<H',self.data,nt+20)[0]
  self.base=struct.unpack_from('<I',self.data,nt+52)[0]
  self.sections=[struct.unpack_from('<8sIIII',self.data,nt+24+sz+40*i)for i in range(n)]
 def raw(self,a,n):
  for _,vs,rva,rs,rp in self.sections:
   d=a-self.base-rva
   if 0<=d and d+n<=rs:return self.data[rp+d:rp+d+n]
  raise ValueError(hex(a))
 def u(self,a):return struct.unpack('<I',self.raw(a,4))[0]
 def z(self,a):
  out=b''
  while self.raw(a,1)!=b'\0':
   out+=self.raw(a,1);a+=1;assert len(out)<4096
  return out.decode('ascii')
 def pin(self,a,n,label):
  d=self.raw(a,n);return dict(address=hex(a),size=n,bytes_hex=d.hex(),sha256=H(d),label=label)

def disassemble(pe,a,n):
 asm=subprocess.check_output(['objdump','-d','-Mintel',f'--start-address={a}',f'--stop-address={a+n}',str(BINARY)],text=True)
 native=b'';ins=[]
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16);p=bytes.fromhex(m[2]);assert at==a+len(native)and pe.raw(at,len(p))==p;native+=p
  parts=line.split('\t')
  if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins.append(dict(address='0x'+parts[0][:-1],instruction=' '.join(parts[2].split())))
 assert len(native)==n
 return dict(entry=hex(a),start=hex(a),end_exclusive=hex(a+n),bytes=n,native_hex=native.hex(),native_sha256=H(native),assembly=asm,instructions=ins)

def capture():
 pe=PE();scope=json.loads((OUT/'scope.json').read_text('utf8'));ranges=[]
 for row in scope['functions']:
  assert H((ROOT/row['source']).read_bytes())==row['source_sha256']
  r=disassemble(pe,int(row['entry'],16),row['bytes']);r.update(source=row['source'],source_sha256=row['source_sha256']);ranges.append(r)
 return dict(binary=BINARY.as_posix(),binary_sha256=EXPECTED,target_executed=False,ranges=ranges,primary_count=len(ranges),primary_bytes=sum(r['bytes']for r in ranges),instructions=sum(len(r['instructions'])for r in ranges))

if __name__=='__main__':print(json.dumps(capture(),ensure_ascii=False,indent=2))
