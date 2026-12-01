
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075270 <.text+0x74270>:
10075270:	55                   	push   ebp
10075271:	8b ec                	mov    ebp,esp
10075273:	56                   	push   esi
10075274:	57                   	push   edi
10075275:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10075278:	8b f1                	mov    esi,ecx
1007527a:	57                   	push   edi
1007527b:	e8 20 98 f9 ff       	call   0x1000eaa0
10075280:	85 c0                	test   eax,eax
10075282:	75 06                	jne    0x1007528a
10075284:	5f                   	pop    edi
10075285:	5e                   	pop    esi
10075286:	5d                   	pop    ebp
10075287:	c2 04 00             	ret    0x4
1007528a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007528d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075292:	6a 01                	push   0x1
10075294:	68 a0 2d 21 10       	push   0x10212da0
10075299:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007529f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100752a5:	56                   	push   esi
100752a6:	68 e0 a9 1b 10       	push   0x101ba9e0
100752ab:	85 d2                	test   edx,edx
100752ad:	74 10                	je     0x100752bf
100752af:	03 c2                	add    eax,edx
100752b1:	8b cf                	mov    ecx,edi
100752b3:	50                   	push   eax
100752b4:	e8 07 5b 0a 00       	call   0x1011adc0
100752b9:	5f                   	pop    edi
100752ba:	5e                   	pop    esi
100752bb:	5d                   	pop    ebp
100752bc:	c2 04 00             	ret    0x4
100752bf:	03 01                	add    eax,DWORD PTR [ecx]
100752c1:	8b cf                	mov    ecx,edi
100752c3:	50                   	push   eax
100752c4:	e8 f7 5a 0a 00       	call   0x1011adc0
100752c9:	5f                   	pop    edi
100752ca:	5e                   	pop    esi
100752cb:	5d                   	pop    ebp
100752cc:	c2 04 00             	ret    0x4
