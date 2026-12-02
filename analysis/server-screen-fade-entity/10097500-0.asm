
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10097500 <.text+0x96500>:
10097500:	55                   	push   ebp
10097501:	8b ec                	mov    ebp,esp
10097503:	53                   	push   ebx
10097504:	56                   	push   esi
10097505:	57                   	push   edi
10097506:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10097509:	8b d9                	mov    ebx,ecx
1009750b:	be a4 19 1c 10       	mov    esi,0x101c19a4
10097510:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10097513:	8b c2                	mov    eax,edx
10097515:	8a 08                	mov    cl,BYTE PTR [eax]
10097517:	3a 0e                	cmp    cl,BYTE PTR [esi]
10097519:	75 1a                	jne    0x10097535
1009751b:	84 c9                	test   cl,cl
1009751d:	74 12                	je     0x10097531
1009751f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10097522:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
10097525:	75 0e                	jne    0x10097535
10097527:	83 c0 02             	add    eax,0x2
1009752a:	83 c6 02             	add    esi,0x2
1009752d:	84 c9                	test   cl,cl
1009752f:	75 e4                	jne    0x10097515
10097531:	33 c0                	xor    eax,eax
10097533:	eb 05                	jmp    0x1009753a
10097535:	1b c0                	sbb    eax,eax
10097537:	83 c8 01             	or     eax,0x1
1009753a:	85 c0                	test   eax,eax
1009753c:	75 2c                	jne    0x1009756a
1009753e:	ff 77 08             	push   DWORD PTR [edi+0x8]
10097541:	e8 a6 80 0d 00       	call   0x1016f5ec
10097546:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10097549:	83 c4 04             	add    esp,0x4
1009754c:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1009754f:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10097554:	f3 0f 11 80 dc 01 00 	movss  DWORD PTR [eax+0x1dc],xmm0
1009755b:	00 
1009755c:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10097563:	5f                   	pop    edi
10097564:	5e                   	pop    esi
10097565:	5b                   	pop    ebx
10097566:	5d                   	pop    ebp
10097567:	c2 04 00             	ret    0x4
1009756a:	b8 d8 1a 1c 10       	mov    eax,0x101c1ad8
1009756f:	90                   	nop
10097570:	8a 0a                	mov    cl,BYTE PTR [edx]
10097572:	3a 08                	cmp    cl,BYTE PTR [eax]
10097574:	75 1a                	jne    0x10097590
10097576:	84 c9                	test   cl,cl
10097578:	74 12                	je     0x1009758c
1009757a:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
1009757d:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10097580:	75 0e                	jne    0x10097590
10097582:	83 c2 02             	add    edx,0x2
10097585:	83 c0 02             	add    eax,0x2
10097588:	84 c9                	test   cl,cl
1009758a:	75 e4                	jne    0x10097570
1009758c:	33 c0                	xor    eax,eax
1009758e:	eb 05                	jmp    0x10097595
10097590:	1b c0                	sbb    eax,eax
10097592:	83 c8 01             	or     eax,0x1
10097595:	85 c0                	test   eax,eax
10097597:	75 2c                	jne    0x100975c5
10097599:	ff 77 08             	push   DWORD PTR [edi+0x8]
1009759c:	e8 4b 80 0d 00       	call   0x1016f5ec
100975a1:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100975a4:	83 c4 04             	add    esp,0x4
100975a7:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100975aa:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100975af:	f3 0f 11 80 e0 01 00 	movss  DWORD PTR [eax+0x1e0],xmm0
100975b6:	00 
100975b7:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100975be:	5f                   	pop    edi
100975bf:	5e                   	pop    esi
100975c0:	5b                   	pop    ebx
100975c1:	5d                   	pop    ebp
100975c2:	c2 04 00             	ret    0x4
100975c5:	57                   	push   edi
100975c6:	8b cb                	mov    ecx,ebx
100975c8:	e8 d3 65 f7 ff       	call   0x1000dba0
100975cd:	5f                   	pop    edi
100975ce:	5e                   	pop    esi
100975cf:	5b                   	pop    ebx
100975d0:	5d                   	pop    ebp
100975d1:	c2 04 00             	ret    0x4
