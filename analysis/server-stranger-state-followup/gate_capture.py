"""Read-only field-displacement evidence; no target execution or catalog mutation.
Run with python -B -X utf8 .../gate_capture.py; stdout is reproducible JSON.
"""
from pathlib import Path
import hashlib, importlib.util, json, re, subprocess
ROOT = Path(__file__).resolve().parents[2]
helper = ROOT / 'analysis/server-stranger-player-effect/capture.py'
spec = importlib.util.spec_from_file_location('frozen_stranger_capture', helper)
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
H = lambda b: hashlib.sha256(b).hexdigest()
ENTRIES = ['10048070','10048cb0','1004ad10','1004bb90','1004c100',
           '100a7990','100e2560','100e59f0','100e9230','100ead70',
           '100f6030','100f6950','100125e0','10119680']

def capture():
    pe = m.PE()
    asm = subprocess.check_output(['objdump','-d','-Mintel',str(m.BINARY)], text=True)
    hits = []
    for line in asm.splitlines():
        parts = line.split('\t')
        if len(parts) >= 3 and re.search(r'\+0x1ea4\]', parts[2]):
            address = int(parts[0].strip().rstrip(':'),16)
            raw = bytes.fromhex(parts[1]); assert pe.raw(address,len(raw)) == raw
            hits.append({'address':hex(address),'instruction':' '.join(parts[2].split()),
                         'bytes_hex':raw.hex()})
    rows = []
    for entry in ENTRIES:
        path = ROOT / f'decompiled/server/partial-pass/functions/0x{entry}.c'
        raw = path.read_bytes(); text = raw.decode('utf-8-sig')
        r = re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)
        start,end = map(lambda v:int(v,16),r.groups())
        native = m.disassemble(pe,start,end-start+1)
        # Full captures establish byte provenance, not full semantic re-review.
        nearby = []
        for i,ins in enumerate(native['instructions']):
            if '+0x1ea4]' in ins['instruction']:
                nearby.append(native['instructions'][max(0,i-12):i+13])
        rows.append({'entry':hex(start),'source':path.relative_to(ROOT).as_posix(),
                     'source_sha256':H(raw),'native_sha256':native['native_sha256'],
                     'native_bytes':native['bytes'],'native_hex':native['native_hex'],
                     'instructions':native['instructions'],'gate_windows':nearby})
    assert len(hits)==12
    all_selected = [i for row in rows for i in row['instructions'] if '+0x1ea4]' in i['instruction']]
    assert [(i['address'],i['instruction']) for i in hits] == [(i['address'],i['instruction']) for i in all_selected]
    return {'binary':m.BINARY.as_posix(),'binary_sha256':m.EXPECTED,
            'helper_source_sha256':H(helper.read_bytes()),'target_executed':False,
            'coverage':'Literal +0x1ea4 displacement in objdump -d output; excludes computed aliases, bulk writes and runtime references.',
            'new_review_count':0,'hits':hits,'sources_and_native':rows}

if __name__ == '__main__':
    print(json.dumps(capture(),ensure_ascii=False,indent=2))
