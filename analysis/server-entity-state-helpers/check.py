"""Independent read-only body/ABI pins. Does not load or execute original DLL."""
from pathlib import Path
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('original_pe_capture', ROOT / 'analysis/server-stranger-player-effect/capture.py')
capture = importlib.util.module_from_spec(spec)
spec.loader.exec_module(capture)


def main():
    pe = capture.PE()  # Includes whole original DLL SHA-256 assertion.
    model = capture.disassemble(pe, 0x1001f0f0, 112)
    reset = capture.disassemble(pe, 0x100278b0, 71)
    assert model['native_sha256'] == '98524676349cfbcef4375fbe417a85bfc7fbfc2e03d7c91d65338810547fa524'
    assert reset['native_sha256'] == '43bfdb564c7e58bf290a6169ea4cd5be07d44971c56c736daf06e88d476f960c'
    assert pe.z(0x101a8464) == 'models/player.mdl'
    pins = {
        0x1001f0fe: 'mov esi,DWORD PTR [ebp+0x8]',
        0x1001f139: 'mov DWORD PTR [esi+0x10c],eax',
        0x1001f13f: 'mov DWORD PTR [esi+0x108],0x6',
        0x1001f149: 'mov DWORD PTR [esi+0x174],0x2',
        0x1001f153: 'mov DWORD PTR [esi+0x104],0xbf800000',
        0x1001f15f: 'ret',
        0x100278b1: 'mov esi,ecx',
        0x100278b9: 'push eax',
        0x100278ba: 'push esi',
        0x100278bb: 'call 0x10119fe0',
        0x100278c0: 'mov eax,DWORD PTR [esi+0x4]',
        0x100278c6: 'mov DWORD PTR [eax+0x10c],0x0',
        0x100278d0: 'mov eax,DWORD PTR [esi+0x4]',
        0x100278d3: 'mov DWORD PTR [eax+0x118],0x80',
        0x100278dd: 'mov ecx,DWORD PTR [esi+0x4]',
        0x100278e0: 'movq xmm0,QWORD PTR ds:0x10222f34',
        0x100278e9: 'movq QWORD PTR [ecx+0x74],xmm0',
        0x100278ee: 'mov eax,ds:0x10222f3c',
        0x100278f3: 'mov DWORD PTR [ecx+0x7c],eax',
        0x100278f6: 'ret',
    }
    instructions = {int(i['address'], 16): i['instruction'] for r in (model, reset) for i in r['instructions']}
    for address, expected in pins.items():
        assert instructions[address] == expected, (hex(address), instructions[address], expected)
    assert not any(i['instruction'].startswith('call ') for i in model['instructions'])
    assert sum(i['instruction'].startswith('call ') for i in reset['instructions']) == 1
    # Virtual-tail provenance only: no synthetic file bytes or runtime-zero claim.
    vector = 0x10222f34 - pe.base
    containing = [s for s in pe.sections if s[2] <= vector and vector + 12 <= s[2] + s[1]]
    assert len(containing) == 1 and vector >= containing[0][2] + containing[0][3]
    result = dict(status='PASS', binary_sha256=capture.EXPECTED, primary_bytes=183,
                  primary_instructions=sum(len(r['instructions']) for r in (model, reset)),
                  checked_instruction_pins=len(pins), target_executed=False,
                  interpreted_cases=0, scope='Static complete-body identity and selected ABI/store-order pins; semantic review in review.md.')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
