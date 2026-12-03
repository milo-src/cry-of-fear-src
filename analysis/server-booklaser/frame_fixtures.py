"""Bounded native prefix fixtures: [10023900,10023bb1), NOT full ItemPostFrame.

Original decoded instructions through active-fire/release processing are interpreted.
Stops before common movement. Engine, animation, aim and seeded-bullet callbacks
are explicitly mocked. No gameplay equivalence or native target execution claim.
"""
from pathlib import Path
import importlib.util
import itertools
import json
import re

P = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('booklaser_action_fixtures', P / 'native_fixtures.py')
a = importlib.util.module_from_spec(spec)
spec.loader.exec_module(a)
n = a.n
START, STOP = 0x10023900, 0x10023bb1
ins = {}
for line in (P / '10023900.asm').read_text().splitlines():
    parts = line.split('\t')
    if len(parts) >= 3 and re.fullmatch('[0-9a-f]{8}:', parts[0]):
        at = int(parts[0][:-1], 16)
        if START <= at < STOP: ins[at] = ' '.join(parts[2].split())
order = sorted(ins)
successors = dict(zip(order, order[1:] + [STOP]))


class Frame(a.Fixture):
    def __init__(self):
        super().__init__()
        self.ins, self.nextpc = ins, successors
        self.source = [n.bits(x) for x in [8., 9., 10.]]
        self.direction = [n.bits(x) for x in [.25, -.5, .75]]
        self.bullet_output = [0x7fc12345, 0xffffffff, 0xdeadbeef]
        self.bullet_return = 0xabcdef98
        for at, x in [(self.W+0x1f8, 1), (self.PV+0x184, 1),
                      (self.PL+0x22b0, 0), (self.PL+0x22b4, 0),
                      (self.PL+0x2288, 0x87654321), (self.WP+0x258, n.bits(9.)),
                      (self.WP+0x25c, n.bits(9.))]: self.put(at, x)

    def call(self, target):
        arg = lambda i: self.get(self.r['esp']+4*i)
        if target == 0x710228:
            owner = self.get(self.W+0x160)
            assert self.r['ecx'] == owner
            out = arg(0)
            self.events.append(('eye', owner, out))
            for i, x in enumerate(self.source): self.put(out+4*i, x)
            self.r['eax'] = 0x38000  # caller uses the output buffer, not this pointer
            if self.hook: self.hook(self, 'eye')
            self.r['esp'] += 4
        elif target == 0x100dfea0:
            assert self.r['ecx'] == self.get(self.W+0x160)
            out, scale = arg(0), arg(1)
            self.events.append(('aim', self.r['ecx'], out, scale))
            for i, x in enumerate(self.direction): self.put(out+4*i, x)
            self.r['eax'] = 0x38020
            if self.hook: self.hook(self, 'aim')
            self.r['esp'] += 8
        elif target == 0x10088ca0:
            args = [arg(i) for i in range(17)]
            self.events.append(('bullet', self.r['ecx'], *args))
            for i, x in enumerate(self.bullet_output): self.put(args[0]+4*i, x)
            self.r['eax'] = self.bullet_return
            if self.hook: self.hook(self, 'bullet')
            self.r['esp'] += 0x44
        else: super().call(target)

    def prefix(self):
        self.run(START, stop=STOP)
        assert self.pc == STOP and STOP not in self.trace
        assert self.r['esp'] == 0x7fc0 and self.r['ebp'] == 0x7ffc
        assert self.get(0x7ffc) == 0x9000 and self.get(0x8000) == 0xdeadbeef
        assert self.get(0x7fc4) == 0x12345678 and self.get(0x7fc0) == 0x23456789
        assert self.st0 is None
        return self


