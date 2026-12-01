
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075210 <.text+0x74210>:
10075210:	55                   	push   ebp
10075211:	8b ec                	mov    ebp,esp
10075213:	56                   	push   esi
10075214:	57                   	push   edi
10075215:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10075218:	8b f1                	mov    esi,ecx
1007521a:	57                   	push   edi
1007521b:	e8 80 98 f9 ff       	call   0x1000eaa0
10075220:	85 c0                	test   eax,eax
10075222:	75 06                	jne    0x1007522a
10075224:	5f                   	pop    edi
10075225:	5e                   	pop    esi
10075226:	5d                   	pop    ebp
10075227:	c2 04 00             	ret    0x4
1007522a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007522d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075232:	6a 01                	push   0x1
10075234:	68 b0 2d 21 10       	push   0x10212db0
10075239:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007523f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075245:	56                   	push   esi
10075246:	68 0c aa 1b 10       	push   0x101baa0c
1007524b:	85 d2                	test   edx,edx
1007524d:	74 10                	je     0x1007525f
1007524f:	03 c2                	add    eax,edx
10075251:	8b cf                	mov    ecx,edi
10075253:	50                   	push   eax
10075254:	e8 67 5b 0a 00       	call   0x1011adc0
10075259:	5f                   	pop    edi
1007525a:	5e                   	pop    esi
1007525b:	5d                   	pop    ebp
1007525c:	c2 04 00             	ret    0x4
1007525f:	03 01                	add    eax,DWORD PTR [ecx]
10075261:	8b cf                	mov    ecx,edi
10075263:	50                   	push   eax
10075264:	e8 57 5b 0a 00       	call   0x1011adc0
10075269:	5f                   	pop    edi
1007526a:	5e                   	pop    esi
1007526b:	5d                   	pop    ebp
1007526c:	c2 04 00             	ret    0x4
