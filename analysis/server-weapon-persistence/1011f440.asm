
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f440 <.text+0x11e440>:
1011f440:	55                   	push   ebp
1011f441:	8b ec                	mov    ebp,esp
1011f443:	56                   	push   esi
1011f444:	57                   	push   edi
1011f445:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f448:	8b f1                	mov    esi,ecx
1011f44a:	57                   	push   edi
1011f44b:	e8 90 f9 ff ff       	call   0x1011ede0
1011f450:	85 c0                	test   eax,eax
1011f452:	75 06                	jne    0x1011f45a
1011f454:	5f                   	pop    edi
1011f455:	5e                   	pop    esi
1011f456:	5d                   	pop    ebp
1011f457:	c2 04 00             	ret    0x4
1011f45a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f45d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f462:	6a 04                	push   0x4
1011f464:	68 c0 b6 21 10       	push   0x1021b6c0
1011f469:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f46f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f475:	56                   	push   esi
1011f476:	68 94 67 1e 10       	push   0x101e6794
1011f47b:	85 d2                	test   edx,edx
1011f47d:	74 10                	je     0x1011f48f
1011f47f:	03 c2                	add    eax,edx
1011f481:	8b cf                	mov    ecx,edi
1011f483:	50                   	push   eax
1011f484:	e8 37 b9 ff ff       	call   0x1011adc0
1011f489:	5f                   	pop    edi
1011f48a:	5e                   	pop    esi
1011f48b:	5d                   	pop    ebp
1011f48c:	c2 04 00             	ret    0x4
1011f48f:	03 01                	add    eax,DWORD PTR [ecx]
1011f491:	8b cf                	mov    ecx,edi
1011f493:	50                   	push   eax
1011f494:	e8 27 b9 ff ff       	call   0x1011adc0
1011f499:	5f                   	pop    edi
1011f49a:	5e                   	pop    esi
1011f49b:	5d                   	pop    ebp
1011f49c:	c2 04 00             	ret    0x4
