
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100404b0 <.text+0x3f4b0>:
100404b0:	55                   	push   ebp
100404b1:	8b ec                	mov    ebp,esp
100404b3:	83 e4 f8             	and    esp,0xfffffff8
100404b6:	83 ec 50             	sub    esp,0x50
100404b9:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100404bc:	0f 57 c9             	xorps  xmm1,xmm1
100404bf:	56                   	push   esi
100404c0:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100404c3:	57                   	push   edi
100404c4:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100404ca:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100404cd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100404d1:	f3 0f 58 c1          	addss  xmm0,xmm1
100404d5:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100404db:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
100404e0:	f3 0f 58 c1          	addss  xmm0,xmm1
100404e4:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100404ea:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100404ef:	8d 44 24 20          	lea    eax,[esp+0x20]
100404f3:	f3 0f 58 05 28 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9728
100404fa:	10 
100404fb:	50                   	push   eax
100404fc:	51                   	push   ecx
100404fd:	6a 02                	push   0x2
100404ff:	6a 00                	push   0x0
10040501:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
10040507:	8d 44 24 18          	lea    eax,[esp+0x18]
1004050b:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1004050f:	f3 0f 58 c1          	addss  xmm0,xmm1
10040513:	50                   	push   eax
10040514:	8d 44 24 28          	lea    eax,[esp+0x28]
10040518:	50                   	push   eax
10040519:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1004051f:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
10040524:	f3 0f 58 c1          	addss  xmm0,xmm1
10040528:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1004052e:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10040533:	f3 0f 58 05 28 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9728
1004053a:	10 
1004053b:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
10040541:	e8 9a a2 0d 00       	call   0x1011a7e0
10040546:	8b 7d 14             	mov    edi,DWORD PTR [ebp+0x14]
10040549:	83 c4 18             	add    esp,0x18
1004054c:	85 ff                	test   edi,edi
1004054e:	74 66                	je     0x100405b6
10040550:	f3 0f 10 4c 24 38    	movss  xmm1,DWORD PTR [esp+0x38]
10040556:	0f 57 c0             	xorps  xmm0,xmm0
10040559:	f3 0f 10 54 24 34    	movss  xmm2,DWORD PTR [esp+0x34]
1004055f:	f3 0f 5c c8          	subss  xmm1,xmm0
10040563:	f3 0f 5c d0          	subss  xmm2,xmm0
10040567:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
1004056d:	f3 0f 5c 05 28 97 1a 	subss  xmm0,DWORD PTR ds:0x101a9728
10040574:	10 
10040575:	f3 0f 5c 4e 04       	subss  xmm1,DWORD PTR [esi+0x4]
1004057a:	f3 0f 5c 16          	subss  xmm2,DWORD PTR [esi]
1004057e:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
10040583:	f3 0f 59 c9          	mulss  xmm1,xmm1
10040587:	f3 0f 59 d2          	mulss  xmm2,xmm2
1004058b:	f3 0f 59 c0          	mulss  xmm0,xmm0
1004058f:	f3 0f 58 ca          	addss  xmm1,xmm2
10040593:	f3 0f 58 c8          	addss  xmm1,xmm0
10040597:	0f 5a c1             	cvtps2pd xmm0,xmm1
1004059a:	0f 57 c9             	xorps  xmm1,xmm1
1004059d:	66 0f 2e c8          	ucomisd xmm1,xmm0
100405a1:	77 06                	ja     0x100405a9
100405a3:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100405a7:	eb 05                	jmp    0x100405ae
100405a9:	e8 e2 b8 12 00       	call   0x1016be90
100405ae:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100405b2:	f3 0f 11 07          	movss  DWORD PTR [edi],xmm0
100405b6:	83 7c 24 24 00       	cmp    DWORD PTR [esp+0x24],0x0
100405bb:	75 0f                	jne    0x100405cc
100405bd:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100405c4:	10 
100405c5:	0f 2f 44 24 30       	comiss xmm0,DWORD PTR [esp+0x30]
100405ca:	76 1a                	jbe    0x100405e6
100405cc:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100405cf:	85 c0                	test   eax,eax
100405d1:	74 20                	je     0x100405f3
100405d3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100405d6:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100405dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100405e1:	3b 48 74             	cmp    ecx,DWORD PTR [eax+0x74]
100405e4:	75 0d                	jne    0x100405f3
100405e6:	b8 02 00 00 00       	mov    eax,0x2
100405eb:	5f                   	pop    edi
100405ec:	5e                   	pop    esi
100405ed:	8b e5                	mov    esp,ebp
100405ef:	5d                   	pop    ebp
100405f0:	c2 10 00             	ret    0x10
100405f3:	5f                   	pop    edi
100405f4:	33 c0                	xor    eax,eax
100405f6:	5e                   	pop    esi
100405f7:	8b e5                	mov    esp,ebp
100405f9:	5d                   	pop    ebp
100405fa:	c2 10 00             	ret    0x10
