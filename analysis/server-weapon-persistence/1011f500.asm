
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f500 <.text+0x11e500>:
1011f500:	55                   	push   ebp
1011f501:	8b ec                	mov    ebp,esp
1011f503:	56                   	push   esi
1011f504:	57                   	push   edi
1011f505:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f508:	8b f1                	mov    esi,ecx
1011f50a:	57                   	push   edi
1011f50b:	e8 d0 f8 ff ff       	call   0x1011ede0
1011f510:	85 c0                	test   eax,eax
1011f512:	75 06                	jne    0x1011f51a
1011f514:	5f                   	pop    edi
1011f515:	5e                   	pop    esi
1011f516:	5d                   	pop    ebp
1011f517:	c2 04 00             	ret    0x4
1011f51a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f51d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f522:	6a 01                	push   0x1
1011f524:	68 20 b7 21 10       	push   0x1021b720
1011f529:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f52f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f535:	56                   	push   esi
1011f536:	68 b0 67 1e 10       	push   0x101e67b0
1011f53b:	85 d2                	test   edx,edx
1011f53d:	74 10                	je     0x1011f54f
1011f53f:	03 c2                	add    eax,edx
1011f541:	8b cf                	mov    ecx,edi
1011f543:	50                   	push   eax
1011f544:	e8 77 b8 ff ff       	call   0x1011adc0
1011f549:	5f                   	pop    edi
1011f54a:	5e                   	pop    esi
1011f54b:	5d                   	pop    ebp
1011f54c:	c2 04 00             	ret    0x4
1011f54f:	03 01                	add    eax,DWORD PTR [ecx]
1011f551:	8b cf                	mov    ecx,edi
1011f553:	50                   	push   eax
1011f554:	e8 67 b8 ff ff       	call   0x1011adc0
1011f559:	5f                   	pop    edi
1011f55a:	5e                   	pop    esi
1011f55b:	5d                   	pop    ebp
1011f55c:	c2 04 00             	ret    0x4
