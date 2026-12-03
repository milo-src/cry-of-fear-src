"""Independent, read-only integrity/native checkpoints for PASS261.

This never loads hl.dll. The full primary native text has been inspected by the
analysts; the checks below pin evidence and selected semantic/ABI observations.
They are not a proof of runtime equivalence or restored compilable source.
"""
from pathlib import Path
import hashlib
import json
import re
import struct
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
DIGEST = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
PRIMARY = ['1002a880', '1002a940', '1002a9a0', '1002aa00', '1002aa10', '1002aa20', '1002aa40', '1002ace0', '1002ad50', '1002ad60', '1002aed0', '1002af10', '1002af30', '1002afa0', '1002b0a0', '1002b0e0', '1002b4c0', '1002b6b0', '1002b720']
ENDS = [268609756, 268609946, 268610043, 268610053, 268610069, 268610097, 268610773, 268610882, 268610899, 268611266, 268611336, 268611362, 268611483, 268611743, 268611796, 268612139, 268613291, 268613396, 268613413]

def sha(b):
    return hashlib.sha256(b).hexdigest()

def read_json(p):
    return json.loads(p.read_text(encoding='utf8'))

def verify():
    e = read_json(P / 'evidence.json')
    assert e['module'] == 'server' and e['primary'] == PRIMARY
    assert e['target_executed'] is False
    b = Path(e['binary']).read_bytes()
    assert sha(b) == e['sha256'] == DIGEST
    # Own PE parser: no capture.py, fixture VM or platform image loader used.
    assert b[:2] == b'MZ'
    nt = struct.unpack_from('<I', b, 0x3c)[0]
    assert b[nt:nt+4] == b'PE\0\0'
    machine, count = struct.unpack_from('<HH', b, nt+4)
    assert machine == 0x14c
    opt = nt+24
    assert struct.unpack_from('<H', b, opt)[0] == 0x10b
    base = struct.unpack_from('<I', b, opt+28)[0]
    sh = opt + struct.unpack_from('<H', b, nt+20)[0]
    sections = [struct.unpack_from('<8sIIIIIIHHI', b, sh+40*i) for i in range(count)]
    def raw(a, n):
        assert n >= 0
        for s in sections:
            delta = a-base-s[2]
            if 0 <= delta and delta+n <= s[3]:
                start = s[4]+delta
                assert start+n <= len(b)
                return b[start:start+n]
        raise AssertionError(('unmapped file-backed VA', hex(a), n))
    def u32(a):
        return struct.unpack('<I', raw(a, 4))[0]
    refs = e['source_c'] + e.get('sources', []) + e['support_documents']
    for q in refs:
        assert sha((R/q['path']).read_bytes()) == q['sha256'], q['path']
    assert len(e['source_c']) == len(e['ranges']) == len(PRIMARY)
    ins = {}
    rows = 0
    for a, end, q in zip(PRIMARY, ENDS, e['ranges']):
        start = int(a, 16)
        assert (q['entry'], q['start'], q['end_exclusive']) == ('0x'+a, '0x'+a, hex(end))
        p = R/q['path']
        assert p.resolve() == (P/(a+'.asm')).resolve()
        assert sha(p.read_bytes()) == q['sha256']
        assert sha(raw(start, end-start)) == q['binary_range_sha256']
        pos = start
        for line in p.read_text().splitlines():
            m = re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)', line)
            if m:
                addr = int(m[1], 16)
                code = bytes.fromhex(m[2])
                assert addr == pos and raw(addr, len(code)) == code
                pos += len(code)
                rows += 1
            fields = line.split('\t')
            if len(fields) >= 3 and re.fullmatch('[0-9a-f]{8}:', fields[0]):
                addr = int(fields[0][:-1], 16)
                assert addr not in ins
                ins[addr] = ' '.join(fields[2].split())
        assert pos == end and start in ins
    assert e['raw'], 'raw evidence missing'
    for q in e['raw']:
        code = bytes.fromhex(q['bytes_hex'])
        assert raw(int(q['address'], 16), len(code)) == code, q['label']

    index = read_json(R/'decompiled/server/partial-pass/index.json')
    assert index['target_sha256'] == DIGEST
    batches = [('rea-main',[a for a in PRIMARY if a not in ('1002b6b0','1002b720')]),
               ('rea-extra',['1002b6b0','1002b720'])]
    seen = []
    for directory, addresses in batches:
        d = P/directory
        verification = read_json(d/'verification.json')
        assert verification == dict(input_unchanged=True, queries_succeeded=True, target_executed=False, rea_exit_code=0)
        request = read_json(d/'request.json')
        assert request['sha256'] == DIGEST
        assert request['queries'] == [dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a)) for a in addresses]
        records = read_json(d/'evidence.json')['records']
        assert len(records) == len(addresses)
        for i,a in enumerate(addresses):
            end = ENDS[PRIMARY.index(a)]
            source = e['source_c'][PRIMARY.index(a)]
            q = read_json(d/f'{i:03d}-procedure_info.json')['structuredContent']
            assert q in records and q['operation'] == 'procedure_info'
            assert q['parameters']['procedure'] == 'ram:0x'+a
            assert q['subject']['digest']['sha256'] == DIGEST
            assert q['provider']['id'] == 'ghidra' and q['provider']['version'] == '12.1.4'
            info = q['normalized_result']
            body = info['body']
            assert info['entrypoint'] == '0x'+a
            assert body['ranges'] == [dict(start='0x'+a, end=hex(end-1))]
            assert body['available'] and body['contains_entry'] and not body['non_contiguous']
            assert body['total_bytes'] == body['span_bytes'] == end-int(a, 16)
            if a == '1002b720':
                assert info['classification']['thunk'] and info['classification']['thunk_target'] == '0x1002a880'
            old = next(x for x in index['functions'] if x['address'] == '0x'+a)
            assert source['entry'] == '0x'+a and source['primary'] is True
            assert source['path'] == f'decompiled/server/partial-pass/functions/0x{a}.c'
            assert old['sha256'] == source['sha256'] and old['body']['ranges'] == body['ranges']
            c = (R/source['path']).read_text(encoding='utf8')
            assert '// body: available' in c and '// non_contiguous: false' in c
            assert f'// range: 0x{a}-{hex(end-1)} inclusive' in c

            seen.append(a)
    assert set(seen) == set(PRIMARY) and len(seen) == 19

    # Decode displacement bytes independently of objdump's printed target.
    branches = []
    calls = []
    for start, end in zip(map(lambda x: int(x, 16), PRIMARY), ENDS):
        for a, t in ins.items():
            if not start <= a < end:
                continue
            op = raw(a, 1)[0]
            dst = None
            if op in (0xe8, 0xe9):
                dst = a+5+struct.unpack('<i', raw(a+1, 4))[0]
            elif op == 0xeb or 0x70 <= op <= 0x7f:
                dst = a+2+struct.unpack('<b', raw(a+1, 1))[0]
            elif op == 0x0f and 0x80 <= raw(a+1, 1)[0] <= 0x8f:
                dst = a+6+struct.unpack('<i', raw(a+2, 4))[0]
            if dst is not None:
                assert t.endswith(' '+hex(dst)), (hex(a), t, hex(dst))
                if op == 0xe8:
                    calls.append((a, dst))
                else:
                    if a == 0x1002af03:
                        assert dst == 0x100c0430  # exact known inherited MonsterThink tail transfer
                    else:
                        assert (start <= dst < end or (a == 0x1002b720 and dst == 0x1002a880)) and dst in ins
                    branches.append((a, dst))

    # Independently locate the named export, then inspect concrete RTTI/vtable.
    export_rva = struct.unpack_from('<I', b, opt+96)[0]
    ed = struct.unpack('<IIHHIIIIIII', raw(base+export_rva,40))
    found = []
    for i in range(ed[7]):
        nameva = base+u32(base+ed[9]+4*i)
        name = bytearray()
        for j in range(256):
            ch = raw(nameva+j,1)
            if ch == b'\0':
                break
            name.extend(ch)
        else:
            raise AssertionError('export name too long')
        if name == b'monster_crab':
            ordinal = struct.unpack('<H',raw(base+ed[10]+2*i,2))[0]
            target = base+u32(base+ed[8]+4*ordinal)
            found.append(dict(name=name.decode(),target=hex(target),directory=hex(base+export_rva),ordinal_index=ordinal,name_index=i))
    assert len(found) == 1 and found[0]['target'] == '0x1002b720'
    assert found == [e['export']]

    identities = [(0x101ac5a0,0x101f982c,0x1021ccac,0x101f9840,b'.?AVCCrab@@'),
                  (0x101ac480,0x101f97e0,0x1021cc98,0x101f97f4,b'.?AVCGib@@')]
    for vt,col,td,chd,name in identities:
        assert u32(vt-4) == col
        assert struct.unpack('<5I',raw(col,20)) == (0,0,0,td,chd)
        assert raw(td+8,len(name)+1) == name+b'\0'
    crab_slots = {0x2c:0x1002b0e0,0x30:0x1002afa0,0x34:0x100bf970,0x38:0x100c1ec0,
        0x3c:0x100c19a0,0x40:0x1000df20,0x50:0x1002aa20,0x60:0x1002b6b0,
        0x64:0x1002b4c0,0x6c:0x1002ad60,0xbc:0x10013550,0x11c:0x1002aa40,
        0x134:0x1002aed0,0x13c:0x100c0200,0x144:0x100876d0,0x170:0x1002aa00,
        0x174:0x1002aa10,0x1c0:0x1002b0a0,0x1dc:0x1002ace0,0x230:0x1002a940,0x238:0x1002af30}
    assert len(e['vtables']) == 2
    for table,vt,name,slots in zip(e['vtables'],[0x101ac5a0,0x101ac480],['CCrab','CGib'],[crab_slots,{0x40:0x1002af10}]):
        assert int(table['address'],16) == vt and table['class_name'] == name
        assert {int(x['offset'],16):int(x['target'],16) for x in table['slots']} == slots
        for off,target in slots.items():
            assert u32(vt+off) == target
    assert raw(0x1002a928,6) == bytes.fromhex('c70080c41a10')
    tables = [(0x102120b8,'body_hit',[0x101ac2dc,0x101ac2f8,0x101ac314]),
              (0x102120c4,'wall_hit',[0x101ac330,0x101ac350,0x101ac370]),
              (0x102120d0,'miss',[0x101ac390,0x101ac3a8])]
    for addr,kind,ptrs in tables:
        q = next(q for q in e['sound_tables'] if q['kind'] == kind)
        assert q == dict(address=hex(addr),kind=kind,pointers=[hex(a) for a in ptrs])
    assert [(int(q['address'],16),q['kind'],len(q['pointers'])) for q in e['sound_tables']] == [
        (0x102120b8,'body_hit',3),(0x102120c4,'wall_hit',3),(0x102120d0,'miss',2),
        (0x1021209c,'attack_voice',2),(0x102120a4,'alert_voice',3),(0x102120b0,'pain_voice',2)]
    for q in e['sound_tables']:
        ptrs = [int(a,16) for a in q['pointers']]
        assert list(struct.unpack('<'+'I'*len(ptrs),raw(int(q['address'],16),4*len(ptrs)))) == ptrs
        assert all(hex(a) in e['literals'] for a in ptrs)
    for a,value in e['literals'].items():
        assert raw(int(a,16),len(value.encode('cp1251'))+1) == value.encode('cp1251')+b'\0'
    assert e['literals']['0x101ac7e4'] == 'models/slower2.mdl'
    assert e['literals']['0x101aaf1c'] == 'cof_monsterhumanyawspeed'
    assert e['literals']['0x101aaf80'] == 'cof_monsterhumanscale'
    assert e['literals']['0x101a4068'] == 'common/null.wav'
    for a,fmt,value in [(0x101a1370,'f',0.),(0x101a1378,'d',.3),(0x101a1380,'f',2.),
                        (0x101a1390,'f',1.),(0x101a1dd8,'f',.5),(0x101a1f1c,'f',100.),(0x101ab020,'f',-99.)]:
        assert raw(a,struct.calcsize(fmt)) == struct.pack('<'+fmt,value)
    # Skill slots are runtime-produced values, not assumed numeric defaults.
    expected_skills = [('0x10226818','sk_krypande_health'),('0x1022681c','sk_krypande_dmg_one_slash'),
                       ('0x10226820','sk_krypande_dmg_both_slash')]
    assert e['skill_slots'] == [dict(address=a,name=n) for a,n in expected_skills]
    lines = (R/'analysis/server-skill-refresh/skill-writes.tsv').read_text().splitlines()
    for a,n in expected_skills:
        assert sum('\t'+n+'\t'+a+'\t' in row for row in lines) == 1
    h = (R/'external/hlsdk-portable/engine/eiface.h').read_text()
    h = h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
    api = re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
    for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',
                   0x10222f50:'pfnSetModel',0x102230b0:'pfnRandomLong',
                   0x1022302c:'pfnCVarGetFloat',0x1022305c:'pfnPEntityOfEntOffset'}.items():
        assert api[(a-0x10222f48)//4] == name
    # Manually selected, inspected instruction checkpoints below are independent
    # fixed expectations, not generated from the packet under verification.
    points = '''
1002a884 mov esi,DWORD PTR [ebp+0x8]
1002a88e call DWORD PTR ds:0x10222f9c
1002a898 lea esi,[eax+0x80]
1002a8a1 mov ecx,DWORD PTR [esi+0x20c]
1002a8ab mov eax,DWORD PTR [ecx+0x7c]
1002a8b0 jne 0x1002a8d9
1002a8b2 push 0x36c
1002a8b8 call DWORD PTR ds:0x10223044
1002a8c1 mov DWORD PTR [ebp+0x8],eax
1002a8c8 mov DWORD PTR [eax],0x101ac5a0
1002a8ce mov DWORD PTR [eax+0x4],esi
1002a8d4 xor eax,eax
1002a8d6 mov DWORD PTR [eax+0x4],esi
1002a943 call 0x1002ad50
1002a94a jne 0x1002a998
1002a94c push 0x9
1002a94e push eax
1002a94f call DWORD PTR ds:0x102230b0
1002a958 add eax,0x5f
1002a961 mov DWORD PTR [esp+0x4],0x3f4ccccd
1002a969 mov DWORD PTR [esp],0x3f800000
1002a970 push 0x2
1002a974 call DWORD PTR ds:0x102230b0
1002a97d mov eax,DWORD PTR [eax*4+0x102120a4]
1002a985 mov eax,DWORD PTR [esi+0x4]
1002a988 push 0x2
1002a990 call 0x100fc9f0
1002a9a3 call 0x1002ad50
1002a9aa jne 0x1002a9f9
1002a9ac push 0x5
1002a9ae push 0xfffffffb
1002a9b0 call DWORD PTR ds:0x102230b0
1002a9b9 add eax,0x64
1002a9c2 mov DWORD PTR [esp+0x4],0x3f4ccccd
1002a9ca mov DWORD PTR [esp],0x3f800000
1002a9d1 push 0x1
1002a9d5 call DWORD PTR ds:0x102230b0
1002a9de mov eax,DWORD PTR [eax*4+0x1021209c]
1002a9e6 mov eax,DWORD PTR [esi+0x4]
1002a9e9 push 0x2
1002a9f1 call 0x100fc9f0
1002aa00 xor eax,eax
1002aa02 ret 0x8
1002aa10 xor eax,eax
1002aa12 ret 0x8
1002aa20 mov ecx,DWORD PTR [ecx+0x350]
1002aa26 mov eax,0x7
1002aa2d cmovne eax,ecx
1002aa49 mov ecx,DWORD PTR [ebp+0x8]
1002aa52 je 0x1002abf7
1002aa5b je 0x1002ab67
1002aa64 je 0x1002aa76
1002aa69 call 0x100bf310
1002aa76 cvttss2si eax,DWORD PTR ds:0x10226820
1002aa8f call 0x10087950
1002aaa1 test BYTE PTR [eax+0x1a8],0x28
1002aab2 mov DWORD PTR [eax+0x68],0x40a00000
1002ab0e call DWORD PTR [eax+0x50]
1002ab13 je 0x1002ab44
1002ab19 call DWORD PTR [eax+0x50]
1002ab1f je 0x1002ab44
1002ab38 mov ecx,DWORD PTR [eax*4+0x102120b8]
1002ab5b mov ecx,DWORD PTR [eax*4+0x102120c4]
1002ab67 cvttss2si eax,DWORD PTR ds:0x1022681c
1002ab80 call 0x10087950
1002ab92 test BYTE PTR [eax+0x1a8],0x28
1002aba7 mov DWORD PTR [eax+0x70],0x41900000
1002abf7 cvttss2si eax,DWORD PTR ds:0x1022681c
1002ac10 call 0x10087950
1002ac1e test BYTE PTR [eax+0x1a8],0x28
1002ac33 mov DWORD PTR [eax+0x70],0xc1900000
1002ac84 mov ecx,DWORD PTR [eax*4+0x102120d0]
1002acb0 call 0x100fc9f0
1002acb9 call DWORD PTR ds:0x102230b0
1002acc8 call 0x1002a9a0
1002acd2 ret 0x4
1002ace3 call 0x100bf880
1002ad03 comiss xmm0,DWORD PTR [ecx]
1002ad06 jb 0x1002ad3e
1002ad08 or edx,0x300
1002ad12 cmp eax,0x1a
1002ad17 cmp eax,0x1b
1002ad25 comiss xmm0,DWORD PTR [esi+0x368]
1002ad2c jbe 0x1002ad3e
1002ad2e addss xmm0,DWORD PTR ds:0x101a1380
1002ad36 movss DWORD PTR [esi+0x368],xmm0
1002ad50 xor eax,eax
1002ad52 ret
1002ad66 test BYTE PTR [esi+0x2ec],0x80
1002ad72 call 0x1008ac70
1002ad79 je 0x1002aebd
1002ad81 call 0x10087940
1002ad88 ret 0x8
1002ad8b mov eax,DWORD PTR [ebp+0x8]
1002ad8e mov eax,DWORD PTR [eax+0x20c]
1002ad99 call DWORD PTR ds:0x1022305c
1002ada7 mov edi,DWORD PTR [eax+0x7c]
1002adb2 call DWORD PTR [eax+0xd0]
1002adbc test DWORD PTR [esi+0x200],0x4000000
1002adc8 inc DWORD PTR [edi+0x670]
1002add0 inc DWORD PTR [edi+0x674]
1002add6 mov eax,DWORD PTR [esi+0x4]
1002adea call 0x100befc0
1002adf3 or DWORD PTR [esi+0x2ec],0x80
1002ae13 push 0x101a4068
1002ae18 push 0x1
1002ae20 call 0x100fc9f0
1002ae25 mov eax,DWORD PTR [esi+0x4]
1002ae2b or DWORD PTR [esi+0x180],0x100
1002ae35 mov DWORD PTR [esi+0x228],0x8
1002ae3f mov eax,DWORD PTR [eax+0x19c]
1002ae4a call DWORD PTR ds:0x1022305c
1002ae5e mov eax,DWORD PTR [ecx]
1002ae60 push DWORD PTR [esi+0x4]
1002ae63 call DWORD PTR [eax+0x54]
1002ae6b call 0x1008ac70
1002ae72 jne 0x1002ad7f
1002ae7b test BYTE PTR [eax+0x1a8],0x20
1002ae88 mov DWORD PTR [esi+0x7c],0x0
1002ae8f call DWORD PTR [eax+0x144]
1002ae95 mov eax,DWORD PTR [esi+0x4]
1002aea0 comiss xmm0,DWORD PTR [eax+0x164]
1002aea7 jbe 0x1002aeb3
1002aea9 mov DWORD PTR [eax+0x164],0x0
1002aeb3 mov DWORD PTR [esi+0x228],0x8
1002aebf ret 0x8
1002aed6 push 0xa
1002aed8 push 0xfffffff6
1002aeda call DWORD PTR ds:0x102230b0
1002aee0 add esp,0x4
1002aee9 cvtdq2ps xmm0,xmm0
1002aeec movss DWORD PTR [esp],xmm0
1002aef1 push esi
1002aef2 call 0x1000eb70
1002aef8 fstp st(0)
1002aefa cmp esi,0x3
1002aefd jl 0x1002aed6
1002af03 jmp 0x100c0430
1002af10 mov ecx,DWORD PTR [ecx+0x14]
1002af15 je 0x1002af1c
1002af19 call DWORD PTR [eax+0x40]
1002af1c mov eax,0x80000000
1002af33 call 0x1002ad50
1002af3a jne 0x1002af99
1002af3d push 0x9
1002af3f push eax
1002af40 call DWORD PTR ds:0x102230b0
1002af46 push 0x5
1002af4a lea esi,[eax+0x5f]
1002af4d call DWORD PTR ds:0x102230b0
1002af56 cmp eax,0x2
1002af59 jge 0x1002af98
1002af70 push 0x1
1002af74 call DWORD PTR ds:0x102230b0
1002af7d mov eax,DWORD PTR [eax*4+0x102120b0]
1002af85 mov eax,DWORD PTR [edi+0x4]
1002af88 push 0x2
1002af90 call 0x100fc9f0
1002afa3 mov ecx,DWORD PTR [eax+0xb8]
1002afab je 0x1002afbc
1002afb2 mov eax,DWORD PTR [eax+0x98]
1002afbc mov eax,0x101ac7e4
1002afc3 call 0x10116990
1002afd0 push DWORD PTR [esi+0x102120b8]
1002afd6 call 0x10116a30
1002afe1 cmp esi,0xc
1002afe4 jb 0x1002afd0
1002aff0 push DWORD PTR [esi+0x102120c4]
1002aff6 call 0x10116a30
1002b001 cmp esi,0xc
1002b004 jb 0x1002aff0
1002b010 push DWORD PTR [esi+0x102120d0]
1002b016 call 0x10116a30
1002b021 cmp esi,0x8
1002b024 jb 0x1002b010
1002b030 push DWORD PTR [esi+0x1021209c]
1002b036 call 0x10116a30
1002b041 cmp esi,0x8
1002b044 jb 0x1002b030
1002b050 push DWORD PTR [esi+0x102120a4]
1002b056 call 0x10116a30
1002b061 cmp esi,0xc
1002b064 jb 0x1002b050
1002b070 push DWORD PTR [esi+0x102120b0]
1002b076 call 0x10116a30
1002b081 cmp esi,0x8
1002b084 jb 0x1002b070
1002b086 push 0x101ac7f8
1002b08b call 0x10116990
1002b090 push 0x101ac814
1002b095 call 0x10116990
1002b0a5 push 0x101aaf1c
1002b0ac call DWORD PTR ds:0x1022302c
1002b0b2 fstp DWORD PTR [ebp-0x4]
1002b0b5 cvttss2si eax,DWORD PTR [ebp-0x4]
1002b0bd movd xmm0,eax
1002b0c1 mov eax,DWORD PTR [esi+0x4]
1002b0c4 cvtdq2ps xmm0,xmm0
1002b0c8 movss DWORD PTR [eax+0xb0],xmm0
1002b0fe call DWORD PTR [eax+0x30]
1002b101 mov ecx,DWORD PTR [esi+0x4]
1002b104 mov edx,DWORD PTR [ecx+0xb8]
1002b11e push 0x101ac7e4
1002b123 push DWORD PTR [ecx+0x20c]
1002b129 call DWORD PTR ds:0x10222f50
1002b132 push 0x101aaf80
1002b137 call DWORD PTR ds:0x1022302c
1002b13d fstp DWORD PTR [ebp-0x4]
1002b140 cvttss2si eax,DWORD PTR [ebp-0x4]
1002b145 mov DWORD PTR [ebp-0x8],0x42100000
1002b14c mov DWORD PTR [ebp-0x14],0x0
1002b157 neg eax
1002b159 cvtdq2ps xmm0,xmm0
1002b166 movd xmm0,eax
1002b16d cvtdq2ps xmm0,xmm0
1002b175 push DWORD PTR [esi+0x4]
1002b189 call 0x1011a030
1002b18e mov eax,DWORD PTR [esi+0x4]
1002b198 mov DWORD PTR [eax+0x10c],0x3
1002b1a2 mov eax,DWORD PTR [esi+0x4]
1002b1a5 mov DWORD PTR [eax+0x108],0x4
1002b1b2 mov DWORD PTR [esi+0x31c],0xf7
1002b1c4 ucomiss xmm0,xmm1
1002b1c8 test ah,0x44
1002b1cb jp 0x1002b1e0
1002b1cd movss xmm0,DWORD PTR ds:0x10226818
1002b1d5 movss DWORD PTR [ecx+0x164],xmm0
1002b1dd mov ecx,DWORD PTR [esi+0x4]
1002b1e3 movq QWORD PTR [ecx+0x178],xmm1
1002b1eb mov DWORD PTR [ebp-0x14],0x41e00000
1002b1f5 mov DWORD PTR [ecx+0x180],eax
1002b1ff mov DWORD PTR [esi+0x208],0x3f000000
1002b209 mov DWORD PTR [esi+0x224],0x0
1002b213 mov DWORD PTR [esi+0x304],0x340
1002b21d call DWORD PTR [eax+0x13c]
1002b4c9 cmp DWORD PTR [ebp+0x14],0x2
1002b4d0 jne 0x1002b65a
1002b570 ucomisd xmm1,xmm0
1002b574 ja 0x1002b57c
1002b576 sqrtsd xmm0,xmm0
1002b590 ucomiss xmm2,xmm1
1002b594 test ah,0x44
1002b597 jp 0x1002b5a9
1002b5b1 divss xmm0,xmm2
1002b5f1 call 0x10087da0
1002b607 mov ecx,DWORD PTR [esi+0x4]
1002b60a fstp DWORD PTR [esp+0xc]
1002b63a mulsd xmm0,QWORD PTR ds:0x101a1378
1002b64c movq QWORD PTR [ecx+0x20],xmm1
1002b651 mov DWORD PTR [ecx+0x28],eax
1002b654 cvtpd2ps xmm0,xmm0
1002b663 movss DWORD PTR [esp+0x8],xmm0
1002b66f call eax
1002b675 cmp BYTE PTR [esi+0x1fc],0x0
1002b682 call DWORD PTR [eax+0x238]
1002b69f call 0x1008bc50
1002b6a8 ret 0x10
1002b6b6 mov edx,DWORD PTR [ebp+0x1c]
1002b6b9 movss xmm0,DWORD PTR [eax+0x170]
1002b6c1 ucomiss xmm0,DWORD PTR ds:0x101a1370
1002b6cc jnp 0x1002b6d7
1002b6ce mov eax,DWORD PTR [edx+0x34]
1002b6d1 mov DWORD PTR [ecx+0x21c],eax
1002b6d7 push DWORD PTR [ebp+0x20]
1002b6df push edx
1002b6e0 sub esp,0xc
1002b6e5 push ecx
1002b703 movss DWORD PTR [esp],xmm0
1002b70b call 0x1008c4d0
1002b711 ret 0x1c
1002b720 jmp 0x1002a880
'''
    checkpoints = 0
    for line in points.strip().splitlines():
        a,expected = line.split(' ',1)
        assert ins.get(int(a,16)) == expected,(a,ins.get(int(a,16)),expected)
        checkpoints += 1
    assert raw(0x1002aa00,5) == raw(0x1002aa10,5) == bytes.fromhex('33c0c20800')
    fixtures = {}
    for name in ['fixtures_lifecycle','fixtures_behavior']:
        result = subprocess.run([sys.executable,str(P/(name+'.py'))],cwd=P,capture_output=True,text=True,timeout=60)
        assert result.returncode == 0,(name,result.stdout,result.stderr)
        fixtures[name] = json.loads(result.stdout)
        assert fixtures[name].get('result','PASS') == 'PASS' and fixtures[name]['cases'] > 0
        assert fixtures[name].get('target_executed',False) is False
    return dict(result='PASS',target_executed=False,primary_bodies=19,existing_source_c=19,new_c=0,
                primary_bytes=sum(hi-int(a,16) for a,hi in zip(PRIMARY,ENDS)),assembly_byte_rows=rows,
                raw_records=len(e['raw']),semantic_checkpoints=checkpoints,direct_calls=len(calls),
                direct_branches=len(branches),native_subset_fixtures=fixtures,
                checks=['independent PE mapping and every byte of 19 primary assembly bodies',
                        'original C/index hashes and 19 fresh REA exact body/provenance records in two batches',
                        'original PE export, separate CCrab and CGib RTTI/vtables, six sound arrays, skill producer references',
                        'all direct branch destinations, constants, SDK engine cells and selected ABI/FP/RNG/state checkpoints'],
                limitations=['static analysis, not runtime equivalence or original compilable source',
                             'four combat bodies are byte/control-flow audits only; fixtures cover nine lifecycle and six behavior bodies',
                             'engine callbacks, actual MDL events and map resources not executed',
                             'unmasked FP exceptions and libm exceptional paths remain external boundaries'])

if __name__ == '__main__':
    print(json.dumps(verify(),ensure_ascii=False))
