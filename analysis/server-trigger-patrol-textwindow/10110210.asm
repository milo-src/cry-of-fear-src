
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110210 <.text+0x10f210>:
10110210:	55                   	push   ebp
10110211:	8b ec                	mov    ebp,esp
10110213:	56                   	push   esi
10110214:	57                   	push   edi
10110215:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10110218:	8b f1                	mov    esi,ecx
1011021a:	57                   	push   edi
1011021b:	e8 a0 28 ff ff       	call   0x10102ac0
10110220:	85 c0                	test   eax,eax
10110222:	75 06                	jne    0x1011022a
10110224:	5f                   	pop    edi
10110225:	5e                   	pop    esi
10110226:	5d                   	pop    ebp
10110227:	c2 04 00             	ret    0x4
1011022a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011022d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110232:	6a 01                	push   0x1
10110234:	68 70 a2 21 10       	push   0x1021a270
10110239:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011023f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10110245:	56                   	push   esi
10110246:	68 54 36 1e 10       	push   0x101e3654
1011024b:	85 d2                	test   edx,edx
1011024d:	74 10                	je     0x1011025f
1011024f:	03 c2                	add    eax,edx
10110251:	8b cf                	mov    ecx,edi
10110253:	50                   	push   eax
10110254:	e8 67 ab 00 00       	call   0x1011adc0
10110259:	5f                   	pop    edi
1011025a:	5e                   	pop    esi
1011025b:	5d                   	pop    ebp
1011025c:	c2 04 00             	ret    0x4
1011025f:	03 01                	add    eax,DWORD PTR [ecx]
10110261:	8b cf                	mov    ecx,edi
10110263:	50                   	push   eax
10110264:	e8 57 ab 00 00       	call   0x1011adc0
10110269:	5f                   	pop    edi
1011026a:	5e                   	pop    esi
1011026b:	5d                   	pop    ebp
1011026c:	c2 04 00             	ret    0x4
