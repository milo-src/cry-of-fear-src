"""Original decoded x86 for three full behavior bodies; all callbacks explicit mocks.

Reuses immutable PASS257 interpreter with two local low-lane SSE extensions.
No DLL execution, gameplay simulation or caller/callee equivalence claim.
FP assertions assume masked exceptions and round-to-nearest.
"""
from pathlib import Path
import hashlib
import importlib.util
import itertools
import json
import math
import re

P = Path(__file__).resolve().parent
VM_PATH = P.parent / 'server-customdecal-senders/native_vm.py'
VM_SHA = '7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
assert hashlib.sha256(VM_PATH.read_bytes()).hexdigest() == VM_SHA
spec = importlib.util.spec_from_file_location('booksimon_behavior_vm', VM_PATH)
n = importlib.util.module_from_spec(spec); spec.loader.exec_module(n)
ENTRIES = [0x10024860, 0x100249d0, 0x10024ca0]
for entry in ENTRIES:
    body = {}
    for line in (P / f'{entry:08x}.asm').read_text().splitlines():
        parts = line.split('\t')
        if len(parts) >= 3 and re.fullmatch('[0-9a-f]{8}:', parts[0]):
            body[int(parts[0][:-1], 16)] = ' '.join(parts[2].split())
    order = sorted(body)
    n.ins.update(body); n.nextpc.update(zip(order, order[1:]+[order[-1]+1]))
EXT = {pc for pc, text in n.ins.items() if text.split()[0] in ['addsd', 'cvtpd2ps']}
ENDS = {pc for pc, text in n.ins.items() if text.startswith('ret')} | {0x100c0430}