def run():
    cases = steps = 0
    def keep(v):
        nonlocal cases, steps
        cases += 1
        steps += v.steps
    sound = ('sound', 0x999, 1, 0x101aac20, n.bits(1.), n.bits(.8), 0, 100)
    release = [('anim', 1, 1, 0), ('model', 0x888), ('duration', 0x555, 1),
               ('begin', 8, 77, 0, 0x999), ('byte', 0), ('end',),
               ('sound', 0x999, 1, 0x101aac20, 0, 0, 0x20, 100),
               ('sound', 0x888, 0, 0x101aac48, n.bits(1.), n.bits(.8), 0, 100)]
    def check_bullet(v, owner=None, attacker=None, seed=0x87654321):
        owner = v.PL if owner is None else owner
        attacker = v.PV if attacker is None else attacker
        found = [e for e in v.events if e[0] == 'bullet']
        assert len(found) == 1
        e = found[0]
        assert len(e) == 19  # label + ECX + exactly 17 DWORD arguments
        assert e[1] == owner and e[2] == 0x7fec
        assert list(e[3:]) == [6, *v.source, *v.direction, *([0x3d32aae3]*3), 0x43c80000, 50, 0, 5, attacker, seed]
        assert [x for x in v.events if x[0] == 'aim'][0][-1] == 0x3db27eb6
        assert [v.get(e[2]+4*i) for i in range(3)] == v.bullet_output
    # BYTE latch and prefix-only NULL owner guard. No whole-frame NULL safety claim.
    for active, null_owner in itertools.product([0, 1, 128], [False, True]):
        if active and not null_owner: continue
        v = Frame(); v.put(v.W+0x1f8, active, 1)
        if null_owner: v.put(v.W+0x160, 0)
        v.prefix(); assert not v.events and v.get(v.W+0x1f8, 1) == active
        keep(v)
    # Pressed/released/held are unioned. A release-edge bit keeps beam active this frame.
    for held, pressed, released in itertools.product([0, 1, 0x100], repeat=3):
        v = Frame()
        for at, val in [(v.PV+0x184, held), (v.PL+0x22b0, pressed), (v.PL+0x22b4, released)]: v.put(at, val)
        v.prefix()
        if (held | pressed | released) & 1:
            assert [e[0] for e in v.events] == ['sound', 'eye', 'aim', 'bullet']
            assert v.events[0] == sound
            check_bullet(v)
            assert v.get(v.W+0x1f8, 1) == 1 and v.get(v.PL+0x5d0) == 0x55
            assert v.get(v.WP+0x258) == n.bits(12.) and v.get(v.WP+0x25c) == n.bits(10.1)
        else:
            assert v.events == release
            assert v.get(v.W+0x1f8, 1) == 0 and v.get(v.PL+0x5d0) == 0x45
            assert v.get(v.W+0x1cc) == v.get(v.W+0x1d0) == n.bits(10.1)
            assert v.get(v.W+0x1d8) == n.bits(10.25)
            # Release does NOT update pulse/sound timestamps; end sound uses channel0.
            assert v.get(v.WP+0x258) == v.get(v.WP+0x25c) == n.bits(9.)
        keep(v)
    values = [9., 10., 11., float('nan'), float('inf'), float('-inf')]
    # Each gate is strict ordered now>deadline; unlike Primary's opposite COMISS/JA.
    for now, loop_due, pulse_due in itertools.product(values, repeat=3):
        v = Frame()
        for at, val in [(v.G, now), (v.WP+0x258, loop_due), (v.WP+0x25c, pulse_due)]: v.put(at, n.bits(val))
        v.prefix()
        loop, pulse = now > loop_due, now > pulse_due
        assert [e[0] for e in v.events] == (['sound'] if loop else []) + (['eye', 'aim', 'bullet'] if pulse else [])
        if loop:
            assert v.events[0] == sound and v.get(v.WP+0x258) == n.bits(now+2.)
        if pulse:
            check_bullet(v)
            assert v.get(v.WP+0x25c) == n.bits(now+.1)
        assert v.get(v.W+0x1f8, 1) == 1
        keep(v)
    # Bullet output / EAX are ignored; original signed seed bits are passed untouched.
    for seed, output in itertools.product([0, 1, 0xffffffff, 0x80000000], [0, 1, 0xffffffff]):
        v = Frame(); v.put(v.WP+0x258, n.bits(10.)); v.put(v.PL+0x2288, seed)
        v.bullet_output = [output]*3; v.bullet_return = output; v.prefix()
        check_bullet(v, seed=seed)
        assert v.get(v.WP+0x25c) == n.bits(10.1) and v.get(v.W+0x1f8, 1) == 1
        keep(v)
    # Animation happens after clearing active; model sequence is read after callback.
    v = Frame(); v.put(v.PV+0x184, 0)
    def release_mutation(v, name):
        if name == 'anim':
            assert v.get(v.W+0x1f8, 1) == 0
            v.put(v.PV+0x21c, 13); v.put(v.G, n.bits(20.))
        elif name == 'duration': v.put(v.G, n.bits(30.))
    v.hook = release_mutation; v.prefix()
    assert ('duration', 0x555, 13) in v.events
    assert v.get(v.W+0x1cc) == v.get(v.W+0x1d0) == n.bits(20.1)
    assert v.get(v.W+0x1d8) == n.bits(30.25)
    keep(v)
    # Sound callback changes time and current weapon pev before independent pulse gate.
    v = Frame(); v.put(0x2a258, n.bits(-1.)); v.put(0x2a25c, n.bits(19.))
    def sound_mutation(v, name):
        if name == 'sound': v.put(v.W+4, 0x2a000); v.put(v.G, n.bits(20.))
    v.hook = sound_mutation; v.prefix(); check_bullet(v)
    assert v.get(0x2a258) == n.bits(22.) and v.get(0x2a25c) == n.bits(20.1)
    assert v.get(v.WP+0x258) == v.get(v.WP+0x25c) == n.bits(9.)
    keep(v)
    # Eye/aim/bullet callbacks may change owner/state: there is no repeated input guard.
    v = Frame()
    for at, val in [(0x28000, v.PT), (0x28004, 0x29000), (0x2a288, 0x12345678)]: v.put(at, val)
    def bullet_mutation(v, name):
        if name == 'eye': v.put(v.W+0x160, 0x28000)
        elif name == 'aim': v.put(v.W+0x1f8, 0, 1); v.put(v.PV+0x184, 0)
        elif name == 'bullet': v.put(v.G, n.bits(40.)); v.put(v.W+4, 0x2b000)
    v.hook = bullet_mutation; v.prefix()
    check_bullet(v, owner=0x28000, attacker=0x29000, seed=0x12345678)
    assert v.get(v.W+0x1f8, 1) == 0 and v.get(0x2b25c) == n.bits(40.1)
    keep(v)
    return {'cases': cases, 'steps': steps, 'target_executed': False,
            'scope': 'bounded ItemPostFrame active prefix [0x10023900,0x10023bb1); stop before common motion; external calls mocked; not full frame equivalence'}


if __name__ == '__main__': print(json.dumps(run(), indent=2))
