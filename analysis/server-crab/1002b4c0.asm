
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b4c0 <.text+0x2a4c0>:
1002b4c0:	55                   	push   ebp
1002b4c1:	8b ec                	mov    ebp,esp
1002b4c3:	83 e4 f0             	and    esp,0xfffffff0
1002b4c6:	83 ec 1c             	sub    esp,0x1c
1002b4c9:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
1002b4cd:	56                   	push   esi
1002b4ce:	8b f1                	mov    esi,ecx
1002b4d0:	0f 85 84 01 00 00    	jne    0x1002b65a
1002b4d6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1002b4d9:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
1002b4e0:	10 
1002b4e1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002b4e4:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
1002b4eb:	00 
1002b4ec:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
1002b4f3:	00 
1002b4f4:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
1002b4f9:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
1002b4fe:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
1002b503:	f3 0f 59 c1          	mulss  xmm0,xmm1
1002b507:	f3 0f 5c e0          	subss  xmm4,xmm0
1002b50b:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
1002b512:	00 
1002b513:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
1002b51a:	00 
1002b51b:	f3 0f 11 64 24 0c    	movss  DWORD PTR [esp+0xc],xmm4
1002b521:	f3 0f 59 c1          	mulss  xmm0,xmm1
1002b525:	f3 0f 5c d8          	subss  xmm3,xmm0
1002b529:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
1002b530:	00 
1002b531:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
1002b538:	00 
1002b539:	f3 0f 11 5c 24 04    	movss  DWORD PTR [esp+0x4],xmm3
1002b53f:	f3 0f 59 c1          	mulss  xmm0,xmm1
1002b543:	0f 28 cb             	movaps xmm1,xmm3
1002b546:	f3 0f 59 cb          	mulss  xmm1,xmm3
1002b54a:	f3 0f 5c d0          	subss  xmm2,xmm0
1002b54e:	0f 28 c4             	movaps xmm0,xmm4
1002b551:	f3 0f 59 c4          	mulss  xmm0,xmm4
1002b555:	f3 0f 58 c8          	addss  xmm1,xmm0
1002b559:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
1002b55f:	0f 28 c2             	movaps xmm0,xmm2
1002b562:	f3 0f 59 c2          	mulss  xmm0,xmm2
1002b566:	f3 0f 58 c8          	addss  xmm1,xmm0
1002b56a:	0f 5a c1             	cvtps2pd xmm0,xmm1
1002b56d:	0f 57 c9             	xorps  xmm1,xmm1
1002b570:	66 0f 2e c8          	ucomisd xmm1,xmm0
1002b574:	77 06                	ja     0x1002b57c
1002b576:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1002b57a:	eb 05                	jmp    0x1002b581
1002b57c:	e8 0f 09 14 00       	call   0x1016be90
1002b581:	0f 57 d2             	xorps  xmm2,xmm2
1002b584:	0f 57 c9             	xorps  xmm1,xmm1
1002b587:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1002b58b:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1002b590:	0f 2e d1             	ucomiss xmm2,xmm1
1002b593:	9f                   	lahf
1002b594:	f6 c4 44             	test   ah,0x44
1002b597:	7a 10                	jp     0x1002b5a9
1002b599:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1002b59f:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1002b5a6:	10 
1002b5a7:	eb 35                	jmp    0x1002b5de
1002b5a9:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1002b5b0:	10 
1002b5b1:	f3 0f 5e c2          	divss  xmm0,xmm2
1002b5b5:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1002b5bb:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002b5bf:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
1002b5c4:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
1002b5ca:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002b5ce:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1002b5d4:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1002b5da:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002b5de:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002b5e3:	51                   	push   ecx
1002b5e4:	8b ce                	mov    ecx,esi
1002b5e6:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
1002b5ec:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002b5f1:	e8 aa c7 05 00       	call   0x10087da0
1002b5f6:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
1002b5fb:	f3 0f 10 5c 24 04    	movss  xmm3,DWORD PTR [esp+0x4]
1002b601:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1002b607:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002b60a:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1002b60e:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1002b614:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002b618:	f3 0f 59 d8          	mulss  xmm3,xmm0
1002b61c:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
1002b621:	f3 0f 59 d0          	mulss  xmm2,xmm0
1002b625:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002b62a:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
1002b62f:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
1002b634:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002b637:	0f 14 cb             	unpcklps xmm1,xmm3
1002b63a:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
1002b641:	10 
1002b642:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1002b648:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1002b64c:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
1002b651:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1002b654:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002b658:	eb 05                	jmp    0x1002b65f
1002b65a:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002b65f:	8b 06                	mov    eax,DWORD PTR [esi]
1002b661:	8b ce                	mov    ecx,esi
1002b663:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1002b669:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
1002b66f:	ff d0                	call   eax
1002b671:	85 c0                	test   eax,eax
1002b673:	74 13                	je     0x1002b688
1002b675:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
1002b67c:	75 0a                	jne    0x1002b688
1002b67e:	8b 06                	mov    eax,DWORD PTR [esi]
1002b680:	8b ce                	mov    ecx,esi
1002b682:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
1002b688:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1002b68b:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1002b691:	51                   	push   ecx
1002b692:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002b697:	8b ce                	mov    ecx,esi
1002b699:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002b69c:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002b69f:	e8 ac 05 06 00       	call   0x1008bc50
1002b6a4:	5e                   	pop    esi
1002b6a5:	8b e5                	mov    esp,ebp
1002b6a7:	5d                   	pop    ebp
1002b6a8:	c2 10 00             	ret    0x10