class VM(n.VM):
    M, V, G, VT, AV, AE, AP, AT, OE, OP, OT = [0x20000, 0x21000, 0x22000, 0x23000, 0x40000, 0x41000, 0x42000, 0x43000, 0x44000, 0x45000, 0x46000]
    def __init__(self):
        super().__init__(); self.r['ecx'] = self.M
        self.events = []; self.hook = None; self.handle = False; self.isplayer = True
        self.offset_result = 0; self.sequence = 7; self.corpse_health = 2.5
        for at, x in [(self.M, self.VT), (self.M+4, self.V), (0x10223188, self.G),
                      (self.G, n.bits(10.)), (self.G+0x98, 0x50000),
                      (self.M+0x2ec, 0), (self.M+0x180, 0x20), (self.M+0x200, 0),
                      (self.M+0x218, 1), (self.M+0x214, 99), (self.M+0xfc, 0),
                      (self.M+0x7c, 0x1234), (self.V, 0x10),
                      (self.V+0x20c, 0x888), (self.V+0x19c, self.OE), (self.V+0x1a8, 0),
                      (self.V+0x164, n.bits(-100.)), (self.V+0x168, 0),
                      (self.V+0x248, 0), (self.V+0x160, 0), (self.V+0x1b8, n.bits(9.)),
                      (self.V+0x12c, 7), (self.V+0x134, n.bits(.5)),
                      (self.AV+0x20c, self.AE), (self.AE+0x7c, self.AP), (self.AP, self.AT),
                      (self.AP+0x670, 2), (self.AP+0x674, 3), (self.AT+0xd0, 0x7100d0),
                      (self.OE+0x7c, self.OP), (self.OP, self.OT), (self.OT+0x54, 0x710054),
                      (self.VT+0x144, 0x710144), (self.VT+0x1c0, 0x7101c0),
                      (0x10226490, 77), (0x101ab020, n.bits(-99.))]: self.put(at, x)
        self.put(0x101ab018, n.doublebits(6.9), 8)
        for off in [0, 4, 8, 0x10, 0x20, 0x3c, 0x5c, 0x64]: self.put(0x10223000+off, 0x700000+off)
        for i, x in enumerate([0x10024cfc, 0x10024cee, 0x10024cf5, 0x10024d03]): self.put(0x10024d88+4*i, x)
        for i, x in enumerate([0,3,1,1]+[3]*25+[2]): self.put(0x10024d98+i, x, 1)

    def call(self, target):
        arg = lambda i: self.get(self.r['esp']+4*i)
        name, args, cleanup, result = '', [], 0, 0xabcdef
        if target == 0x1008ac70:  # pinned original XOR EAX,EAX; RET4, not a configurable gib policy
            name, args, cleanup, result = 'shouldgib', [arg(0)], 4, 0
        elif target == 0x10087940: raise AssertionError('original false ShouldGib cannot reach GibMonster')
        elif target == 0x70005c: name, args, result = 'offset', [arg(0)], self.offset_result
        elif target == 0x7100d0:
            assert self.r['ecx'] == self.AP
            name, result = 'isplayer', int(self.isplayer)
        elif target == 0x100befc0:
            assert self.r['ecx'] == self.M
            name, args, cleanup = 'reward', [arg(0), arg(1)], 8
        elif target == 0x100fc9f0: name, args = 'sound', [arg(i) for i in range(7)]
        elif target == 0x710054:
            assert self.r['ecx'] == self.OP
            name, args, cleanup = 'owner', [arg(0)], 4
        elif target == 0x710144:
            assert self.r['ecx'] == self.M
            name = 'corpse'; self.put(self.get(self.M+4)+0x164, n.bits(self.corpse_health))
        elif target == 0x10017780:
            assert self.r['ecx'] == self.M+0x184
            name, result = 'handle', int(self.handle)
        elif target == 0x1000e950:
            assert self.r['ecx'] == self.M
            name, args, cleanup, result = 'lookup', [arg(0)], 4, self.sequence & n.MASK
        elif target in [0x1000e9e0, 0x7101c0]:
            assert self.r['ecx'] == self.M
            name = 'reset' if target == 0x1000e9e0 else 'yaw'
        elif target == 0x70003c: name, args = 'alert', [arg(i) for i in range(4)]
        elif target == 0x700000: name, args = 'begin', [arg(i) for i in range(4)]
        elif target == 0x700004: name = 'end'
        elif target == 0x700064: name, args, result = 'index', [arg(0)], 0x1234
        elif target in [0x700008, 0x700010, 0x700020]:
            name, args = {0x700008:'byte', 0x700010:'short', 0x700020:'string'}[target], [arg(0)]
        else: raise AssertionError(('unmodeled external', hex(target)))
        self.events.append((name, *args)); self.r['eax'] = result
        if self.hook: self.hook(self, name)
        self.r['esp'] += cleanup

    def entry(self, entry, args=()):
        saved = {k:self.r[k] for k in ['esp','ebp','ebx','esi','edi']}
        for i, x in enumerate(args): self.put(0x8004+4*i, x & n.MASK)
        pc = entry
        while True:
            super().run(pc, ENDS | EXT)
            pc = self.pc
            if pc not in EXT: break
            text = n.ins[pc]; op, rest = text.split(' ', 1); dest, source = rest.split(',')
            self.steps += 1; self.trace.append(pc)
            if op == 'addsd': self.wr(dest, n.doublebits(n.doublevalue(self.rd(dest)) + n.doublevalue(self.rd(source))))
            else: self.wr(dest, n.bits(n.doublevalue(self.rd(source))))
            pc = n.nextpc[pc]
        assert {k:self.r[k] for k in saved} == saved
        assert self.get(0x8000) == 0xdeadbeef
        if pc == 0x100c0430:
            assert self.r['ecx'] == self.M
            self.events.append(('base_think_tail',))
        else:
            assert n.ins[pc] == ('ret 0x8' if entry == 0x10024860 else 'ret 0x4')
            self.steps += 1; self.trace.append(pc)
        return self


