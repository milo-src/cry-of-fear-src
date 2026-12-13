"""Independent original-engine PE/byte verification for the bounded CDAudio bridge.
--capture only invokes read-only objdump and saves textual assembly. No DLL loads.
This verifies retained evidence, not execution/network/audio equivalence.
"""
from pathlib import Path
import argparse,hashlib,json,re,struct,subprocess
P=Path(__file__).resolve().parent
EXPECTED_SHA='9dd34e536c4bb7cda3bc1bc4f0f5f6163687566a16f35c0ea0be59f93da62875'
EXPECTED_RANGES={
 '01da3ee2':'01da3f26','01da3f26':'01da3ffe','01d7e256':'01d7e2d6',
 '01d38bb1':'01d38bf6','01d38bf6':'01d38c35','01d86414':'01d86429',
 '01d1fae5':'01d1faf4','01d2057b':'01d2090b','01d20a38':'01d20a3c',
 '01d440eb':'01d44140','01de2a5d':'01de2b3b'}
def digest(data):return hashlib.sha256(data).hexdigest()
class PE:
 def __init__(self,path):
  self.data=path.read_bytes();d=self.data
  assert d[:2]==b'MZ';nt=struct.unpack_from('<I',d,0x3c)[0];assert d[nt:nt+4]==b'PE\0\0'
  machine,nsections=struct.unpack_from('<HH',d,nt+4);assert machine==0x14c
  optsize=struct.unpack_from('<H',d,nt+20)[0];op=nt+24;assert struct.unpack_from('<H',d,op)[0]==0x10b
  self.base=struct.unpack_from('<I',d,op+28)[0];sh=op+optsize
  self.sections=[]
  for i in range(nsections):
   name,vsize,rva,rsize,offset,_,_,_,_,flags=struct.unpack_from('<8sIIIIIIHHI',d,sh+40*i)
   assert offset+rsize<=len(d)
   self.sections.append((rva,rsize,offset))
 def raw(self,va,size):
  assert va>=self.base and size>=0;rva=va-self.base
  matches=[(rsize,offset,rva-start) for start,rsize,offset in self.sections if start<=rva and rva+size<=start+rsize]
  assert len(matches)==1,(hex(va),size,matches)
  _,off,delta=matches[0];return self.data[off+delta:off+delta+size]
def check_asm(path,pe,start,end):
 pos=start;instructions={};allbytes=bytearray()
 for line in path.read_text(encoding='utf-8').splitlines():
  m=re.match(r'^\s*([0-9a-f]{7,8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if not m:continue
  address=int(m[1],16);encoded=bytes.fromhex(m[2]);assert address==pos,(path,address,pos)
  assert encoded==pe.raw(address,len(encoded));allbytes.extend(encoded);pos+=len(encoded)
  columns=line.split('\t')
  if len(columns)>=3:
   text=' '.join(columns[2].split())
   if text:instructions[address]=text
 assert pos==end and bytes(allbytes)==pe.raw(start,end-start),(path,hex(pos),hex(end))
 assert instructions and start in instructions
 return instructions

def run(capture=False):
 e=json.loads((P/'bridge.json').read_text(encoding='utf-8'));binary=Path(e['binary']);pe=PE(binary)
 assert e['sha256']==EXPECTED_SHA==digest(pe.data) and pe.base==0x1d00000
 assert e['image_base']=='01d00000'
 assert {x['start']:x['end_exclusive'] for x in e['ranges']}==EXPECTED_RANGES
 assert len(e['ranges'])==len(EXPECTED_RANGES)
 out=P/'bridge-native'
 if capture:out.mkdir(exist_ok=True)
 allins={};totalbytes=0
 for row in e['ranges']:
  start=int(row['start'],16);end=int(row['end_exclusive'],16);size=end-start
  data=pe.raw(start,size);assert size==row['size'] and data.hex()==row['hex'] and digest(data)==row['sha256']
  asm=out/f'{start:08x}.asm'
  if capture:
   result=subprocess.run(['objdump','-d','-Mintel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(binary)],capture_output=True,text=True,check=True)
   asm.write_text(result.stdout,encoding='utf-8')
  body=check_asm(asm,pe,start,end);assert not(set(body)&set(allins));allins.update(body);totalbytes+=size
 seen=set()
 for row in e['raw']:
  address=int(row['address'],16);size=row['size'];assert(address,size)not in seen;seen.add((address,size))
  data=pe.raw(address,size);assert data.hex()==row['hex'] and digest(data)==row['sha256']
 # Independent semantic anchors: table targets and service record, not JSON labels.
 for cell,want in [(0x1ecedbc,0x1da3f26),(0x1ecee38,0x1da865d),(0x1ecee0c,0x1df3aca)]:
  assert struct.unpack('<I',pe.raw(cell,4))[0]==want
 assert struct.unpack('<III',pe.raw(0x1eae6d4,12))==(9,0x1eae9a0,0x1d38bf6)
 assert pe.raw(0x1eae9a0,14)==b'svc_stufftext\0'
 assert pe.raw(0x1ebeb60,3)==b'cd\0'
 for a,text in [(0x1ea9608,b'play\0'),(0x1ea9640,b'pause\0'),(0x1ea9638,b'fadeout\0'),(0x1ec1cc8,b'%s\0')]:assert pe.raw(a,len(text))==text
 anchors={0x1d86417:'push 0x1d1fae5',0x1d8641c:'push 0x1ebeb60',0x1d86421:'call 0x1d44eff',
  0x1d1fae8:'mov ecx,0x1eef990',0x1d1faed:'call 0x1d2057b',
  0x1da3f53:'call 0x1e725ae',0x1da3f78:'jle 0x1da3f99',0x1da3f9e:'call 0x1da3ee2',
  0x1da3fd5:'call 0x1d7e256',0x1d7e2a5:'push 0x9',0x1d7e2b1:'call 0x1d4705f',0x1d7e2ca:'call 0x1d47171',
  0x1d38c06:'call 0x1d38bb1',0x1d38c29:'call 0x1d440eb',
  0x1d207dd:'push 0x0',0x1d207e1:'call 0x1d44cfe',0x1d207ea:'call 0x1e71a46',0x1d207fb:'call DWORD PTR [edx+0x8]',
  0x1d208e6:'push 0x1ea9640',0x1d20903:'call DWORD PTR [edx+0x10]'}
 for a,text in anchors.items():assert allins[a]==text,(hex(a),allins.get(a),text)
 return dict(result='PASS',binary_sha256=EXPECTED_SHA,ranges=len(e['ranges']),range_bytes=totalbytes,
  decoded_instructions=len(allins),raw_records=len(e['raw']),semantic_anchors=len(anchors),
  assembly_directory='bridge-native',target_executed=False,
  scope='Bounded original engine bridge byte/ABI evidence; no engine REVIEW recount, runtime transport/command scheduling or audio playback equivalence.')
if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--capture',action='store_true');args=parser.parse_args()
 print(json.dumps(run(args.capture)))
