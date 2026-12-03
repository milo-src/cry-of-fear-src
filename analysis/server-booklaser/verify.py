"""Independent, read-only integrity/native checkpoints for PASS259.

This never loads hl.dll. The full primary native text has been inspected by the
analysts; the checks below pin evidence and selected semantic/ABI observations.
They are not a proof of runtime equivalence or restored compilable source.
"""
from pathlib import Path
import hashlib
import json
import re
import struct

P = Path(__file__).resolve().parent
R = P.parents[1]
DIGEST = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
PRIMARY = '10023610 10024670 10024510 100240e0 10024410 10024450 10023760 10023670 100237c0 10024160 100244b0 100245e0 10024500 10023900'.split()
ENDS = [0x1002366c, 0x10024675, 0x100245dd, 0x10024157, 0x10024441, 0x100244af, 0x100237c0, 0x10023756, 0x100238f5, 0x10024404, 0x100244b3, 0x1002466c, 0x10024506, 0x100240d1]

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
    assert len(e['raw']) >= 23
    for q in e['raw']:
        code = bytes.fromhex(q['bytes_hex'])
        assert raw(int(q['address'], 16), len(code)) == code, q['label']

    verification = read_json(P/'rea-verification.json')
    assert verification == dict(input_unchanged=True, queries_succeeded=True, target_executed=False, rea_exit_code=0)
    request = read_json(P/'rea-request.json')
    assert request['sha256'] == DIGEST
    assert request['queries'] == [dict(name='procedure_info', arguments=dict(procedure='ram:0x'+a)) for a in PRIMARY]
    records = read_json(P/'rea-evidence.json')['records']
    assert len(records) == 14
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
        if a == '10024670':
            assert info['classification']['thunk'] and info['classification']['thunk_target'] == '0x10023610'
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
                    assert (start <= dst < end or (a == 0x10024670 and dst == 0x10023610)) and dst in ins
                    branches.append((a, dst))

    # Independently pin export name -> thunk -> factory from PE export directory.
    export_rva = struct.unpack_from('<I', b, opt+96)[0]
    ed = struct.unpack('<IIHHIIIIIII', raw(base+export_rva, 40))
    exported = []
    export_details = []
    for i in range(ed[7]):
        nameva = base+u32(base+ed[9]+4*i)
        name = bytearray()
        for j in range(256):
            ch = raw(nameva+j, 1)
            if ch == b'\0':
                break
            name.extend(ch)
        else:
            raise AssertionError('export name too long')
        if name == b'weapon_booklaser':
            ordinal = struct.unpack('<H', raw(base+ed[10]+2*i, 2))[0]
            exported.append(base+u32(base+ed[8]+4*ordinal))
            export_details.append(dict(name='weapon_booklaser', target=hex(exported[-1]), directory=hex(base+export_rva), ordinal_index=ordinal, name_index=i))
    assert exported == [0x10024670]
    assert export_details == [e['export']]
    assert u32(0x101aa98c) == 0x101f94b4
    assert u32(0x101f94b4+12) == 0x1021cb80
    assert u32(0x101f94b4+16) == 0x101f94c8
    assert raw(0x1021cb88, len(b'.?AVCBookLaser@@\0')) == b'.?AVCBookLaser@@\0'
    slots = {0x2c:0x10024510, 0x30:0x100240e0, 0x38:0x10024450, 0x3c:0x10024410,
             0x118:0x100244c0, 0x13c:0x10023760, 0x144:0x10023670, 0x14c:0x100237c0,
             0x158:0x10023900, 0x198:0x1011f5d0, 0x1a4:0x10024160, 0x1a8:0x100244b0,
             0x1c4:0x100245e0, 0x1cc:0x10024500}
    assert len(e['vtables']) == 1 and e['vtables'][0]['address'] == '0x101aa990'
    assert {int(x['offset'],16):int(x['target'],16) for x in e['vtables'][0]['slots']} == slots
    for off, target in slots.items():
        assert u32(0x101aa990+off) == target
    assert len(e['save_tables']) == 1 and e['save_tables'][0]['address'] == '0x10212000'
    assert e['save_tables'][0]['fields'] == [dict(record_va='0x10212000', type_id=12, offset='0x1f8', count=1, flags=0, name='m_bShooting')]
    assert struct.unpack('<IIIhH', raw(0x10212000,16)) == (12,0x101aa980,0x1f8,1,0)
    # Native serializer copies four bytes for type 12, although gameplay uses BYTE.
    assert u32(0x1021b140+12*4) == 4
    for a, s in e['literals'].items():
        assert raw(int(a,16),len(s.encode())+1) == s.encode()+b'\0'
    assert e['literals']['0x101aabe0'] == 'models/weapons/booklaser/v_booklazer.mdl'
    assert e['literals']['0x101aac70'] == 'weapons/booklaser/flamethrower_ignite.wav'
    for a, fmt, value in [(0x101a1df8,'d',.1),(0x101a1e48,'d',.5),(0x101a1380,'f',2.)]:
        assert raw(a,struct.calcsize(fmt)) == struct.pack('<'+fmt,value)
    h = (R/'external/hlsdk-portable/engine/eiface.h').read_text()
    h = h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
    api = re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
    for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',
                   0x10222f50:'pfnSetModel',0x10223000:'pfnMessageBegin',0x10223004:'pfnMessageEnd',
                   0x10223008:'pfnWriteByte',0x10223010:'pfnWriteShort',0x10223020:'pfnWriteString',
                   0x10223064:'pfnIndexOfEdict',0x10223070:'pfnGetModelPtr'}.items():
        assert api[(a-0x10222f48)//4] == name

    # Exact checkpoints chosen from the independent manual audit, not generated
    # from the capture at verification time. Each opcode's bytes were pinned above.
    points = '''
10023614 mov esi,DWORD PTR [ebp+0x8]
1002361e call DWORD PTR ds:0x10222f9c
10023628 lea esi,[eax+0x80]
10023631 mov ecx,DWORD PTR [esi+0x20c]
1002363b mov eax,DWORD PTR [ecx+0x7c]
10023640 jne 0x10023669
10023642 push 0x1fc
10023648 call DWORD PTR ds:0x10223044
10023651 mov DWORD PTR [ebp+0x8],eax
10023658 mov DWORD PTR [eax],0x101aa990
1002365e mov DWORD PTR [eax+0x4],esi
10023664 xor eax,eax
10023666 mov DWORD PTR [eax+0x4],esi
10024670 jmp 0x10023610
100240e1 push 0x101aabe0
100240e8 call 0x10116990
100240ed push 0x101aab88
100240f7 push 0x101a9af4
10024101 mov eax,DWORD PTR [esi+0x16c]
1002410c je 0x10024117
1002410f call 0x10116940
10024117 mov eax,DWORD PTR [esi+0x170]
10024120 je 0x1002412b
10024123 call 0x10116940
1002412b push 0x101aac0c
10024135 push 0x101aac20
1002413a call 0x10116a30
1002413f push 0x101aac48
10024144 call 0x10116a30
10024149 push 0x101aac70
1002414e call 0x10116a30
10024156 ret
100236ce push 0x1
100236de mov BYTE PTR [esi+0x1f8],0x0
10023700 movss DWORD PTR [eax+0x25c],xmm0
10023822 push 0x1
1002385b mov BYTE PTR [esi+0x1f8],0x0
10023862 and DWORD PTR [eax+0x5d0],0xffffffef
1002452a call DWORD PTR [eax+0x30]
10024533 mov DWORD PTR [esi+0x168],0x19
1002455f call DWORD PTR ds:0x10222f50
10024568 mov DWORD PTR [esi+0x1e4],0xffffffff
10024574 call 0x1011d150
1002459a sub ecx,DWORD PTR [eax+0x98]
100245a0 mov DWORD PTR [esi+0x110],ecx
100245a6 je 0x10024590
100245b2 mov DWORD PTR [esi+0x110],eax
100245c0 mov DWORD PTR [eax+0x160],0x63
10024419 call 0x1011e7a0
10024424 ret 0x4
1002442c push 0x10212000
10024437 call 0x10117010
1002443e ret 0x4
1002445b call 0x1011ede0
10024467 ret 0x4
10024479 mov edx,DWORD PTR [ecx+0x1d0]
10024494 call 0x1011adc0
100244a4 call 0x1011adc0
10023776 mov DWORD PTR [eax+0x18],ecx
10023795 mov DWORD PTR [eax+0x1c],0xffffffff
1002379c mov DWORD PTR [eax],0x2
100237a9 mov DWORD PTR [eax+0x20],0x19
100237b0 mov DWORD PTR [eax+0x28],0x1
100237b7 mov eax,0x1
100237bd ret 0x4
1002374f call 0x1011c1a0
100238a3 call DWORD PTR [eax+0x198]
10024176 comiss xmm0,DWORD PTR [eax]
10024179 ja 0x100243ff
1002417f cmp DWORD PTR [esi+0x128],0x0
1002418c cmp DWORD PTR [esi+0x140],0x0
10024199 cmp BYTE PTR [esi+0x1f8],0x0
100241b3 call 0x10119320
100241c7 call DWORD PTR [eax+0x228]
100241d4 mov DWORD PTR [ebp-0xc],0x437f0000
10024202 call 0x10119c00
10024235 call DWORD PTR [eax+0x228]
1002423b push eax
1002423c call 0x10119de0
1002424e call DWORD PTR [eax+0x198]
10024272 movss DWORD PTR [esi+0x1d0],xmm0
1002427a movss DWORD PTR [esi+0x1cc],xmm0
10024285 push DWORD PTR [eax+0x21c]
10024294 call DWORD PTR ds:0x10223070
1002429a add esp,0x4
1002429d push eax
1002429e call 0x1000f390
100242a8 add esp,0x8
100242ab fadd DWORD PTR [eax]
100242b4 fstp DWORD PTR [esi+0x1d8]
100242e4 movss DWORD PTR [eax+0x258],xmm0
10024307 movss DWORD PTR [eax+0x25c],xmm0
1002435d mov BYTE PTR [esi+0x1f8],0x1
10024364 or DWORD PTR [eax+0x5d0],0x10
1002437c push DWORD PTR ds:0x10226660
100243a9 push DWORD PTR ds:0x10226490
100243c3 call DWORD PTR ds:0x10223064
100243ca call DWORD PTR ds:0x10223010
100243d0 push 0x101aac9c
100243e3 push 0x101aabe0
100244b0 ret 0x0
10024500 mov eax,0x1
10024505 ret
100245e7 call 0x1011ab20
100245fb ja 0x10024667
10024611 ja 0x10024667
1002461e ja 0x10024667
1002462a call DWORD PTR [eax+0x198]
10024652 call 0x1000f390
10023914 je 0x10023bb1
10023922 je 0x10023bb1
1002393f jne 0x10023a5c
1002394f mov BYTE PTR [esi+0x1f8],0x0
10023956 call DWORD PTR [eax+0x198]
100239a6 call 0x1000f390
10023a68 comiss xmm0,DWORD PTR [ecx+0x258]
10023a6f jbe 0x10023abb
10023ac4 comiss xmm0,DWORD PTR [ecx+0x25c]
10023acb jbe 0x10023bb1
10023ade call DWORD PTR [eax+0x228]
10023aef mov DWORD PTR [esp],0x3db27eb6
10023af7 call 0x100dfea0
10023b02 push DWORD PTR [eax+0x2288]
10023b0f push 0x32
10023b16 mov DWORD PTR [esp+0xc],0x43c80000
10023b21 mov DWORD PTR [eax],0x3d32aae3
10023b27 mov DWORD PTR [eax+0x4],0x3d32aae3
10023b2e mov DWORD PTR [eax+0x8],0x3d32aae3
10023b62 push 0x6
10023b89 call 0x10088ca0
10023ba9 movss DWORD PTR [eax+0x25c],xmm0
10023bdc sqrtsd xmm0,xmm0
10023be2 call 0x1016be90
10023c0b cmp DWORD PTR [esi+0x128],0x2
10023c21 comiss xmm0,DWORD PTR [esi+0x1cc]
10023c28 jbe 0x100240c4
10023c30 call 0x100f5da0
10023c54 mov DWORD PTR [esi+0x128],0x5
10023c5e call DWORD PTR [eax+0x198]
10023cb1 call 0x1001e990
10023d43 movss DWORD PTR [esi+0x1cc],xmm0
10023d54 movss DWORD PTR [esi+0x12c],xmm2
10023dc1 mov DWORD PTR [esi+0x128],0x0
10023de2 jbe 0x10023f24
10023e23 mov DWORD PTR [esi+0x128],0x1
10023e2d call DWORD PTR [eax+0x198]
10023e80 call 0x1001e990
10023f02 movss DWORD PTR [esi+0x1cc],xmm0
10023f16 movss DWORD PTR [esi+0x12c],xmm1
10023f70 jbe 0x1002400e
10023faa ucomiss xmm0,xmm1
10023fb1 jnp 0x10024011
10023fbd call DWORD PTR [eax+0x198]
10024006 movss DWORD PTR [esi+0x12c],xmm0
10024020 comiss xmm1,DWORD PTR [esp+0x10]
10024025 jb 0x100240c4
1002403b jbe 0x100240c4
1002405b call DWORD PTR [eax+0x198]
100240a1 movss DWORD PTR [esi+0x1cc],xmm0
100240b2 mov DWORD PTR [esi+0x128],0x0
100240c6 call 0x1011d560
100240d0 ret
'''
    checkpoints = 0
    for line in points.strip().splitlines():
        addr, expected = line.split(' ',1)
        actual = ins.get(int(addr,16))
        assert actual == expected, (addr,actual,expected)
        checkpoints += 1
    # The intentionally untouched ItemInfo flags field is absent from every store.
    infoins = [t for a,t in ins.items() if 0x10023760 <= a < 0x100237c0]
    assert not any(t.startswith('mov DWORD PTR [eax+0x24],') for t in infoins)
    assert raw(0x100244b0,3) == b'\xc2\0\0'
    # Full native frames are pinned; fixture coverage is deliberately narrower.
    from native_fixtures import run
    fixtures = run()
    from lifecycle_fixtures import run as run_lifecycle
    lifecycle = run_lifecycle()
    from frame_fixtures import run as run_frame
    frame = run_frame()
    return dict(result='PASS', target_executed=False, primary_bodies=14, existing_source_c=14,
                new_c=0, primary_bytes=sum(end-int(a,16) for a,end in zip(PRIMARY,ENDS)),
                assembly_byte_rows=rows, raw_records=len(e['raw']), semantic_checkpoints=checkpoints,
                direct_calls=len(calls), direct_branches=len(branches), native_subset_fixtures=fixtures,
                lifecycle_fixtures=lifecycle, frame_prefix_fixtures=frame,
                checks=['independent PE mapping and every byte of 14 primary assembly ranges',
                        'original source/index hashes and 14 fresh REA exact body/provenance records',
                        'PE export, RTTI, virtual slots, save descriptor, SDK engine cells and literals',
                        'direct branch targets and selected calling convention/state/FP/message checkpoints'],
                limitations=['static analysis and native-subset simulation, not runtime equivalence',
                             'frame prefix [10023900,10023bb1) has native-subset fixtures; remaining motion tail has full native audit/checkpoints only',
                             'engine callbacks, asynchronous mutation, asset availability and live networking not executed',
                             'hardware exception/unmasked floating-point behavior and full x87 precision are not simulated',
                             'decompiler source is analysis evidence, not recovered original compilable source'])

if __name__ == '__main__':
    print(json.dumps(verify(), ensure_ascii=False))
