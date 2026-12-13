
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f380 <.text+0x11e380>:
1011f380:	55                   	push   ebp
1011f381:	8b ec                	mov    ebp,esp
1011f383:	56                   	push   esi
1011f384:	57                   	push   edi
1011f385:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f388:	8b f1                	mov    esi,ecx
1011f38a:	57                   	push   edi
1011f38b:	e8 50 fa ff ff       	call   0x1011ede0
1011f390:	85 c0                	test   eax,eax
1011f392:	75 06                	jne    0x1011f39a
1011f394:	5f                   	pop    edi
1011f395:	5e                   	pop    esi
1011f396:	5d                   	pop    ebp
1011f397:	c2 04 00             	ret    0x4
1011f39a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f39d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f3a2:	6a 05                	push   0x5
1011f3a4:	68 90 b5 21 10       	push   0x1021b590
1011f3a9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f3af:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f3b5:	56                   	push   esi
1011f3b6:	68 c4 67 1e 10       	push   0x101e67c4
1011f3bb:	85 d2                	test   edx,edx
1011f3bd:	74 10                	je     0x1011f3cf
1011f3bf:	03 c2                	add    eax,edx
1011f3c1:	8b cf                	mov    ecx,edi
1011f3c3:	50                   	push   eax
1011f3c4:	e8 f7 b9 ff ff       	call   0x1011adc0
1011f3c9:	5f                   	pop    edi
1011f3ca:	5e                   	pop    esi
1011f3cb:	5d                   	pop    ebp
1011f3cc:	c2 04 00             	ret    0x4
1011f3cf:	03 01                	add    eax,DWORD PTR [ecx]
1011f3d1:	8b cf                	mov    ecx,edi
1011f3d3:	50                   	push   eax
1011f3d4:	e8 e7 b9 ff ff       	call   0x1011adc0
1011f3d9:	5f                   	pop    edi
1011f3da:	5e                   	pop    esi
1011f3db:	5d                   	pop    ebp
1011f3dc:	c2 04 00             	ret    0x4
