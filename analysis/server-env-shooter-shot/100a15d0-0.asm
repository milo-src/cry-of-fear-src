
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a15d0 <.text+0xa05d0>:
100a15d0:	55                   	push   ebp
100a15d1:	8b ec                	mov    ebp,esp
100a15d3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a15d8:	56                   	push   esi
100a15d9:	8b f1                	mov    esi,ecx
100a15db:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100a15df:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a15e2:	f3 0f 10 81 b8 01 00 	movss  xmm0,DWORD PTR [ecx+0x1b8]
100a15e9:	00 
100a15ea:	0f 2f c1             	comiss xmm0,xmm1
100a15ed:	0f 87 84 00 00 00    	ja     0x100a1677
100a15f3:	0f 5a c1             	cvtps2pd xmm0,xmm1
100a15f6:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100a15fd:	10 
100a15fe:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100a1602:	f3 0f 11 81 b8 01 00 	movss  DWORD PTR [ecx+0x1b8],xmm0
100a1609:	00 
100a160a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a160d:	8b 91 d4 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d4]
100a1613:	85 d2                	test   edx,edx
100a1615:	74 25                	je     0x100a163c
100a1617:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a161c:	51                   	push   ecx
100a161d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a1624:	6a 03                	push   0x3
100a1626:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a162c:	56                   	push   esi
100a162d:	03 c2                	add    eax,edx
100a162f:	56                   	push   esi
100a1630:	50                   	push   eax
100a1631:	e8 ba 09 06 00       	call   0x10101ff0
100a1636:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1639:	83 c4 14             	add    esp,0x14
100a163c:	8b 89 d8 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d8]
100a1642:	85 c9                	test   ecx,ecx
100a1644:	74 31                	je     0x100a1677
100a1646:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100a1649:	85 c0                	test   eax,eax
100a164b:	74 2a                	je     0x100a1677
100a164d:	3b 05 90 31 22 10    	cmp    eax,DWORD PTR ds:0x10223190
100a1653:	74 22                	je     0x100a1677
100a1655:	51                   	push   ecx
100a1656:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a165d:	6a 03                	push   0x3
100a165f:	56                   	push   esi
100a1660:	50                   	push   eax
100a1661:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a1666:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a166c:	03 c1                	add    eax,ecx
100a166e:	50                   	push   eax
100a166f:	e8 7c 09 06 00       	call   0x10101ff0
100a1674:	83 c4 14             	add    esp,0x14
100a1677:	5e                   	pop    esi
100a1678:	5d                   	pop    ebp
100a1679:	c2 04 00             	ret    0x4
