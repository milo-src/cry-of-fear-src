"""Independent, read-only integrity/native checkpoints for PASS260.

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
PRIMARY = '10024680 100246e0 100246f0 10024700 10024720 10024740 10024850 10024860 100249d0 10024c70 10024ca0 10024dc0 10024e00 10024f70 10025230'.split()
ENDS = [0x100246dc,0x100246e5,0x100246f5,0x10024711,0x1002473a,0x1002484d,0x1002485b,0x100249c2,0x10024c6f,0x10024c9f,0x10024d86,0x10024df4,0x10024f66,0x10025224,0x10025235]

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

    verification = read_json(P/'rea-verification.json')
    assert verification == dict(input_unchanged=True, queries_succeeded=True, target_executed=False, rea_exit_code=0)
    request = read_json(P/'rea-request.json')
    assert request['sha256'] == DIGEST
    assert request['queries'] == [dict(name='procedure_info', arguments=dict(procedure='ram:0x'+a)) for a in PRIMARY]
    records = read_json(P/'rea-evidence.json')['records']
    assert len(records) == 15
    index = read_json(R/'decompiled/server/partial-pass/index.json')
    assert index['target_sha256'] == DIGEST
    for i, (a, end, source) in enumerate(zip(PRIMARY, ENDS, e['source_c'])):
        q = read_json(P/f'{i:03d}-procedure_info.json')['structuredContent']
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
        if a == '10025230':
            assert info['classification']['thunk'] and info['classification']['thunk_target'] == '0x10024680'
        old = next(x for x in index['functions'] if x['address'] == '0x'+a)
        assert source['entry'] == '0x'+a and source['primary'] is True
        assert source['path'] == f'decompiled/server/partial-pass/functions/0x{a}.c'
        assert old['sha256'] == source['sha256'] and old['body']['ranges'] == body['ranges']
        c = (R/source['path']).read_text(encoding='utf8')
        assert '// body: available' in c and '// non_contiguous: false' in c
        assert f'// range: 0x{a}-{hex(end-1)} inclusive' in c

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
                    if a == 0x10024c6a:
                        assert dst == 0x100c0430  # exact known inherited MonsterThink tail transfer
                    else:
                        assert (start <= dst < end or (a == 0x10025230 and dst == 0x10024680)) and dst in ins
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
        if name == b'monster_booksimonsledgehammer':
            ordinal = struct.unpack('<H',raw(base+ed[10]+2*i,2))[0]
            target = base+u32(base+ed[8]+4*ordinal)
            found.append(dict(name=name.decode(),target=hex(target),directory=hex(base+export_rva),ordinal_index=ordinal,name_index=i))
    assert len(found) == 1 and found[0]['target'] == '0x10025230'
    assert found == [e['export']]
    assert u32(0x101aacb4) == 0x101f9510
    assert u32(0x101f9510+12) == 0x1021cb9c
    assert u32(0x101f9510+16) == 0x101f9524
    assert raw(0x1021cba4,len(b'.?AVCBookSimonSledgehammer@@\0')) == b'.?AVCBookSimonSledgehammer@@\0'
    slots = {0x2c:0x10024e00,0x30:0x10024c70,0x50:0x10024700,0x54:0x10024720,
             0x64:0x10024f70,0x6c:0x10024860,0x11c:0x10024740,0x134:0x100249d0,
             0x170:0x100246e0,0x174:0x100246f0,0x1b0:0x10024ca0,0x1c0:0x10024dc0,0x1dc:0x10024850}
    assert e['vtables']
    table = next(x for x in e['vtables'] if x['address'] == '0x101aacb8')
    captured = {int(x['offset'],16):int(x['target'],16) for x in table['slots']}
    for off,target in slots.items():
        assert u32(0x101aacb8+off) == target == captured[off]
    for off,target in captured.items():
        assert u32(0x101aacb8+off) == target
    # The indirect SetActivity switch contains four executable targets and a
    # separate 30-byte selector table, outside the primary native body.
    jump_targets = struct.unpack('<4I',raw(0x10024d88,16))
    assert jump_targets == (0x10024cfc,0x10024cee,0x10024cf5,0x10024d03)
    selectors = list(raw(0x10024d98,30))
    assert selectors == [0,3,1,1]+[3]*25+[2]
    assert e['activity_dispatch'] == dict(selector_address='0x10024d98', targets_address='0x10024d88', selectors=selectors, targets=[hex(t) for t in jump_targets])
    assert all(t in ins and 0x10024ca0 <= t < 0x10024d86 for t in jump_targets)
    chosen = {a:jump_targets[selectors[a-1]] for a in range(1,31)}
    assert [a for a,t in chosen.items() if t == 0x10024cfc] == [1]
    assert [a for a,t in chosen.items() if t == 0x10024cee] == [3,4]
    assert [a for a,t in chosen.items() if t == 0x10024cf5] == [30]
    for q in e.get('save_tables',[]):
        for f in q['fields']:
            typ,name,off,n,flags = struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
            assert (typ,off,n,flags) == (f['type_id'],int(f['offset'],16),f['count'],f['flags'])
            assert raw(name,len(f['name'].encode())+1) == f['name'].encode()+b'\0'
    for a,value in e['literals'].items():
        assert raw(int(a,16),len(value.encode())+1) == value.encode()+b'\0'
    expected_literals = {0x101aaf38:'weapons/sledgehammer/sledgehammer_hitbody.wav',0x101aaf68:'models/booksimon.mdl',
                         0x101aaf80:'cof_monsterhumanscale',0x101aaf1c:'cof_monsterhumanyawspeed',
                         0x101aaf98:'aurora/signal.aur',0x101aafac:'aurora/blacksmoke.aur',
                         0x101aafc4:'aurora/flare_sparks.aur',0x101aafdc:'aurora/flare_glow.aur',
                         0x101a8ac8:'weapons/flare/flare_burn.wav',0x101aaff4:'weapons/flare/flare_ignite.wav',
                         0x101a2130:'player',0x101aaefc:'%s has no sequence for act:%d\n'}
    for a,value in expected_literals.items():
        assert e['literals'][hex(a)] == value
        assert raw(a,len(value)+1) == value.encode()+b'\0'
    for a,fmt,value in [(0x101a1dd8,'f',.5),(0x101a1390,'f',1.),(0x101a1378,'d',.3),
                        (0x101ab018,'d',6.9),(0x101ab020,'f',-99.)]:
        assert raw(a,struct.calcsize(fmt)) == struct.pack('<'+fmt,value),(hex(a),value)
    h = (R/'external/hlsdk-portable/engine/eiface.h').read_text()
    h = h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
    api = re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
    for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',
                   0x10222f50:'pfnSetModel',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',
                   0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223020:'pfnWriteString',
                   0x10223064:'pfnIndexOfEdict',0x102230b0:'pfnRandomLong',
                   0x1022302c:'pfnCVarGetFloat',0x1022303c:'pfnAlertMessage',0x1022305c:'pfnPEntityOfEntOffset'}.items():
        assert api[(a-0x10222f48)//4] == name
    # These manually selected checkpoints preserve nonobvious ABI/FP/order;
    # full byte verification above covers every primary byte, including tails.
    points = '''
10024684 mov esi,DWORD PTR [ebp+0x8]
1002468e call DWORD PTR ds:0x10222f9c
10024698 lea esi,[eax+0x80]
100246a1 mov ecx,DWORD PTR [esi+0x20c]
100246ab mov eax,DWORD PTR [ecx+0x7c]
100246b0 jne 0x100246d9
100246b2 push 0x368
100246b8 call DWORD PTR ds:0x10223044
100246c1 mov DWORD PTR [ebp+0x8],eax
100246c8 mov DWORD PTR [eax],0x101aacb8
100246ce mov DWORD PTR [eax+0x4],esi
100246d4 xor eax,eax
100246d6 mov DWORD PTR [eax+0x4],esi
100246e0 xor eax,eax
100246e2 ret 0x8
100246f0 xor eax,eax
100246f2 ret 0x8
10024700 mov ecx,DWORD PTR [ecx+0x350]
10024706 mov eax,0x7
1002470d cmovne eax,ecx
10024723 push 0x1
10024725 mov DWORD PTR [eax+0x164],0x0
10024731 push DWORD PTR [ecx+0x4]
10024734 call DWORD PTR [eax+0x6c]
10024737 ret 0x4
10024746 mov ecx,DWORD PTR [ebp+0x8]
10024749 mov eax,DWORD PTR [ecx]
1002474e je 0x100247e9
10024758 je 0x1002476d
1002475d je 0x1002476d
10024762 call 0x100bf310
10024771 push 0x80
10024776 push 0x1
1002477b mov DWORD PTR [esp],0x428c0000
10024782 call 0x10087950
10024787 mov edi,eax
1002478b je 0x10024767
1002478d push 0x5
1002478f push 0xfffffffb
10024791 call DWORD PTR ds:0x102230b0
1002479a add eax,0x64
100247b5 push 0x101aaf38
100247ba push 0x1
100247c2 call 0x100fc9f0
100247c7 mov eax,DWORD PTR [edi+0x4]
100247cf mov DWORD PTR [eax+0x164],0x0
100247dd push DWORD PTR [esi+0x4]
100247e0 call DWORD PTR [eax+0x6c]
100247e6 ret 0x4
100247ed push 0x80
100247f2 push 0x1e
100247f7 mov DWORD PTR [esp],0x428c0000
100247fe call 0x10087950
10024805 je 0x10024768
1002480f call DWORD PTR ds:0x102230b0
10024833 push 0x101aaf38
10024840 call 0x100fc9f0
1002484a ret 0x4
10024850 call 0x100bf880
10024855 or eax,0x300
1002485a ret
10024866 test BYTE PTR [esi+0x2ec],0x80
10024872 call 0x1008ac70
10024881 call 0x10087940
1002488e mov eax,DWORD PTR [eax+0x20c]
10024899 call DWORD PTR ds:0x1022305c
100248b2 call DWORD PTR [eax+0xd0]
100248bc test DWORD PTR [esi+0x200],0x4000000
100248c8 inc DWORD PTR [edi+0x670]
100248d0 inc DWORD PTR [edi+0x674]
100248ea call 0x100befc0
100248f3 or DWORD PTR [esi+0x2ec],0x80
10024913 push 0x101a4068
10024920 call 0x100fc9f0
1002492b or DWORD PTR [esi+0x180],0x100
10024935 mov DWORD PTR [esi+0x228],0x8
1002493f mov eax,DWORD PTR [eax+0x19c]
10024963 call DWORD PTR [eax+0x54]
1002496b call 0x1008ac70
1002497b test BYTE PTR [eax+0x1a8],0x20
10024988 mov DWORD PTR [esi+0x7c],0x0
1002498f call DWORD PTR [eax+0x144]
100249a0 comiss xmm0,DWORD PTR [eax+0x164]
100249a7 jbe 0x100249b3
100249a9 mov DWORD PTR [eax+0x164],0x0
100249bf ret 0x8
100249d3 cmp DWORD PTR [esi+0x218],0x1
100249dc mov DWORD PTR [esi+0x218],0x16
100249e9 cmp DWORD PTR [eax+0x248],0x0
100249fc call 0x10017780
10024a10 mov DWORD PTR [eax+0x248],0x1
10024a1d mov DWORD PTR [eax+0x160],0x44
10024a27 push DWORD PTR ds:0x10226490
10024a2d push 0x2
10024a2f call DWORD PTR ds:0x10223000
10024a4b push 0x101aaf98
10024aa2 push 0x101aafac
10024af6 push 0x101aafc4
10024b4d push 0x101aafdc
10024b95 push 0x101a8ac8
10024b9a push 0x3
10024ba2 call 0x100fc9f0
10024bc3 push 0x101aaff4
10024bc8 push 0x2
10024bd0 call 0x100fc9f0
10024be7 addsd xmm0,QWORD PTR ds:0x101ab018
10024bf3 movss DWORD PTR [eax+0x1b8],xmm0
10024c07 comiss xmm0,DWORD PTR [ecx+0x1b8]
10024c0e jbe 0x10024c67
10024c10 cmp DWORD PTR [ecx+0x248],0x0
10024c3c call 0x100fc9f0
10024c53 addsd xmm0,QWORD PTR ds:0x101ab018
10024c6a jmp 0x100c0430
10024c73 mov ecx,DWORD PTR [eax+0xb8]
10024c8b call 0x10116990
10024c92 mov eax,0x101aaf68
10024c98 call 0x10116990
10024cac movss xmm1,DWORD PTR [eax+0x168]
10024cb4 ucomiss xmm1,xmm0
10024cb8 test ah,0x44
10024cbb jp 0x10024d81
10024cca mov DWORD PTR [esi+0x218],0x16
10024cd8 lea eax,[edi-0x1]
10024cdb cmp eax,0x1d
10024cde ja 0x10024d03
10024ce0 movzx eax,BYTE PTR [eax+0x10024d98]
10024ce7 jmp DWORD PTR [eax*4+0x10024d88]
10024cee mov eax,0x30
10024cf5 mov eax,0x1f
10024cfc mov eax,0x16
10024d03 mov eax,edi
10024d06 call 0x1000e950
10024d0e mov DWORD PTR [esi+0x214],edi
10024d17 jle 0x10024d54
10024d2a mov DWORD PTR [ecx+0x134],0x0
10024d37 mov DWORD PTR [ecx+0x12c],eax
10024d3f call 0x1000e9e0
10024d48 call DWORD PTR [eax+0x1c0]
10024d51 ret 0x4
10024d6a call DWORD PTR ds:0x1022303c
10024d76 mov DWORD PTR [eax+0x12c],0x0
10024d83 ret 0x4
10024dc5 push 0x101aaf1c
10024dcc call DWORD PTR ds:0x1022302c
10024dd2 fstp DWORD PTR [ebp-0x4]
10024dd5 cvttss2si eax,DWORD PTR [ebp-0x4]
10024de4 cvtdq2ps xmm0,xmm0
10024de8 movss DWORD PTR [eax+0xb0],xmm0
10024e1e call DWORD PTR [eax+0x30]
10024e49 call DWORD PTR ds:0x10222f50
10024e52 push 0x101aaf80
10024e57 call DWORD PTR ds:0x1022302c
10024e60 cvttss2si eax,DWORD PTR [ebp-0x4]
10024e65 mov DWORD PTR [ebp-0x8],0x42900000
10024e77 neg eax
10024ea9 call 0x1011a030
10024eb6 mov DWORD PTR [eax+0x10c],0x3
10024ec7 mov DWORD PTR [eax+0x108],0x4
10024ed1 mov DWORD PTR [esi+0x31c],0xf7
10024edb call 0x1000eb40
10024ee6 call 0x1000eb40
10024efa ucomiss xmm0,xmm1
10024efe test ah,0x44
10024f01 jp 0x10024f10
10024f03 mov DWORD PTR [ecx+0x164],0x42480000
10024f13 movq QWORD PTR [ecx+0x178],xmm1
10024f1b mov DWORD PTR [ebp-0x14],0x41e00000
10024f2f mov DWORD PTR [esi+0x208],0x3f000000
10024f39 mov DWORD PTR [esi+0x224],0x0
10024f43 mov DWORD PTR [esi+0x304],0x340
10024f4d call DWORD PTR [eax+0x13c]
10024f59 call 0x1000eb40
10024f65 ret
10024f73 and esp,0xfffffff0
10024f79 cmp DWORD PTR [ebp+0x14],0x2
10024f89 jne 0x10025113
10024f9d movss xmm0,DWORD PTR [ecx+0xd0]
10024fa5 addss xmm0,DWORD PTR [ecx+0xc4]
1002500e addss xmm1,xmm0
1002501f addss xmm1,xmm0
10025029 ucomisd xmm1,xmm0
1002502d ja 0x10025035
1002502f sqrtsd xmm0,xmm0
10025035 call 0x1016be90
1002503d cvtsd2ss xmm1,xmm0
10025046 ucomiss xmm1,xmm0
1002504a test ah,0x44
1002504d jp 0x10025062
10025058 movss xmm1,DWORD PTR ds:0x101a1390
1002506a divss xmm0,xmm1
10025097 movss xmm0,DWORD PTR [ebp+0x10]
100250aa call 0x10087da0
100250c0 mov ecx,DWORD PTR [edi+0x4]
100250c3 fstp DWORD PTR [esp+0x1c]
100250d5 addss xmm1,DWORD PTR [ecx+0x20]
100250e3 addss xmm3,DWORD PTR [ecx+0x24]
100250e8 addss xmm2,DWORD PTR [ecx+0x28]
100250f3 mulsd xmm0,QWORD PTR ds:0x101a1378
10025105 movq QWORD PTR [ecx+0x20],xmm1
1002510a mov DWORD PTR [ecx+0x28],eax
1002510d cvtpd2ps xmm0,xmm0
1002511b movss DWORD PTR [esp+0x18],xmm0
10025121 mov ecx,DWORD PTR [eax+0x1d8]
10025135 call 0x10118590
10025141 je 0x10025200
1002514b mov edx,DWORD PTR [edx+0x78]
1002514e call edx
10025150 push 0x101a2130
1002515b call 0x10118460
10025172 comiss xmm0,DWORD PTR [ecx+0x164]
10025179 jb 0x100251db
1002518a mov edx,DWORD PTR [edx+0x334]
10025199 mov DWORD PTR [esp],0x0
100251a0 push 0x3
100251a2 push eax
100251a3 push eax
100251b2 call 0x10101ff0
100251c4 mov DWORD PTR [eax+0x330],0x0
100251ce mov DWORD PTR [eax+0x334],0x0
100251d8 mov eax,DWORD PTR [edi+0x4]
100251de mov ecx,DWORD PTR [esi+0x4]
100251f0 mov DWORD PTR [ecx+0x19c],eax
100251fd call DWORD PTR [eax+0x64]
10025203 movss xmm0,DWORD PTR [esp+0x1c]
10025217 call 0x1008bc50
10025221 ret 0x10
10025230 jmp 0x10024680
'''
    checkpoints = 0
    for line in points.strip().splitlines():
        a,expected = line.split(' ',1)
        assert ins.get(int(a,16)) == expected,(a,ins.get(int(a,16)),expected)
        checkpoints += 1
    assert raw(0x100246e0,5) == raw(0x100246f0,5) == b'\x33\xc0\xc2\x08\x00'
    # Run host-side instruction simulators in separate processes: their mutable
    # instruction maps must not leak between fixture modules. No original DLL load.
    fixtures = {}
    for name in ['fixtures_lifecycle','fixtures_behavior']:
        result = subprocess.run([sys.executable,str(P/(name+'.py'))],cwd=P,capture_output=True,text=True,timeout=60)
        assert result.returncode == 0,(name,result.stdout,result.stderr)
        fixtures[name] = json.loads(result.stdout)
        assert fixtures[name].get('result','PASS') == 'PASS' and fixtures[name]['cases'] > 0
        assert fixtures[name].get('target_executed',False) is False
    # No target execution: all source provenance and semantic checks are static.
    return dict(result='PASS',target_executed=False,primary_bodies=15,existing_source_c=15,new_c=0,
                primary_bytes=sum(hi-int(a,16) for a,hi in zip(PRIMARY,ENDS)),assembly_byte_rows=rows,
                raw_records=len(e['raw']),semantic_checkpoints=checkpoints,direct_calls=len(calls),
                direct_branches=len(branches),switch_entries=30,native_subset_fixtures=fixtures,
                checks=['independent PE mapping and every byte of 15 primary assembly bodies',
                        'original C/index hashes and 15 fresh REA exact body/provenance records',
                        'original PE export, concrete RTTI/vtable, literals, FP constants and SDK engine cells',
                        'all direct branch destinations, native indirect switch table and selected ABI/FP/state checkpoints'],
                limitations=['static analysis, not runtime equivalence or original compilable source',
                             'four combat bodies are byte/control-flow audits only; fixtures cover eight lifecycle and three behavior bodies',
                             'engine callbacks, linked target lifetimes, actual MDL events and map resources not executed',
                             'unmasked FP exceptions and libm exceptional paths remain external boundaries'])

if __name__ == '__main__':
    print(json.dumps(verify(),ensure_ascii=False))
