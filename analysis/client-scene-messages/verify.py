from pathlib import Path
import hashlib,json,re,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def module(doc,digest):
 b=Path(doc['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==doc['sha256']==digest
 nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in doc.get('source_c',[])+doc.get('sources',[])+doc.get('support_documents',[]):assert sha(R/q['path'])==q['sha256'],q['path']
 ins={};rows=0
 for q in doc['ranges']:
  p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
  assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
  for line in p.read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs);rows+=1
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==hi
 for q in doc['raw']:
  bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
 return raw,ins,rows

raw,ins,rows=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
assert e['primary']==['10090860','100b32a0','1008bc10'] and e['module']=='client' and e['target_executed'] is False
assert len(e['source_c'])==11 and len(e['ranges'])==15
meta=json.loads((R/'decompiled/client/captures/scene-messages-native/capture.json').read_text(encoding='utf8'))
rea=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records={x['evidence_id']:x for x in rea['records']}
assert meta['binary_sha256']==e['sha256'] and len(meta['functions'])==3
for f in meta['functions']:
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['subject']['digest']['sha256']==e['sha256'] and q['parameters']['procedure']==f['procedure']
 p=R/'decompiled/client/captures/scene-messages-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
assert json.loads((P/'rea-request.json').read_text())['target_executed'] is False

# Explicit instruction expectations frozen after reading the primary and bounded support blocks.
points={
0x1001d5a3:'cmp DWORD PTR [ebp+0xc],0x7',
0x1001d5a7:'mov ecx,0x65',
0x1001d5ac:'mov eax,DWORD PTR [ebp+0x8]',
0x1001d5b1:'mov esi,eax',
0x1001d5b3:'mov edi,0x101b2608',
0x1001d5b8:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1001d5ba:'je 0x1001d5c2',
0x1001d5bd:'xor eax,eax',
0x1001d5c1:'ret',
0x1001d5c2:'mov esi,eax',
0x1001d5c4:'mov ecx,0x65',
0x1001d5c9:'mov edi,0x101b2608',
0x1001d5ce:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x1001d5d0:'call 0x1004dfd0',
0x1001d5d6:'mov eax,0x1',
0x1001d5dd:'ret',
0x10053823:'cmp DWORD PTR [ebp+0x8],0x1',
0x10053827:'je 0x1005382d',
0x10053829:'xor eax,eax',
0x1005382c:'ret',
0x1005382d:'mov eax,DWORD PTR [ebp+0xc]',
0x10053830:'mov ecx,0x2b',
0x10053836:'mov esi,DWORD PTR [ebp+0x10]',
0x1005383a:'mov DWORD PTR [eax],0x1018f830',
0x10053840:'mov edi,0x105457b0',
0x10053845:'rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]',
0x10053847:'call 0x10053810',
0x1005384d:'mov eax,0x1',
0x10053854:'ret',
0x1007b586:'cmp DWORD PTR ds:0x101905e0,0xffffffff',
0x1007b58d:'je 0x1007b59c',
0x1007b58f:'cmp DWORD PTR ds:0x101905e4,0xffffffff',
0x1007b596:'jne 0x1007bacc',
0x1007d310:'cmp DWORD PTR ds:0x105436fc,0x0',
0x1007d317:'jne 0x1007d335',
0x1007d319:'cmp DWORD PTR ds:0x105593b8,0x0',
0x1007d320:'je 0x1007d332',
0x1007d322:'call DWORD PTR ds:0x101b26d4',
0x1007d328:'mov ecx,DWORD PTR ds:0x105593bc',
0x1007d32e:'cmp ecx,DWORD PTR [eax]',
0x1007d330:'je 0x1007d335',
0x1007d332:'xor eax,eax',
0x1007d334:'ret',
0x1007d335:'mov eax,0x1',
0x1007d33a:'ret',
0x10080853:'mov eax,DWORD PTR [ebp+0xc]',
0x10080856:'mov ds:0x105440b8,eax',
0x1008085b:'mov eax,DWORD PTR [ebp+0x8]',
0x1008085e:'mov DWORD PTR ds:0x105440bc,0x0',
0x10080868:'mov DWORD PTR ds:0x105440c0,0x0',
0x10080872:'mov ds:0x105440b4,eax',
0x10080878:'ret',
0x100808b0:'mov ecx,DWORD PTR ds:0x105440bc',
0x100808b6:'lea edx,[ecx+0x1]',
0x100808b9:'cmp edx,DWORD PTR ds:0x105440b8',
0x100808bf:'jle 0x100808cf',
0x100808c1:'mov DWORD PTR ds:0x105440c0,0x1',
0x100808cb:'or eax,0xffffffff',
0x100808ce:'ret',
0x100808cf:'mov eax,ds:0x105440b4',
0x100808d4:'mov DWORD PTR ds:0x105440bc,edx',
0x100808da:'movzx eax,BYTE PTR [eax+ecx*1]',
0x100808de:'ret',
0x100808e0:'mov ecx,DWORD PTR ds:0x105440bc',
0x100808e6:'lea edx,[ecx+0x1]',
0x100808e9:'cmp edx,DWORD PTR ds:0x105440b8',
0x100808ef:'jle 0x100808ff',
0x100808f1:'mov DWORD PTR ds:0x105440c0,0x1',
0x100808fb:'or eax,0xffffffff',
0x100808fe:'ret',
0x100808ff:'mov eax,ds:0x105440b4',
0x10080904:'mov DWORD PTR ds:0x105440bc,edx',
0x1008090a:'movsx eax,BYTE PTR [eax+ecx*1]',
0x1008090e:'ret',
0x100809b1:'mov esi,DWORD PTR ds:0x105440bc',
0x100809b8:'lea edi,[esi+0x4]',
0x100809bb:'cmp edi,DWORD PTR ds:0x105440b8',
0x100809c1:'jle 0x100809d3',
0x100809c4:'mov DWORD PTR ds:0x105440c0,0x1',
0x100809ce:'or eax,0xffffffff',
0x100809d2:'ret',
0x100809d3:'mov eax,ds:0x105440b4',
0x100809d8:'mov DWORD PTR ds:0x105440bc,edi',
0x100809df:'movzx edx,BYTE PTR [eax+esi*1+0x3]',
0x100809e4:'movzx ecx,BYTE PTR [eax+esi*1+0x2]',
0x100809e9:'shl edx,0x8',
0x100809ec:'add edx,ecx',
0x100809ee:'movzx ecx,BYTE PTR [eax+esi*1+0x1]',
0x100809f3:'movzx eax,BYTE PTR [eax+esi*1]',
0x100809f7:'shl edx,0x8',
0x100809fa:'add edx,ecx',
0x100809fc:'shl edx,0x8',
0x100809ff:'add eax,edx',
0x10080a02:'ret',
0x10080a62:'mov edi,DWORD PTR ds:0x105440b8',
0x10080a68:'xor esi,esi',
0x10080a6a:'mov BYTE PTR ds:0x105440c8,0x0',
0x10080a71:'mov eax,ds:0x105440bc',
0x10080a76:'inc eax',
0x10080a77:'cmp eax,edi',
0x10080a79:'jg 0x10080a98',
0x10080a7b:'call 0x100808e0',
0x10080a80:'cmp eax,0xffffffff',
0x10080a83:'je 0x10080a98',
0x10080a85:'test eax,eax',
0x10080a87:'je 0x10080a98',
0x10080a89:'mov BYTE PTR [esi+0x105440c8],al',
0x10080a8f:'inc esi',
0x10080a90:'cmp esi,0x7ff',
0x10080a96:'jb 0x10080a71',
0x10080a98:'cmp esi,0x800',
0x10080a9e:'jae 0x10080aaf',
0x10080aa1:'mov BYTE PTR [esi+0x105440c8],0x0',
0x10080aa8:'mov eax,0x105440c8',
0x10080aae:'ret',
0x10080aaf:'call 0x100b4bae',
0x1008bc10:'push 0x10090860',
0x1008bc15:'push 0x1015175c',
0x1008bc1a:'call DWORD PTR ds:0x101b2650',
0x1008bc20:'push 0x10090780',
0x1008bc25:'push 0x10151768',
0x1008bc2a:'call DWORD PTR ds:0x101b2650',
0x1008bc30:'push 0x10090670',
0x1008bc35:'push 0x10151774',
0x1008bc3a:'call DWORD PTR ds:0x101b2650',
0x1008bc40:'push 0x10090740',
0x1008bc45:'push 0x10151780',
0x1008bc4a:'call DWORD PTR ds:0x101b2650',
0x1008bc53:'ret',
0x1008d711:'mov eax,ds:0x101905e0',
0x1008d716:'cmp eax,0xffffffff',
0x1008d719:'jle 0x1008d74f',
0x1008d71b:'cmp DWORD PTR ds:0x101905e4,0xffffffff',
0x1008d722:'jle 0x1008d74f',
0x1008d724:'mov ecx,DWORD PTR [edi+0x30]',
0x1008d727:'cmp eax,DWORD PTR [ecx+0x2e4]',
0x1008d72d:'jne 0x1008d74f',
0x1008d72f:'lea eax,[eax+eax*2]',
0x1008d732:'movq xmm0,QWORD PTR [ecx+eax*4+0xb60]',
0x1008d73b:'movq QWORD PTR ds:0x10550f00,xmm0',
0x1008d743:'mov eax,DWORD PTR [ecx+eax*4+0xb68]',
0x1008d74a:'mov ds:0x10550f08,eax',
0x10090863:'push ecx',
0x10090866:'push DWORD PTR [ebp+0xc]',
0x10090869:'mov DWORD PTR ds:0x105457ac,0x0',
0x10090873:'push DWORD PTR [ebp+0x10]',
0x10090876:'call 0x10080850',
0x1009087e:'call 0x100808b0',
0x10090883:'mov esi,eax',
0x10090885:'call 0x100808b0',
0x1009088a:'mov ds:0x105458b0,eax',
0x1009088f:'call 0x10080a60',
0x10090894:'mov ds:0x1018a3f0,eax',
0x10090899:'call 0x100808b0',
0x1009089e:'mov ecx,DWORD PTR ds:0x105458b0',
0x100908a4:'mov ds:0x105457ac,eax',
0x100908a9:'cmp ecx,0x6',
0x100908ac:'jne 0x100908e0',
0x100908ae:'mov eax,ds:0x1018a3f0',
0x100908b3:'test eax,eax',
0x100908b5:'je 0x100908e0',
0x100908b7:'push 0x1',
0x100908b9:'push eax',
0x100908ba:'call DWORD PTR ds:0x105457bc',
0x100908c0:'push eax',
0x100908c1:'call DWORD PTR ds:0x105457c0',
0x100908c7:'mov ecx,DWORD PTR ds:0x1018a3f4',
0x100908d0:'mov DWORD PTR ds:0x1055065c,ecx',
0x100908d6:'mov edi,eax',
0x100908d8:'mov ecx,DWORD PTR ds:0x105458b0',
0x100908de:'jmp 0x100908e3',
0x100908e0:'mov edi,DWORD PTR [ebp-0x4]',
0x100908e3:'sub esi,0x0',
0x100908e6:'je 0x10090ac1',
0x100908ec:'sub esi,0x1',
0x100908ef:'je 0x10090945',
0x100908f1:'sub esi,0x1',
0x100908f4:'jne 0x10090c0b',
0x100908fa:'mov DWORD PTR ds:0x1054586c,esi',
0x10090900:'cmp ecx,0x2',
0x10090903:'jne 0x10090924',
0x10090905:'call DWORD PTR ds:0x101b26e0',
0x1009090c:'lea eax,[esi+0x1]',
0x1009090f:'mov DWORD PTR ds:0x10550624,0x2',
0x10090919:'fstp DWORD PTR ds:0x10550654',
0x10090923:'ret',
0x10090924:'call DWORD PTR ds:0x101b26e0',
0x1009092b:'fstp DWORD PTR ds:0x10550654',
0x10090931:'mov DWORD PTR ds:0x10550624,0x0',
0x1009093b:'mov eax,0x1',
0x10090944:'ret',
0x10090945:'mov DWORD PTR ds:0x1054586c,0x2',
0x1009094f:'cmp ecx,0x7',
0x10090952:'jne 0x10090966',
0x10090954:'call DWORD PTR ds:0x101b26e0',
0x1009095a:'mov DWORD PTR ds:0x10550624,0x0',
0x10090964:'jmp 0x10090976',
0x10090966:'call DWORD PTR ds:0x101b26e0',
0x1009096c:'mov DWORD PTR ds:0x10550624,0x1',
0x10090976:'cmp DWORD PTR ds:0x105458b0,0x0',
0x1009097d:'fstp DWORD PTR ds:0x10550654',
0x10090983:'jne 0x1009099e',
0x10090985:'push 0x1',
0x10090987:'push 0x1014d3f4',
0x1009098c:'call DWORD PTR ds:0x105457bc',
0x10090992:'push eax',
0x10090993:'call DWORD PTR ds:0x105457c0',
0x1009099c:'mov edi,eax',
0x1009099e:'cmp DWORD PTR ds:0x105458b0,0x1',
0x100909a5:'jne 0x100909c0',
0x100909a7:'push 0x1',
0x100909a9:'push 0x1014d450',
0x100909ae:'call DWORD PTR ds:0x105457bc',
0x100909b4:'push eax',
0x100909b5:'call DWORD PTR ds:0x105457c0',
0x100909be:'mov edi,eax',
0x100909c0:'cmp DWORD PTR ds:0x105458b0,0x7',
0x100909c7:'jne 0x100909e2',
0x100909c9:'push 0x1',
0x100909cb:'push 0x1014d500',
0x100909d0:'call DWORD PTR ds:0x105457bc',
0x100909d6:'push eax',
0x100909d7:'call DWORD PTR ds:0x105457c0',
0x100909e0:'mov edi,eax',
0x100909e2:'cmp DWORD PTR ds:0x105458b0,0xa',
0x100909e9:'jne 0x10090a14',
0x100909eb:'cmp DWORD PTR ds:0x105457ac,0x0',
0x100909f2:'push 0x1',
0x100909f4:'je 0x100909fd',
0x100909f6:'push 0x1014d42c',
0x100909fb:'jmp 0x10090a02',
0x100909fd:'push 0x1014d40c',
0x10090a02:'call DWORD PTR ds:0x105457bc',
0x10090a08:'push eax',
0x10090a09:'call DWORD PTR ds:0x105457c0',
0x10090a0f:'mov edi,eax',
0x10090a14:'cmp DWORD PTR ds:0x105458b0,0x2',
0x10090a1b:'jne 0x10090a65',
0x10090a1d:'call 0x1007d310',
0x10090a22:'test eax,eax',
0x10090a24:'jne 0x10090a3c',
0x10090a26:'push ecx',
0x10090a27:'mov DWORD PTR [esp],0x3f800000',
0x10090a2e:'push 0x10151744',
0x10090a33:'call DWORD PTR ds:0x101b2660',
0x10090a3c:'cmp DWORD PTR ds:0x105431dc,0x0',
0x10090a43:'push 0x1',
0x10090a45:'je 0x10090a4e',
0x10090a47:'push 0x1014d46c',
0x10090a4c:'jmp 0x10090a53',
0x10090a4e:'push 0x1014d490',
0x10090a53:'call DWORD PTR ds:0x105457bc',
0x10090a59:'push eax',
0x10090a5a:'call DWORD PTR ds:0x105457c0',
0x10090a60:'mov edi,eax',
0x10090a65:'cmp DWORD PTR ds:0x105458b0,0x5',
0x10090a6c:'jne 0x10090a87',
0x10090a6e:'push 0x1',
0x10090a70:'push 0x1014d4ac',
0x10090a75:'call DWORD PTR ds:0x105457bc',
0x10090a7b:'push eax',
0x10090a7c:'call DWORD PTR ds:0x105457c0',
0x10090a85:'mov edi,eax',
0x10090a87:'mov esi,DWORD PTR [edi+0xa8]',
0x10090a8d:'call DWORD PTR ds:0x101b26e0',
0x10090a93:'movd xmm0,DWORD PTR [esi+edi*1+0xe8]',
0x10090a9c:'mov eax,0x1',
0x10090aa1:'cvtdq2ps xmm0,xmm0',
0x10090aa4:'divss xmm0,DWORD PTR [esi+edi*1+0xd0]',
0x10090aaf:'movss DWORD PTR [ebp-0x4],xmm0',
0x10090ab4:'fadd DWORD PTR [ebp-0x4]',
0x10090ab7:'fstp DWORD PTR ds:0x105458b8',
0x10090ac0:'ret',
0x10090ac1:'cmp ecx,0x7',
0x10090ac4:'je 0x10090aec',
0x10090ac6:'mov DWORD PTR ds:0x1054586c,0x3',
0x10090ad0:'call DWORD PTR ds:0x101b26e0',
0x10090ad6:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090adc:'fstp DWORD PTR ds:0x10550654',
0x10090ae2:'mov DWORD PTR ds:0x10550624,0x2',
0x10090aec:'test ecx,ecx',
0x10090aee:'jne 0x10090b0f',
0x10090af0:'push 0x1',
0x10090af2:'push 0x1014d3f4',
0x10090af7:'call DWORD PTR ds:0x105457bc',
0x10090afd:'push eax',
0x10090afe:'call DWORD PTR ds:0x105457c0',
0x10090b04:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090b0d:'mov edi,eax',
0x10090b0f:'cmp ecx,0x1',
0x10090b12:'jne 0x10090b32',
0x10090b14:'push ecx',
0x10090b15:'push 0x1014d450',
0x10090b1a:'call DWORD PTR ds:0x105457bc',
0x10090b20:'push eax',
0x10090b21:'call DWORD PTR ds:0x105457c0',
0x10090b27:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090b30:'mov edi,eax',
0x10090b32:'cmp ecx,0x2',
0x10090b35:'jne 0x10090b66',
0x10090b37:'cmp DWORD PTR ds:0x105431dc,0x0',
0x10090b3e:'push 0x1',
0x10090b40:'je 0x10090b49',
0x10090b42:'push 0x1014d46c',
0x10090b47:'jmp 0x10090b4e',
0x10090b49:'push 0x1014d490',
0x10090b4e:'call DWORD PTR ds:0x105457bc',
0x10090b54:'push eax',
0x10090b55:'call DWORD PTR ds:0x105457c0',
0x10090b5b:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090b61:'mov edi,eax',
0x10090b66:'cmp ecx,0x5',
0x10090b69:'jne 0x10090b8a',
0x10090b6b:'push 0x1',
0x10090b6d:'push 0x1014d4ac',
0x10090b72:'call DWORD PTR ds:0x105457bc',
0x10090b78:'push eax',
0x10090b79:'call DWORD PTR ds:0x105457c0',
0x10090b7f:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090b88:'mov edi,eax',
0x10090b8a:'cmp ecx,0x7',
0x10090b8d:'jne 0x10090bae',
0x10090b8f:'push 0x1',
0x10090b91:'push 0x1014d500',
0x10090b96:'call DWORD PTR ds:0x105457bc',
0x10090b9c:'push eax',
0x10090b9d:'call DWORD PTR ds:0x105457c0',
0x10090ba3:'mov ecx,DWORD PTR ds:0x105458b0',
0x10090bac:'mov edi,eax',
0x10090bae:'cmp ecx,0xa',
0x10090bb1:'jne 0x10090bdc',
0x10090bb3:'cmp DWORD PTR ds:0x105457ac,0x0',
0x10090bba:'push 0x1',
0x10090bbc:'je 0x10090bc5',
0x10090bbe:'push 0x1014d42c',
0x10090bc3:'jmp 0x10090bca',
0x10090bc5:'push 0x1014d40c',
0x10090bca:'call DWORD PTR ds:0x105457bc',
0x10090bd0:'push eax',
0x10090bd1:'call DWORD PTR ds:0x105457c0',
0x10090bd7:'mov edi,eax',
0x10090bdc:'mov esi,DWORD PTR [edi+0xa8]',
0x10090be2:'call DWORD PTR ds:0x101b26e0',
0x10090be8:'movd xmm0,DWORD PTR [esi+edi*1+0x198]',
0x10090bf1:'cvtdq2ps xmm0,xmm0',
0x10090bf4:'divss xmm0,DWORD PTR [esi+edi*1+0x180]',
0x10090bfd:'movss DWORD PTR [ebp-0x4],xmm0',
0x10090c02:'fadd DWORD PTR [ebp-0x4]',
0x10090c05:'fstp DWORD PTR ds:0x105458b8',
0x10090c0c:'mov eax,0x1',
0x10090c15:'ret',
0x100b0dad:'cmp DWORD PTR ds:0x101905e0,0xffffffff',
0x100b0db4:'je 0x100b0de7',
0x100b0db6:'cmp DWORD PTR ds:0x101905e4,0xffffffff',
0x100b0dbd:'je 0x100b0de7',
0x100b0dbf:'movss xmm0,DWORD PTR ds:0x10550f00',
0x100b0dc7:'movss DWORD PTR [esi],xmm0',
0x100b0dcb:'movss xmm0,DWORD PTR ds:0x10550f04',
0x100b0dd3:'movss DWORD PTR [esi+0x4],xmm0',
0x100b0dd8:'movss xmm0,DWORD PTR ds:0x10550f08',
0x100b0de0:'movss DWORD PTR [esi+0x8],xmm0',
0x100b0de5:'jmp 0x100b0e40',
0x100b3033:'push 0x100b32a0',
0x100b3038:'push 0x1015a5d8',
0x100b303d:'call DWORD PTR ds:0x101b2650',
0x100b32a3:'push DWORD PTR [ebp+0xc]',
0x100b32a6:'push DWORD PTR [ebp+0x10]',
0x100b32a9:'call 0x10080850',
0x100b32b1:'call 0x100809b0',
0x100b32b6:'mov ds:0x101905e0,eax',
0x100b32bb:'call 0x100808b0',
0x100b32c0:'mov ds:0x101905e4,eax',
0x100b32c5:'mov eax,0x1',
0x100b32cb:'ret',
}
for a,t in points.items():at(a,t)

# Decode relative flow from bytes independently of objdump's destination text.
branches=0;calls=0
bounds=[(0x10090860,0x10090c16),(0x100b32a0,0x100b32cc),(0x1008bc10,0x1008bc54)]
for lo,hi in bounds:
 assert raw(hi-1,1)==b'\xc3'
 for a,t in ins.items():
  if not lo<=a<hi:continue
  op=raw(a,1)[0];dst=None
  if op in (0xe8,0xe9):dst=a+5+struct.unpack('<i',raw(a+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dst=a+2+struct.unpack('<b',raw(a+1,1))[0]
  elif op==0x0f and 0x80<=raw(a+1,1)[0]<=0x8f:dst=a+6+struct.unpack('<i',raw(a+2,4))[0]
  if dst is not None:
   assert t.endswith(' '+hex(dst)),(hex(a),t,dst)
   if op==0xe8:
    assert dst in [0x10080850,0x100808b0,0x10080a60,0x100809b0,0x1007d310];calls+=1
   else:assert lo<=dst<hi and dst in ins;branches+=1
assert struct.unpack('<ii',raw(0x101905e0,8))==(-1,-1)
assert e['attachment_initial_values']==dict(address='0x101905e0',values=[-1,-1])
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode('cp1251')+b'\0'
assert len(e['literals'])==14

def api_names(path,start,end):
 h=(R/path).read_text();h=h[h.index(start):h.index(end)]
 return [m[1] for l in h.splitlines() if (m:=re.search(r'\(\s*\*\s*(\w+)\s*\)',l))]
n=api_names('external/hlsdk-portable/engine/cdll_int.h','typedef struct cl_enginefuncs_s','} cl_enginefunc_t')
for ix,name,address in [(18,'pfnHookUserMsg',0x101b2650),(22,'pfnPlaySoundByName',0x101b2660),(51,'GetLocalPlayer',0x101b26d4),(54,'GetClientTime',0x101b26e0)]:
 assert n[ix]==name and 0x101b2608+4*ix==address
n=api_names('external/hlsdk-portable/common/r_studioint.h','typedef struct engine_studio_api_s','} engine_studio_api_t')
assert n[3:5]==['Mod_ForName','Mod_Extradata'] and 0x105457b0+3*4==0x105457bc and 0x105457b0+4*4==0x105457c0
# Resolve CL_IsThirdPerson using the original PE export table, not a decompiler label.
b=Path(e['binary']).read_bytes();nt=struct.unpack_from('<I',b,60)[0];ib=struct.unpack_from('<I',b,nt+52)[0]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(ib+er,40));ob,nf,nn,funcs,names,ords=ex[5:]
def string(a):
 out=bytearray()
 while raw(a+len(out),1)!=b'\0':out+=raw(a+len(out),1);assert len(out)<2048
 return out.decode('ascii')
exports={}
for i in range(nn):
 name=string(ib+struct.unpack('<I',raw(ib+names+4*i,4))[0]);oi=struct.unpack('<H',raw(ib+ords+2*i,2))[0]
 exports[name]=ib+struct.unpack('<I',raw(ib+funcs+4*oi,4))[0]
assert exports['CL_IsThirdPerson']==0x1007d310
assert exports['Initialize']==0x1001d5a0 and exports['HUD_GetStudioModelInterface']==0x10053820
# Separate file offsets for MDL data; never interpret them as DLL addresses.
assert len(e['models'])==8
wanted={'nv_goggles.mdl':[(20,40),(20,40)],'tv_frame.mdl':[(2,30),(2,30)],'bookmenu.mdl':[(31,30),(31,30)],'v_gasmask.mdl':[(25,30),(25,30)],'v_gasmask_simon.mdl':[(25,30),(25,30)],'v_death.mdl':[(70,30),(1,30)],'v_death_doctor.mdl':[(70,30),(1,30)]}
mdls=0
for m in e['models']:
 p=Path(m['path'])
 if 'status'in m:
  assert p.name=='v_telescope.mdl' and not p.is_file() and m['archive_resolution']=='not_assessed';continue
 data=p.read_bytes();assert sha(p)==m['sha256'] and data[:8]==b'IDST'+struct.pack('<i',10)
 count,ofs=struct.unpack_from('<ii',data,0xa4);assert (count,ofs)==(m['sequence_count'],m['sequence_offset'])
 assert [q['index']for q in m['sequences']]==[1,2]
 for q,expected in zip(m['sequences'],wanted[p.name]):
  pos=ofs+q['index']*176;desc=data[pos:pos+176];assert pos==q['file_offset'] and desc.hex()==q['descriptor_hex']
  assert desc[:32].split(b'\0')[0].decode('cp1251')==q['label']
  fps=struct.unpack_from('<f',desc,32)[0];frames=struct.unpack_from('<i',desc,56)[0]
  assert(frames,fps)==expected==(q['numframes'],q['fps'])
 mdls+=1
assert mdls==7
# Recheck previous server proof in a distinct address space.
se=json.loads((R/'analysis/server-trigger-camera/evidence.json').read_text(encoding='utf8'))
sr,si,srows=module(se,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
server_points={
0x101171bc:'push DWORD PTR ds:0x10226618',0x101171ca:'push 0xffffffff',0x101171cc:'call DWORD PTR ds:0x10223010',0x101171d2:'push 0xffffffff',0x101171d4:'call DWORD PTR ds:0x10223008',0x101171da:'call DWORD PTR ds:0x10223004',
0x10114482:'push DWORD PTR ds:0x10226618',0x1011449c:'call DWORD PTR ds:0x10223064',0x101144a2:'push eax',0x101144a3:'call DWORD PTR ds:0x10223014',0x101144a9:'push DWORD PTR [esi+0x150]',0x101144af:'call DWORD PTR ds:0x10223008',0x101144b8:'call DWORD PTR ds:0x10223004',
0x10113cbb:'push DWORD PTR ds:0x102265f4',0x10113cc9:'push 0x0',0x10113ccb:'call DWORD PTR ds:0x10223008',0x10113cd1:'push 0x0',0x10113cd3:'call DWORD PTR ds:0x10223008',0x10113cd9:'push 0x101a2496',0x10113cde:'call DWORD PTR ds:0x10223020',0x10113ce4:'push 0x0',0x10113ce6:'call DWORD PTR ds:0x10223008',
0x1011418a:'push DWORD PTR ds:0x102265f4',0x10114198:'push 0x1',0x1011419a:'call DWORD PTR ds:0x10223008',0x101141a0:'push 0x1',0x101141a2:'call DWORD PTR ds:0x10223008',0x101141a8:'push 0x101a2496',0x101141ad:'call DWORD PTR ds:0x10223020',0x101141b3:'push 0x0',0x101141b5:'call DWORD PTR ds:0x10223008'}
for a,t in server_points.items():assert si[a]==t
assert sr(0x101a2496,1)==b'\0'
import subprocess,sys
q=subprocess.run([sys.executable,'-X','utf8',str(R/'analysis/server-trigger-camera/verify.py')],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(q.stdout,q.stderr)
# Consequence of the native cursor/bad branches; not a runtime test.
wire=b'\xff\xff\xff';cursor=0;bad=0
if cursor+4>len(wire):entity=-1;bad=1
else:entity=struct.unpack_from('<i',wire,cursor)[0];cursor+=4
if cursor+1>len(wire):attachment=-1;bad=1
else:attachment=wire[cursor];cursor+=1
assert(entity,attachment,cursor,bad)==(-1,255,1,1)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==3 and {n['address'][2:]for n in notes}==set(e['primary'])
assert all(n['module']=='client' and n['confidence']=='high' and all((R/f).is_file()for f in n['evidence_paths'])for n in notes)
print(f'PASS scene messages:3 new captured C,11 C/15 ASM/{rows} byte rows,{len(points)} client+{len(server_points)} server checkpoints,{branches} primary branches,{calls} direct calls,6 API slots,3 exports,14 literals,7 MDL sequence pairs; REA provenance and server sender replay; static only')
