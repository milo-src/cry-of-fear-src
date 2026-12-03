
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100947c0 <.text+0x937c0>:
100947c0:	55                   	push   ebp
100947c1:	8b ec                	mov    ebp,esp
100947c3:	83 e4 f8             	and    esp,0xfffffff8
100947c6:	83 ec 14             	sub    esp,0x14
100947c9:	56                   	push   esi
100947ca:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100947cd:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100947d1:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100947d6:	0f 28 c8             	movaps xmm1,xmm0
100947d9:	f3 0f 10 5e 08       	movss  xmm3,DWORD PTR [esi+0x8]
100947de:	f3 0f 59 c8          	mulss  xmm1,xmm0
100947e2:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100947e8:	0f 28 c2             	movaps xmm0,xmm2
100947eb:	f3 0f 59 c2          	mulss  xmm0,xmm2
100947ef:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
100947f5:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
100947fb:	f3 0f 58 c8          	addss  xmm1,xmm0
100947ff:	0f 28 c3             	movaps xmm0,xmm3
10094802:	f3 0f 59 c3          	mulss  xmm0,xmm3
10094806:	f3 0f 58 c8          	addss  xmm1,xmm0
1009480a:	0f 5a c1             	cvtps2pd xmm0,xmm1
1009480d:	0f 57 c9             	xorps  xmm1,xmm1
10094810:	66 0f 2e c8          	ucomisd xmm1,xmm0
10094814:	77 06                	ja     0x1009481c
10094816:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1009481a:	eb 05                	jmp    0x10094821
1009481c:	e8 cf 3c 06 00       	call   0x100f84f0
10094821:	0f 57 c9             	xorps  xmm1,xmm1
10094824:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10094828:	0f 2e 0d ec cc 13 10 	ucomiss xmm1,DWORD PTR ds:0x1013ccec
1009482f:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
10094835:	d9 44 24 08          	fld    DWORD PTR [esp+0x8]
10094839:	9f                   	lahf
1009483a:	f6 c4 44             	test   ah,0x44
1009483d:	7b 38                	jnp    0x10094877
1009483f:	f3 0f 10 05 f0 cc 13 	movss  xmm0,DWORD PTR ds:0x1013ccf0
10094846:	10 
10094847:	f3 0f 5e c1          	divss  xmm0,xmm1
1009484b:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10094851:	f3 0f 59 c8          	mulss  xmm1,xmm0
10094855:	f3 0f 11 0e          	movss  DWORD PTR [esi],xmm1
10094859:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1009485f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10094863:	f3 0f 11 4e 04       	movss  DWORD PTR [esi+0x4],xmm1
10094868:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
1009486e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10094872:	f3 0f 11 4e 08       	movss  DWORD PTR [esi+0x8],xmm1
10094877:	5e                   	pop    esi
10094878:	8b e5                	mov    esp,ebp
1009487a:	5d                   	pop    ebp
1009487b:	c3                   	ret
