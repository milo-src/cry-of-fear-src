"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'101168b0':0x101168ec,'10116940':0x1011695a,'10116960':0x10116982,'101169e0':0x101169fa,'10116a00':0x10116a22}
SUPPORT={'10116990':0x101169de,'10116a30':0x10116a3a,'10016070':0x1001649f,'10115680':0x101159e6}
def verify():
 e=read(P/'evidence.json');b=Path(e['binary']).read_bytes()
 digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 assert e['sha256']==sha(b)==digest and e['target_executed'] is False
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 machine,count=struct.unpack_from('<HH',b,nt+4);assert machine==0x14c
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(count)]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in e['source_c']+e['support_documents']+e['ranges']:
  assert sha((R/q['path']).read_bytes())==q['sha256'],q['path']
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==5 and len(e['ranges'])==9
 ins={};rows=0
 for q,(a,end) in zip(e['ranges'],{**PRIMARY,**SUPPORT}.items()):
  lo=int(a,16);assert(q['entry'],q['start'],q['end_exclusive'],q['primary'])==('0x'+a,'0x'+a,hex(end),a in PRIMARY)
  assert q['binary_range_sha256']==sha(raw(lo,end-lo));pos=lo
  for line in (R/q['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code);rows+=1
   fields=line.split('\t')
   if len(fields)>=3 and re.fullmatch('[0-9a-f]{8}:',fields[0]):ins[int(fields[0][:-1],16)]=' '.join(fields[2].split())
  assert pos==end
 for q in e['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 index=read(R/'decompiled/server/partial-pass/index.json');assert index['target_sha256']==digest
 d=P/'rea';assert read(d/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=read(d/'request.json');assert request['sha256']==digest and request['target_executed'] is False
 assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in PRIMARY]
 records=read(d/'evidence.json')['records'];assert len(records)==5
 for i,(a,end) in enumerate(PRIMARY.items()):
  q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
  assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
  assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
  info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
  assert body['ranges']==[dict(start='0x'+a,end=hex(end-1))]
  assert body['available'] and body['contains_entry'] and not body['non_contiguous']
  assert body['total_bytes']==body['span_bytes']==end-int(a,16)
  old=next(x for x in index['functions']if x['address']=='0x'+a);c=e['source_c'][i]
  assert c['entry']==old['address'] and c['sha256']==old['sha256'] and old['body']['ranges']==body['ranges']
 # Actual E9 tails, not a CALL with a lost fallthrough. Decode relative targets.
 expected={0x10116955:(0xe9,0x10116990),0x101169f5:(0xe9,0x10116a30),0x1011696d:(0xe8,0x10116990),0x10116978:(0xe8,0x10116940),0x10116a0d:(0xe8,0x10116a30),0x10116a18:(0xe8,0x101169e0)}
 for a,(op,target)in expected.items():
  assert raw(a,1)[0]==op and a+5+struct.unpack('<i',raw(a+1,4))[0]==target
 for a in [0x10116976,0x10116981,0x10116a16,0x10116a21]:assert raw(a,1)==b'\xc3'
 for a in [0x1011695a,0x101169fa]:assert raw(a,6)==b'\xcc'*6
 assert raw(0x10116951,4)==raw(0x101169f1,4)==bytes.fromhex('8945085d')
 assert raw(0x10116a34,6)==bytes.fromhex('ff254c2f2210')
 # Unsigned JA and all table holes, pinned independently of generated evidence.
 assert raw(0x101168b6,12)==bytes.fromhex('83f806772aff2485ec681110')
 targets=[0x101168c9,0x101168c2,0x101168e5,0x101168d0,0x101168d7,0x101168e5,0x101168de]
 assert list(struct.unpack('<7I',raw(0x101168ec,28)))==targets and e['switch_table']==list(map(hex,targets))
 names={0x101e586c:'USE_OFF',0x101e5864:'USE_ON',0x101e5874:'USE_TOGGLE',0x101e5880:'USE_KILL',0x101e588c:'USE_NOT',0x101e5894:'USE_UNKNOWN!?'}
 for a,name in names.items():
  assert raw(a,len(name)+1)==name.encode()+b'\0' and e['literals'][hex(a)]==name
  s=next(s for s in sections if s[2]<=a-base<s[2]+s[3]);assert s[-1]&0x40000000 and not s[-1]&0x80000000
 for target,pointer in zip(targets,[0x101e586c,0x101e5864,0x101e5894,0x101e5874,0x101e5880,0x101e5894,0x101e588c]):
  assert raw(target,7)==b'\xb8'+struct.pack('<I',pointer)+b'\x5d\xc3'
 # Engine slot names come from checked SDK order, not a resource-name guess.
 h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
 api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
 for a,name in {0x10222f48:'pfnPrecacheModel',0x10222f4c:'pfnPrecacheSound',0x102230c4:'pfnLoadFileForMe',0x102230c8:'pfnFreeFile',0x1022303c:'pfnAlertMessage'}.items():assert api[(a-0x10222f48)//4]==name
 assert re.search(r'int\s*\(\*pfnPrecacheSound\)\( const char \*s \)',h)
 p=subprocess.run([sys.executable,'-X','utf8',str(P/'fixtures.py')],capture_output=True,text=True,encoding='utf8');assert p.returncode==0,p.stderr
 fixtures=json.loads(p.stdout);assert fixtures['result']=='PASS' and fixtures['cases']==3876 and fixtures['native_subset_steps']==60775
 notes=read(P/'notes.json')['functions'];assert len(notes)==5 and [x['address']for x in notes]==['0x'+a for a in PRIMARY]
 return dict(result='PASS',target_executed=False,primary_bodies=5,existing_source_c=5,new_c=0,primary_bytes=180,support_bodies=4,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=5,direct_calls=4,direct_tail_jumps=2,table_selectors=7,native_subset_fixtures=fixtures,limits='Five primary bodies statically audited and interpreted with explicit resource helper mocks; caller audits are supporting evidence, not newly counted REVIEW. No target execution, resource loading, reconstructed-source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
