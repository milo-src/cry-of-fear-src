
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f3e0 <.text+0x11e3e0>:
1011f3e0:	55                   	push   ebp
1011f3e1:	8b ec                	mov    ebp,esp
1011f3e3:	56                   	push   esi
1011f3e4:	57                   	push   edi
1011f3e5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f3e8:	8b f1                	mov    esi,ecx
1011f3ea:	57                   	push   edi
1011f3eb:	e8 f0 f9 ff ff       	call   0x1011ede0
1011f3f0:	85 c0                	test   eax,eax
1011f3f2:	75 06                	jne    0x1011f3fa
1011f3f4:	5f                   	pop    edi
1011f3f5:	5e                   	pop    esi
1011f3f6:	5d                   	pop    ebp
1011f3f7:	c2 04 00             	ret    0x4
1011f3fa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f3fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f402:	6a 04                	push   0x4
1011f404:	68 80 b6 21 10       	push   0x1021b680
1011f409:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f40f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f415:	56                   	push   esi
1011f416:	68 8c 67 1e 10       	push   0x101e678c
1011f41b:	85 d2                	test   edx,edx
1011f41d:	74 10                	je     0x1011f42f
1011f41f:	03 c2                	add    eax,edx
1011f421:	8b cf                	mov    ecx,edi
1011f423:	50                   	push   eax
1011f424:	e8 97 b9 ff ff       	call   0x1011adc0
1011f429:	5f                   	pop    edi
1011f42a:	5e                   	pop    esi
1011f42b:	5d                   	pop    ebp
1011f42c:	c2 04 00             	ret    0x4
1011f42f:	03 01                	add    eax,DWORD PTR [ecx]
1011f431:	8b cf                	mov    ecx,edi
1011f433:	50                   	push   eax
1011f434:	e8 87 b9 ff ff       	call   0x1011adc0
1011f439:	5f                   	pop    edi
1011f43a:	5e                   	pop    esi
1011f43b:	5d                   	pop    ebp
1011f43c:	c2 04 00             	ret    0x4
