
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d410 <.text+0x3c410>:
1003d410:	55                   	push   ebp
1003d411:	8b ec                	mov    ebp,esp
1003d413:	83 e4 f0             	and    esp,0xfffffff0
1003d416:	83 ec 1c             	sub    esp,0x1c
1003d419:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
1003d41d:	56                   	push   esi
1003d41e:	8b f1                	mov    esi,ecx
1003d420:	0f 85 84 01 00 00    	jne    0x1003d5aa
1003d426:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1003d429:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
1003d430:	10 
1003d431:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d434:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
1003d43b:	00 
1003d43c:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
1003d443:	00 
1003d444:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
1003d449:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
1003d44e:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
1003d453:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003d457:	f3 0f 5c e0          	subss  xmm4,xmm0
1003d45b:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
1003d462:	00 
1003d463:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
1003d46a:	00 
1003d46b:	f3 0f 11 64 24 0c    	movss  DWORD PTR [esp+0xc],xmm4
1003d471:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003d475:	f3 0f 5c d8          	subss  xmm3,xmm0
1003d479:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
1003d480:	00 
1003d481:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
1003d488:	00 
1003d489:	f3 0f 11 5c 24 04    	movss  DWORD PTR [esp+0x4],xmm3
1003d48f:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003d493:	0f 28 cb             	movaps xmm1,xmm3
1003d496:	f3 0f 59 cb          	mulss  xmm1,xmm3
1003d49a:	f3 0f 5c d0          	subss  xmm2,xmm0
1003d49e:	0f 28 c4             	movaps xmm0,xmm4
1003d4a1:	f3 0f 59 c4          	mulss  xmm0,xmm4
1003d4a5:	f3 0f 58 c8          	addss  xmm1,xmm0
1003d4a9:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
1003d4af:	0f 28 c2             	movaps xmm0,xmm2
1003d4b2:	f3 0f 59 c2          	mulss  xmm0,xmm2
1003d4b6:	f3 0f 58 c8          	addss  xmm1,xmm0
1003d4ba:	0f 5a c1             	cvtps2pd xmm0,xmm1
1003d4bd:	0f 57 c9             	xorps  xmm1,xmm1
1003d4c0:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003d4c4:	77 06                	ja     0x1003d4cc
1003d4c6:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003d4ca:	eb 05                	jmp    0x1003d4d1
1003d4cc:	e8 bf e9 12 00       	call   0x1016be90
1003d4d1:	0f 57 d2             	xorps  xmm2,xmm2
1003d4d4:	0f 57 c9             	xorps  xmm1,xmm1
1003d4d7:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1003d4db:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1003d4e0:	0f 2e d1             	ucomiss xmm2,xmm1
1003d4e3:	9f                   	lahf
1003d4e4:	f6 c4 44             	test   ah,0x44
1003d4e7:	7a 10                	jp     0x1003d4f9
1003d4e9:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1003d4ef:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003d4f6:	10 
1003d4f7:	eb 35                	jmp    0x1003d52e
1003d4f9:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1003d500:	10 
1003d501:	f3 0f 5e c2          	divss  xmm0,xmm2
1003d505:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1003d50b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003d50f:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1003d514:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
1003d51a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003d51e:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1003d524:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1003d52a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003d52e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003d533:	51                   	push   ecx
1003d534:	8b ce                	mov    ecx,esi
1003d536:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
1003d53c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003d541:	e8 5a a8 04 00       	call   0x10087da0
1003d546:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
1003d54b:	f3 0f 10 5c 24 04    	movss  xmm3,DWORD PTR [esp+0x4]
1003d551:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1003d557:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003d55a:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1003d55e:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1003d564:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003d568:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003d56c:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
1003d571:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003d575:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003d57a:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
1003d57f:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
1003d584:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003d587:	0f 14 cb             	unpcklps xmm1,xmm3
1003d58a:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
1003d591:	10 
1003d592:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1003d598:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1003d59c:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
1003d5a1:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003d5a4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003d5a8:	eb 05                	jmp    0x1003d5af
1003d5aa:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003d5af:	8b 06                	mov    eax,DWORD PTR [esi]
1003d5b1:	8b ce                	mov    ecx,esi
1003d5b3:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1003d5b9:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
1003d5bf:	ff d0                	call   eax
1003d5c1:	85 c0                	test   eax,eax
1003d5c3:	74 13                	je     0x1003d5d8
1003d5c5:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
1003d5cc:	75 0a                	jne    0x1003d5d8
1003d5ce:	8b 06                	mov    eax,DWORD PTR [esi]
1003d5d0:	8b ce                	mov    ecx,esi
1003d5d2:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
1003d5d8:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1003d5db:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1003d5e1:	51                   	push   ecx
1003d5e2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003d5e7:	8b ce                	mov    ecx,esi
1003d5e9:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003d5ec:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1003d5ef:	e8 5c e6 04 00       	call   0x1008bc50
1003d5f4:	5e                   	pop    esi
1003d5f5:	8b e5                	mov    esp,ebp
1003d5f7:	5d                   	pop    ebp
1003d5f8:	c2 10 00             	ret    0x10
