
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c370 <.text+0x3b370>:
1003c370:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c375:	56                   	push   esi
1003c376:	8b f1                	mov    esi,ecx
1003c378:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003c37c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003c383:	00 
1003c384:	0f 2f c1             	comiss xmm0,xmm1
1003c387:	0f 87 91 00 00 00    	ja     0x1003c41e
1003c38d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003c394:	00 
1003c395:	0f 2f c1             	comiss xmm0,xmm1
1003c398:	0f 87 80 00 00 00    	ja     0x1003c41e
1003c39e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003c3a5:	75 77                	jne    0x1003c41e
1003c3a7:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003c3ae:	75 6e                	jne    0x1003c41e
1003c3b0:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003c3b7:	75 65                	jne    0x1003c41e
1003c3b9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003c3bf:	0f 57 c0             	xorps  xmm0,xmm0
1003c3c2:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
1003c3c9:	73 53                	jae    0x1003c41e
1003c3cb:	8b 01                	mov    eax,DWORD PTR [ecx]
1003c3cd:	51                   	push   ecx
1003c3ce:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
1003c3d5:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003c3d8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c3de:	8b ce                	mov    ecx,esi
1003c3e0:	6a 00                	push   0x0
1003c3e2:	6a 01                	push   0x1
1003c3e4:	6a 0b                	push   0xb
1003c3e6:	c7 40 78 40 8b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8b40
1003c3ed:	8b 06                	mov    eax,DWORD PTR [esi]
1003c3ef:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003c3f5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c3fa:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c3fe:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003c405:	10 
1003c406:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003c40d:	00 
1003c40e:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003c415:	00 
1003c416:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003c41d:	00 
1003c41e:	5e                   	pop    esi
1003c41f:	c3                   	ret