def run():
    cases = steps = 0
    def keep(v):
        nonlocal cases, steps
        cases += 1; steps += v.steps
    nullsound = ('sound', 0x888, 1, 0x101a4068, n.bits(1.), n.bits(.8), 0, 100)
    burn = ('sound', 0x888, 3, 0x101a8ac8, n.bits(.3), n.bits(.8), 0, 100)
    ignite = ('sound', 0x888, 2, 0x101aaff4, n.bits(1.), n.bits(.8), 0, 100)
    # Repeat-death early guard never dereferences NULL attacker and never calls GibMonster.
    for policy in [0, 1, 2, -1]:
        v = VM(); v.put(v.M+0x2ec, 0x180); v.entry(0x10024860, [0, policy])
        assert v.events == [('shouldgib', policy & n.MASK)]
        keep(v)
    # Attacker conversions/predicate, wraparound credit, all gib-policy values and health gates.
    for mode, rewardbit, health, policy in itertools.product(['valid','noedict','noprivate','notplayer'], [0,0x4000000], [-100.,-99.,0.,float('nan'),float('inf'),float('-inf')], [0,2]):
        v = VM(); v.put(v.M+0x200, rewardbit); v.put(v.V+0x164, n.bits(health))
        if mode == 'noedict': v.put(v.AV+0x20c, 0)
        elif mode == 'noprivate': v.put(v.AE+0x7c, 0)
        elif mode == 'notplayer': v.isplayer = False
        v.entry(0x10024860, [v.AV, policy])
        prefix = [('isplayer',), ('reward', 0x50010, v.AP)] if mode == 'valid' else [('offset',0)] if mode == 'noedict' else [('isplayer',)] if mode == 'notplayer' else []
        assert v.events == prefix + [nullsound, ('owner',v.V), ('shouldgib',policy)]
        assert v.get(v.AP+0x670) == 2 + int(mode == 'valid' and rewardbit != 0)
        assert v.get(v.AP+0x674) == 3 + int(mode == 'valid' and rewardbit == 0)
        assert v.get(v.M+0x2ec) == 0x80 and v.get(v.M+0x180) == 0x120 and v.get(v.M+0x228) == 8
        assert v.get(v.V+0x164) == (0 if health < -99 else n.bits(health))
        assert v.get(v.M+0x7c) == 0x1234
        keep(v)
    v = VM(); v.put(v.AP+0x674, 0xffffffff); v.put(v.V+0x1a8, 0x20)
    def credit_hook(v, name):
        if name == 'reward': assert v.get(v.M+0x2ec) == 0 and v.get(v.AP+0x674) == 0
        if name == 'corpse': assert v.get(v.M+0x7c) == 0
    v.hook = credit_hook; v.entry(0x10024860,[v.AV,1])
    assert v.get(v.V+0x164) == n.bits(2.5) and v.get(v.M+0x7c) == 0
    keep(v)
    # Both attacker and owner use engine offset-zero fallback; private result remains checked.
    v = VM(); v.put(v.AV+0x20c,0); v.put(v.V+0x19c,0); v.offset_result = v.AE
    v.put(v.AT+0x54,0x710054)
    # Avoid pretending the attacker object is the owner: return distinct fallback on second call.
    def fallback(v,name):
        if name == 'offset' and sum(e[0]=='offset' for e in v.events)==2: v.r['eax']=v.OE
    v.hook=fallback; v.entry(0x10024860,[v.AV,0])
    assert [e[0] for e in v.events] == ['offset','isplayer','reward','sound','offset','owner','shouldgib']
    keep(v)
    particles = []
    for resource in [0x101aaf98,0x101aafac,0x101aafc4,0x101aafdc]:
        particles += [('begin',2,77,0,0),('index',0x888),('short',0x1234),('string',resource),('byte',0),('string',0x101aaf68),('short',3),('end',)]
    for ideal, latch, handle, deadline in itertools.product([0,1,22], [0,1,2,0xffffffff], [False,True], [9.,10.,11.,float('nan')]):
        v=VM();v.handle=handle;v.put(v.M+0x218,ideal);v.put(v.V+0x248,latch);v.put(v.V+0x1b8,n.bits(deadline));v.entry(0x100249d0)
        initial = latch==0 and handle
        loop = latch!=0 and 10 > deadline
        expected = ([('handle',)] if latch==0 else []) + (particles+[burn,ignite] if initial else [burn] if loop else []) + [('base_think_tail',)]
        assert v.events==expected
        assert v.get(v.M+0x218)==(22 if ideal==1 else ideal)
        assert v.get(v.V+0x248)==(1 if initial else latch)
        assert v.get(v.V+0x160)==(68 if initial else 0)
        if initial or loop: assert v.get(v.V+0x1b8)==n.bits(16.9)
        keep(v)
    # Callback mutations are read afresh: initial effects latch precedes callbacks;
    # each packet re-resolves entity index; the deadline is set after both sounds.
    v=VM();v.handle=True
    def effects_hook(v,name):
        if name=='begin': assert v.get(v.V+0x248)==1 and v.get(v.V+0x160)==68
        if name=='end':v.put(v.V+0x20c,v.get(v.V+0x20c)+1)
        if name=='sound':v.put(v.G,n.bits(20.))
    v.hook=effects_hook;v.entry(0x100249d0)
    assert [e[1] for e in v.events if e[0]=='index']==[0x888,0x889,0x88a,0x88b]
    assert v.get(v.V+0x1b8)==n.bits(26.9)
    keep(v)
    # Verify both unordered operands of the strict sound-repeat gate.
    for now in [9.,10.,11.,float('nan'),float('inf'),float('-inf')]:
        v=VM();v.put(v.G,n.bits(now));v.put(v.V+0x248,1);v.put(v.V+0x1b8,n.bits(10.));v.entry(0x100249d0)
        assert v.events==([burn] if now>10 else [])+[('base_think_tail',)]
        if now>10:assert v.get(v.V+0x1b8)==n.bits(now+6.9)
        keep(v)
    # Observable one-ULP difference from replacing the original double6.9 with float6.9.
    for now,expected,wrong in [(0xc10e6666,0xbffffffd,0xbffffffc),(0x38e6afcd,0x40dccdb3,0x40dccdb4)]:
        v=VM();v.put(v.G,now);v.put(v.V+0x248,1);v.put(v.V+0x1b8,n.bits(-100.));v.entry(0x100249d0)
        assert v.get(v.V+0x1b8)==expected and expected!=wrong
        assert n.bits(n.value(now)+n.value(n.bits(6.9)))==wrong
        keep(v)
    # All dispatch bytes and out-of-range signed values; original requested activity stored.
    requested = list(range(33)) + [-1,-2147483648,2147483647]
    for activity, sequence, loops, same in itertools.product(requested, [-2,-1,0,7], [0,1], [False,True]):
        v=VM();v.sequence=sequence;v.put(v.M+0xfc,loops);v.put(v.V+0x12c,sequence & n.MASK if same else 99)
        v.entry(0x10024ca0,[activity]); mapped={1:22,3:48,4:48,30:31}.get(activity,activity)&n.MASK
        expected=[('lookup',mapped)]+([('reset',),('yaw',)] if sequence>=0 else [('alert',1,0x101aaefc,0x50010,activity&n.MASK)])
        assert v.events==expected and v.get(v.M+0x214)==activity&n.MASK and v.get(v.M+0x218)==22
        assert v.get(v.V+0x12c)==max(sequence,0)
        assert v.get(v.V+0x134)==(0 if sequence>=0 and (not same or not loops) else n.bits(.5))
        keep(v)
    for frags in [0.,-0.,1.,-1.,float('inf'),float('-inf'),float('nan')]:
        v=VM();v.put(v.V+0x168,n.bits(frags));v.entry(0x10024ca0,[3])
        assert bool(v.events)==(frags==0.)
        if frags!=0.: assert v.get(v.M+0x214)==99 and v.get(v.M+0x218)==1
        keep(v)
    # Lookup callbacks change frags/pev: entry gate is not repeated; stores use fresh pev.
    for result in [-1,7]:
        v=VM();v.sequence=result
        for at,x in [(0x31000,0x20),(0x3112c,99),(0x31134,n.bits(.75))]:v.put(at,x)
        def late(v,name):
            if name=='lookup':v.put(v.M+4,0x31000);v.put(v.V+0x168,n.bits(1.))
        v.hook=late;v.entry(0x10024ca0,[4])
        assert v.get(0x3112c)==max(result,0) and v.get(v.M+0x214)==4
        if result<0:assert ('alert',1,0x101aaefc,0x50020,4) in v.events
        keep(v)
    return {'cases':cases,'steps':steps,'bodies':3,'target_executed':False,
            'scope':'three full native wrapper bodies; engine/base/animation/handle/reward callbacks explicitly mocked; original ShouldGib fixed false; masked nearest FP',
            'shared_vm':{'path':'analysis/server-customdecal-senders/native_vm.py','sha256':VM_SHA}}


if __name__=='__main__':print(json.dumps(run(),indent=2))
