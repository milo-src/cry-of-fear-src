"""Bounded instruction fixtures for seven full action bodies; external effects mocked.

No native DLL execution, visual test, complete x87 emulator, or engine simulation.
The packet verifier separately pins assembly bytes to the original PE.
"""
from pathlib import Path
import itertools
import json
import math
import re
import importlib.util

P = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('booklaser_native_vm', P / 'native_vm.py')
n = importlib.util.module_from_spec(spec)
spec.loader.exec_module(n)
entries = [0x10023760, 0x10023670, 0x100237c0, 0x10024160, 0x100244b0, 0x100245e0, 0x10024500]
ins, successors = {}, {}
for entry in entries:
    body = {}
    for line in (P / f'{entry:08x}.asm').read_text().splitlines():
        parts = line.split('\t')
        if len(parts) >= 3 and re.fullmatch('[0-9a-f]{8}:', parts[0]):
            body[int(parts[0][:-1], 16)] = ' '.join(parts[2].split())
    order = sorted(body)
    successors.update(zip(order, order[1:]))
    ins.update(body)


class Fixture(n.VM):
    W, WP, PL, PV, G, WT, PT, OUT = 0x20000, 0x21000, 0x22000, 0x23000, 0x24000, 0x25000, 0x26000, 0x27000

    def __init__(self):
        super().__init__(ins, successors)
        self.events, self.hook = [], None
        self.duration, self.deploy_result = .25, 1
        self.r['ecx'] = self.W
        for a, v in [(self.W, self.WT), (self.W+4, self.WP), (self.W+0x160, self.PL),
                     (self.PL, self.PT), (self.PL+4, self.PV), (0x10223188, self.G),
                     (self.G, n.bits(10.)), (self.G+0x98, 0x30000), (self.WP, 0x100),
                     (self.WP+0x20c, 0x888), (self.PV+0x20c, 0x999), (self.PV+0x21c, 7),
                     (self.PL+0x5d0, 0x55), (self.W+0x128, 0), (self.W+0x140, 0),
                     (self.W+0x1cc, n.bits(9.)), (self.W+0x1d0, n.bits(9.)),
                     (self.W+0x1d8, n.bits(9.)), (self.W+0x1f8, 0),
                     (self.WT+0x198, 0x710198), (self.PT+0x228, 0x710228),
                     (0x10226660, 77), (0x10226490, 78), (0x101a1380, n.bits(2.))]: self.put(a, v)
        self.put(0x101a1df8, n.dbits(.1), 8)
        for off in [0, 4, 8, 0x10, 0x20, 0x64, 0x70]: self.put(0x10223000+off, 0x700000+off)

    def call(self, target):
        a = lambda i: self.get(self.r['esp']+4*i)
        name, args, cleanup, result = '', [], 0, 0xabcdef
        if target == 0x100fc9f0: name, args = 'sound', [a(i) for i in range(7)]
        elif target == 0x10119320: name, args = 'vectors', [a(0)]
        elif target == 0x10119c00:
            name, args = 'fade', [a(0), tuple(self.get(a(1)+4*i) for i in range(3))] + [a(i) for i in range(2, 6)]
        elif target == 0x10119de0: name, args = 'shake', [a(i) for i in range(5)]
        elif target == 0x710198:
            assert self.r['ecx'] == self.W
            name, args, cleanup = 'anim', [a(i) for i in range(3)], 12
            self.put(self.PV+0x21c, args[0])
        elif target == 0x710228:
            assert self.r['ecx'] == self.PL
            name, args, cleanup, result = 'eye', [a(0)], 4, 0x38000
            for i, x in enumerate([8., 9., 10.]): self.put(a(0)+4*i, n.bits(x))
        elif target == 0x1011ab20:
            name = 'clock'
            assert self.st0 is None
            self.st0 = n.value(self.get(self.G))
        elif target == 0x1000f390:
            name, args = 'duration', [a(0), a(1)]
            assert self.st0 is None
            self.st0 = self.duration
        elif target == 0x1011c1a0:
            assert self.r['ecx'] == self.W
            name, args, cleanup, result = 'deploy', [a(i) for i in range(6)], 24, self.deploy_result
        elif target == 0x700070: name, args, result = 'model', [a(0)], 0x555
        elif target == 0x700064: name, args, result = 'index', [a(0)], 0x1234
        elif target == 0x700000: name, args = 'begin', [a(i) for i in range(4)]
        elif target == 0x700004: name = 'end'
        elif target in [0x700008, 0x700010, 0x700020]:
            name, args = {0x700008: 'byte', 0x700010: 'short', 0x700020: 'string'}[target], [a(0)]
        else: raise AssertionError(('unmodeled external', hex(target)))
        self.events.append((name, *args))
        self.r['eax'] = result
        if self.hook: self.hook(self, name)
        self.r['esp'] += cleanup

    def entry(self, address, args=()):
        saved = {k: self.r[k] for k in ['ebp', 'ebx', 'esi', 'edi']}
        for i, arg in enumerate(args): self.put(0x8004+4*i, arg)
        self.run(address)
        assert self.r['esp'] == 0x8004 + (4 if address == 0x10023760 else 0)
        assert {k: self.r[k] for k in saved} == saved
        assert self.st0 is None
        return self


