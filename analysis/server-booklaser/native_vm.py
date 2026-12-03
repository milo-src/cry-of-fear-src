"""Small bounded x86 interpreter for PASS259 actions, adapted from PASS257.

Executes the decoded saved instructions; never loads/runs the target DLL.
Only low SSE lanes used by these bodies are modeled. FP assumes masked
exceptions and round-to-nearest. x87 fixtures use exactly representable sums;
this is not an x87 extended-precision or exception-environment emulator.
Uninitialized memory and unsupported instructions fail closed.
"""
import math
import re
import struct

MASK = 0xffffffff
bits = lambda x: struct.unpack('<I', struct.pack('<f', x))[0]
value = lambda x: struct.unpack('<f', struct.pack('<I', x & MASK))[0]
dbits = lambda x: struct.unpack('<Q', struct.pack('<d', x))[0]
dvalue = lambda x: struct.unpack('<d', struct.pack('<Q', x))[0]


class VM:
    def __init__(self, instructions, successors):
        self.ins, self.nextpc = instructions, successors
        self.r = dict.fromkeys('eax ebx ecx edx esi edi ebp esp xmm0 xmm1'.split(), 0)
        self.r.update(esp=0x8000, ebp=0x9000, esi=0x12345678, edi=0x23456789, ebx=0x3456789a)
        self.mem, self.trace, self.steps, self.st0 = {}, [], 0, None
        self.z = self.c = self.p = False
        self.put(0x8000, 0xdeadbeef)

    def put(self, a, v, n=4):
        for i in range(n): self.mem[(a+i) & MASK] = (v >> (8*i)) & 255

    def get(self, a, n=4):
        return sum(self.mem[(a+i) & MASK] << (8*i) for i in range(n))

    def width(self, x):
        return 1 if x.startswith('BYTE PTR') else 8 if x.startswith('QWORD PTR') else 4

    def address(self, x):
        if 'ds:' in x: return int(x.split('ds:')[1], 16)
        expr = re.search(r'\[(.*?)\]', x)[1]
        total = 0
        for term in re.findall(r'[+-]?[^+-]+', expr):
            sign = -1 if term.startswith('-') else 1
            term = term.lstrip('+-')
            total += sign * (self.r[term] if term in self.r else int(term, 0))
        return total & MASK

    def rd(self, x):
        if x == 'al': return self.r['eax'] & 255
        if '[' in x or 'ds:' in x: return self.get(self.address(x), self.width(x))
        return self.r[x] if x in self.r else int(x, 0) & MASK

    def wr(self, x, v):
        if '[' in x or 'ds:' in x: self.put(self.address(x), v, self.width(x))
        else: self.r[x] = v & (0xffffffffffffffff if x.startswith('xmm') else MASK)

    def call(self, target):
        raise AssertionError(('unmodeled external', hex(target)))

    def run(self, entry, stop=None):
        pc = entry
        while True:
            if pc == stop:
                self.pc = pc
                return self
            assert self.steps < 1000, hex(pc)
            text = self.ins[pc]
            op, _, args = text.partition(' ')
            ps = args.split(',')
            self.steps += 1
            self.trace.append(pc)
            if op == 'ret':
                assert self.get(self.r['esp']) == 0xdeadbeef
                self.r['esp'] += 4 + (int(args, 0) if args else 0)
                return self
            nxt = self.nextpc[pc]
            if op in ('mov', 'movss'): self.wr(ps[0], self.rd(ps[1]))
            elif op == 'lea': self.wr(ps[0], self.address(ps[1]))
            elif op == 'push':
                v = self.rd(args)
                self.r['esp'] -= 4
                self.put(self.r['esp'], v)
            elif op == 'pop':
                self.wr(args, self.get(self.r['esp']))
                self.r['esp'] += 4
            elif op in ('add', 'sub', 'and', 'or'):
                a, b = self.rd(ps[0]), self.rd(ps[1])
                v = a+b if op == 'add' else a-b if op == 'sub' else a&b if op == 'and' else a|b
                self.wr(ps[0], v)
                self.z = (v & MASK) == 0
                self.c = a < b if op == 'sub' else (a+b > MASK if op == 'add' else False)
                self.p = ((v & 255).bit_count() % 2) == 0
            elif op == 'cmp':
                a, b = self.rd(ps[0]), self.rd(ps[1])
                self.z, self.c = a == b, a < b
                self.p = (((a-b) & 255).bit_count() % 2) == 0
            elif op == 'test':
                v = self.rd(ps[0]) & self.rd(ps[1])
                self.z, self.c, self.p = v == 0, False, ((v & 255).bit_count() % 2) == 0
            elif op == 'comiss':
                a, b = value(self.rd(ps[0])), value(self.rd(ps[1]))
                nan = math.isnan(a) or math.isnan(b)
                self.z, self.c, self.p = nan or a == b, nan or a < b, nan
            elif op == 'jmp': nxt = self.rd(args)
            elif op in ('je', 'jne', 'ja', 'jbe'):
                take = self.z if op == 'je' else not self.z if op == 'jne' else self.z or self.c if op == 'jbe' else not self.z and not self.c
                if take: nxt = int(args, 16)
            elif op == 'cvtps2pd': self.wr(ps[0], dbits(value(self.rd(ps[1]))))
            elif op == 'cvtpd2ps': self.wr(ps[0], bits(dvalue(self.rd(ps[1]))))
            elif op == 'addsd': self.wr(ps[0], dbits(dvalue(self.rd(ps[0])) + dvalue(self.rd(ps[1]))))
            elif op == 'addss': self.wr(ps[0], bits(value(self.rd(ps[0])) + value(self.rd(ps[1]))))
            elif op == 'fadd':
                assert self.st0 is not None
                self.st0 += value(self.rd(args))
            elif op == 'fstp':
                assert self.st0 is not None
                self.wr(args, bits(self.st0))
                self.st0 = None
            elif op == 'call': self.call(self.rd(args))
            else: raise AssertionError((hex(pc), text))
            pc = nxt