def run():
    cases = steps = 0
    def keep(v):
        nonlocal cases, steps
        cases += 1
        steps += v.steps
    kill = lambda bit: [('begin', 8, 77, 0, 0x999), ('byte', bit), ('end',)]
    stop_sound = [('sound', 0x999, 1, 0x101aac20, 0, 0, 0x20, 100),
                  ('sound', 0x888, 1, 0x101aac48, n.bits(1.), n.bits(.8), 0, 100)]
    deploy = ('deploy', 0x101aabe0, 0x101a9af4, 2, 0x101a9b48, 0, 0)
    # Full ItemInfo writes, untouched flags, callback-free behavior and RET4.
    v = Fixture()
    for i in range(11): v.put(v.OUT+4*i, 0xfeed0000+i)
    v.entry(0x10023760, [v.OUT])
    assert [v.get(v.OUT+4*i) for i in range(11)] == [2, 0, 0, n.MASK, 0, n.MASK, 0x30100, n.MASK, 25, 0xfeed0009, 1]
    assert v.r['eax'] == 1 and not v.events
    keep(v)
    # Exact no-op RET0 preserves arbitrary EAX/memory; predicate overwrites EAX only.
    for seed in [0, 1, 0xffffffff, 0x12345678]:
        for entry in [0x100244b0, 0x10024500]:
            v = Fixture(); v.r['eax'] = seed; memory = v.mem.copy()
            v.entry(entry)
            assert v.mem == memory and not v.events and v.r['eax'] == (seed if entry == 0x100244b0 else 1)
            keep(v)
    for active, result in itertools.product([0, 1, 0x80], [0, 1, 0x89abcdef]):
        v = Fixture(); v.put(v.W+0x1f8, active, 1); v.deploy_result = result
        v.entry(0x10023670)
        assert v.events == (stop_sound if active else []) + kill(0) + [deploy]
        assert v.get(v.W+0x1f8, 1) == 0 and v.get(v.WP+0x25c) == n.bits(10.1)
        assert v.get(v.PL+0x5d0) == 0x55 and v.r['eax'] == result
        keep(v)
    # Distinguish original binary64 +0.1 from an inaccurate float32 +0.1 rewrite.
    for now, expected, wrong in [(0x37fba882, 0x3dccdc87, 0x3dccdc88), (0xbe7ef9db, 0xbe189375, 0xbe189374)]:
        v = Fixture(); v.put(v.G, now); v.entry(0x10023670)
        assert v.get(v.WP+0x25c) == expected and expected != wrong
        assert n.bits(n.value(now) + n.value(n.bits(.1))) == wrong
        keep(v)
    # Sound callbacks may replace both owner and weapon pev before later reads.
    v = Fixture(); v.put(v.W+0x1f8, 1, 1)
    for a, x in [(0x28004, 0x29000), (0x2920c, 0xbbb), (0x2a20c, 0xaaa)]: v.put(a, x)
    def replace_owner(v, name):
        if name == 'sound' and len(v.events) == 1:
            v.put(v.W+0x160, 0x28000); v.put(v.W+4, 0x2a000); v.put(v.G, n.bits(20.))
    v.hook = replace_owner; v.entry(0x10023670)
    assert v.events == [stop_sound[0], ('sound', 0xaaa, 1, 0x101aac48, n.bits(1.), n.bits(.8), 0, 100), ('begin', 8, 77, 0, 0xbbb), ('byte', 0), ('end',), deploy]
    assert v.get(0x2a25c) == n.bits(20.1)
    keep(v)
    for active in [0, 1, 0x80]:
        v = Fixture(); v.put(v.W+0x1f8, active, 1); v.entry(0x100237c0)
        assert v.events == (stop_sound if active else []) + kill(0) + [('anim', 3, 1, 0), ('model', 0x888), ('duration', 0x555, 3)]
        assert v.get(v.W+0x1f8, 1) == 0 and v.get(v.PL+0x5d0) == 0x45
        assert v.get(v.WP+0x25c) == n.bits(10.1) and v.get(v.PL+0x308) == n.bits(10.25)
        keep(v)
    # COMISS/JA: equality and quiet NaN pass. Future values block in short-circuit order.
    values = [9., 10., 11., float('nan'), float('inf'), float('-inf')]
    for idle, primary, secondary in itertools.product(values, repeat=3):
        v = Fixture()
        for off, x in [(0x1d8, idle), (0x1cc, primary), (0x1d0, secondary)]: v.put(v.W+off, n.bits(x))
        v.put(v.W+0x1f8, 1, 1); v.put(v.W+0x128, 3); v.put(v.W+0x140, 2)
        v.entry(0x100245e0)
        allowed = not any(x > 10 for x in [idle, primary, secondary])
        assert v.events == [('clock',)] + ([('anim', 0, 1, 0), ('model', 0x888), ('duration', 0x555, 0)] if allowed else [])
        if allowed: assert v.get(v.W+0x1d8) == n.bits(10.25)
        assert v.get(v.W+0x1f8, 1) == 1 and v.get(v.PL+0x5d0) == 0x55
        keep(v)
    for deadline, sprint, suicide, active in itertools.product(values, [0, 1], [0, 1], [0, 1, 128]):
        v = Fixture()
        for off, x in [(0x1cc, n.bits(deadline)), (0x128, sprint), (0x140, suicide), (0x1f8, active)]: v.put(v.W+off, x)
        # Primary ignores secondary/idle deadlines, and preserves unrelated light bits.
        v.put(v.W+0x1d0, n.bits(100.)); v.put(v.W+0x1d8, n.bits(100.)); v.put(v.PL+0x5d0, 0x45)
        v.entry(0x10024160)
        allowed = not deadline > 10 and sprint == suicide == active == 0
        if not allowed: assert not v.events
        else:
            kinds = [e[0] for e in v.events]
            assert kinds == ['vectors', 'eye', 'fade', 'eye', 'shake', 'anim', 'model', 'duration', 'sound', 'sound', 'begin', 'byte', 'end', 'begin', 'index', 'short', 'string', 'byte', 'string', 'short', 'end']
            assert v.events[0] == ('vectors', v.PV+0x74)
            assert v.events[2] == ('fade', v.PL, (n.bits(255.), 0, 0), n.bits(.2), 0, 64, 0)
            assert v.events[1][1] == v.events[3][1]
            assert v.events[4] == ('shake', 0x38000, n.bits(5.), n.bits(.5), n.bits(.2), n.bits(25.))
            assert v.events[5:8] == [('anim', 1, 1, 0), ('model', 0x888), ('duration', 0x555, 1)]
            assert v.events[8:10] == [('sound', 0x999, 1, 0x101aac20, n.bits(1.), n.bits(.8), 0, 100), ('sound', 0x999, 0, 0x101aac70, n.bits(1.), n.bits(.8), 0, 100)]
            assert v.events[10:] == kill(1) + [('begin', 1, 78, 0, 0x999), ('index', 0x888), ('short', 0x1234), ('string', 0x101aac9c), ('byte', 1), ('string', 0x101aabe0), ('short', 0), ('end',)]
            assert v.get(v.W+0x1cc) == v.get(v.W+0x1d0) == v.get(v.WP+0x25c) == n.bits(10.1)
            assert v.get(v.W+0x1d8) == n.bits(10.25) and v.get(v.WP+0x258) == n.bits(12.)
            assert v.get(v.W+0x1f8, 1) == 1 and v.get(v.PL+0x5d0) == 0x55
        keep(v)
    # External callbacks mutate state: do not collapse late reads to entry snapshots.
    for entry in [0x100237c0, 0x100245e0, 0x10024160]:
        v = Fixture()
        def mutate(v, name):
            if name == 'anim':
                v.put(v.PV+0x21c, 11); v.put(v.WP+0x20c, 0xaaa); v.put(v.G, n.bits(20.))
            elif name == 'duration': v.put(v.G, n.bits(30.))
            elif name == 'begin' and v.events[-1][2] == 78: v.put(v.WP+0x20c, 0xbbb)
        v.hook = mutate; v.entry(entry)
        assert ('model', 0xaaa) in v.events and ('duration', 0x555, 11) in v.events
        assert v.get(v.PL+0x308 if entry == 0x100237c0 else v.W+0x1d8) == n.bits(30.25)
        if entry == 0x10024160:
            assert v.get(v.W+0x1cc) == n.bits(20.1) and v.get(v.WP+0x25c) == n.bits(30.1)
            assert v.get(v.WP+0x258) == n.bits(32.) and ('index', 0xbbb) in v.events
        keep(v)
    return {'cases': cases, 'steps': steps, 'bodies': len(entries), 'target_executed': False,
            'scope': 'saved decoded x86 action bodies, explicit mocked callbacks; masked nearest FP; exact small x87 sums'}


if __name__ == '__main__': print(json.dumps(run(), indent=2))
