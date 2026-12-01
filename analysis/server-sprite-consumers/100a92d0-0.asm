
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a92d0 <.text+0xa82d0>:
100a92d0:	55                   	push   ebp
100a92d1:	8b ec                	mov    ebp,esp
100a92d3:	83 e4 f8             	and    esp,0xfffffff8
100a92d6:	83 ec 54             	sub    esp,0x54
100a92d9:	0f 57 c9             	xorps  xmm1,xmm1
100a92dc:	53                   	push   ebx
100a92dd:	8b d9                	mov    ebx,ecx
100a92df:	56                   	push   esi
100a92e0:	57                   	push   edi
100a92e1:	33 ff                	xor    edi,edi
100a92e3:	33 f6                	xor    esi,esi
100a92e5:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a92e8:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100a92ef:	00 
100a92f0:	0f 2f c1             	comiss xmm0,xmm1
100a92f3:	0f 86 46 02 00 00    	jbe    0x100a953f
100a92f9:	8b c8                	mov    ecx,eax
100a92fb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100a9300:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
100a9307:	00 
100a9308:	8b c1                	mov    eax,ecx
100a930a:	f3 0f 59 05 a0 1e 1a 	mulss  xmm0,DWORD PTR ds:0x101a1ea0
100a9311:	10 
100a9312:	66 0f 6e cf          	movd   xmm1,edi
100a9316:	0f 5b c9             	cvtdq2ps xmm1,xmm1
100a9319:	0f 2f c1             	comiss xmm0,xmm1
100a931c:	0f 86 1d 02 00 00    	jbe    0x100a953f
100a9322:	83 ec 08             	sub    esp,0x8
100a9325:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100a932c:	3f 
100a932d:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
100a9334:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100a933a:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
100a933e:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100a9345:	3f 
100a9346:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
100a934d:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100a9353:	d9 5c 24 1c          	fstp   DWORD PTR [esp+0x1c]
100a9357:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100a935e:	3f 
100a935f:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
100a9366:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100a936c:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100a9372:	83 c4 08             	add    esp,0x8
100a9375:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
100a937b:	0f 28 c8             	movaps xmm1,xmm0
100a937e:	f3 0f 59 c8          	mulss  xmm1,xmm0
100a9382:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100a9388:	0f 28 c2             	movaps xmm0,xmm2
100a938b:	f3 0f 59 c2          	mulss  xmm0,xmm2
100a938f:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
100a9393:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
100a9399:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [esp+0x18]
100a939f:	f3 0f 58 c8          	addss  xmm1,xmm0
100a93a3:	0f 28 c2             	movaps xmm0,xmm2
100a93a6:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100a93ac:	f3 0f 59 c2          	mulss  xmm0,xmm2
100a93b0:	f3 0f 58 c8          	addss  xmm1,xmm0
100a93b4:	0f 5a c1             	cvtps2pd xmm0,xmm1
100a93b7:	0f 57 c9             	xorps  xmm1,xmm1
100a93ba:	66 0f 2e c8          	ucomisd xmm1,xmm0
100a93be:	77 06                	ja     0x100a93c6
100a93c0:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100a93c4:	eb 05                	jmp    0x100a93cb
100a93c6:	e8 c5 2a 0c 00       	call   0x1016be90
100a93cb:	0f 57 c9             	xorps  xmm1,xmm1
100a93ce:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100a93d2:	0f 57 c0             	xorps  xmm0,xmm0
100a93d5:	0f 2e c8             	ucomiss xmm1,xmm0
100a93d8:	9f                   	lahf
100a93d9:	f6 c4 44             	test   ah,0x44
100a93dc:	7a 10                	jp     0x100a93ee
100a93de:	f3 0f 10 1d 90 13 1a 	movss  xmm3,DWORD PTR ds:0x101a1390
100a93e5:	10 
100a93e6:	0f 57 c9             	xorps  xmm1,xmm1
100a93e9:	0f 57 d2             	xorps  xmm2,xmm2
100a93ec:	eb 2a                	jmp    0x100a9418
100a93ee:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100a93f5:	10 
100a93f6:	f3 0f 5e c1          	divss  xmm0,xmm1
100a93fa:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100a9400:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
100a9406:	f3 0f 10 5c 24 18    	movss  xmm3,DWORD PTR [esp+0x18]
100a940c:	f3 0f 59 c8          	mulss  xmm1,xmm0
100a9410:	f3 0f 59 d0          	mulss  xmm2,xmm0
100a9414:	f3 0f 59 d8          	mulss  xmm3,xmm0
100a9418:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a941b:	8d 4c 24 28          	lea    ecx,[esp+0x28]
100a941f:	51                   	push   ecx
100a9420:	6a 00                	push   0x0
100a9422:	6a 01                	push   0x1
100a9424:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
100a942b:	00 
100a942c:	8d 4c 24 28          	lea    ecx,[esp+0x28]
100a9430:	83 c0 08             	add    eax,0x8
100a9433:	f3 0f 59 d0          	mulss  xmm2,xmm0
100a9437:	51                   	push   ecx
100a9438:	f3 0f 59 d8          	mulss  xmm3,xmm0
100a943c:	50                   	push   eax
100a943d:	f3 0f 58 50 04       	addss  xmm2,DWORD PTR [eax+0x4]
100a9442:	f3 0f 59 c8          	mulss  xmm1,xmm0
100a9446:	f3 0f 58 58 08       	addss  xmm3,DWORD PTR [eax+0x8]
100a944b:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100a944f:	f3 0f 11 54 24 34    	movss  DWORD PTR [esp+0x34],xmm2
100a9455:	f3 0f 11 5c 24 38    	movss  DWORD PTR [esp+0x38],xmm3
100a945b:	f3 0f 11 4c 24 30    	movss  DWORD PTR [esp+0x30],xmm1
100a9461:	e8 9a 13 07 00       	call   0x1011a800
100a9466:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
100a946c:	83 c4 14             	add    esp,0x14
100a946f:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100a9476:	9f                   	lahf
100a9477:	f6 c4 44             	test   ah,0x44
100a947a:	0f 8b a1 00 00 00    	jnp    0x100a9521
100a9480:	68 c8 00 00 00       	push   0xc8
100a9485:	46                   	inc    esi
100a9486:	68 34 17 1c 10       	push   0x101c1734
100a948b:	89 74 24 20          	mov    DWORD PTR [esp+0x20],esi
100a948f:	e8 0c 92 fe ff       	call   0x100926a0
100a9494:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a9497:	83 c4 08             	add    esp,0x8
100a949a:	8b f0                	mov    esi,eax
100a949c:	83 c1 08             	add    ecx,0x8
100a949f:	8d 44 24 3c          	lea    eax,[esp+0x3c]
100a94a3:	50                   	push   eax
100a94a4:	51                   	push   ecx
100a94a5:	8b ce                	mov    ecx,esi
100a94a7:	e8 44 f7 fe ff       	call   0x10098bf0
100a94ac:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a94af:	51                   	push   ecx
100a94b0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100a94b7:	c7 81 54 01 00 00 00 	mov    DWORD PTR [ecx+0x154],0x43450000
100a94be:	00 45 43 
100a94c1:	8b ce                	mov    ecx,esi
100a94c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a94c6:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x43730000
100a94cd:	00 73 43 
100a94d0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a94d3:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x43290000
100a94da:	00 29 43 
100a94dd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a94e0:	c7 80 14 01 00 00 41 	mov    DWORD PTR [eax+0x114],0x41
100a94e7:	00 00 00 
100a94ea:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a94ed:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x43160000
100a94f4:	00 16 43 
100a94f7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a94fa:	c7 80 48 01 00 00 00 	mov    DWORD PTR [eax+0x148],0x41900000
100a9501:	00 90 41 
100a9504:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9507:	c7 80 38 01 00 00 00 	mov    DWORD PTR [eax+0x138],0x420c0000
100a950e:	00 0c 42 
100a9511:	8b 06                	mov    eax,DWORD PTR [esi]
100a9513:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100a951a:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a951d:	8b 74 24 18          	mov    esi,DWORD PTR [esp+0x18]
100a9521:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a9524:	47                   	inc    edi
100a9525:	66 0f 6e ce          	movd   xmm1,esi
100a9529:	8b c8                	mov    ecx,eax
100a952b:	0f 5b c9             	cvtdq2ps xmm1,xmm1
100a952e:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100a9535:	00 
100a9536:	0f 2f c1             	comiss xmm0,xmm1
100a9539:	0f 87 c1 fd ff ff    	ja     0x100a9300
100a953f:	6a 64                	push   0x64
100a9541:	6a 00                	push   0x0
100a9543:	83 ec 08             	sub    esp,0x8
100a9546:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100a954d:	3f 
100a954e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100a9555:	68 5c 23 1c 10       	push   0x101c235c
100a955a:	6a 04                	push   0x4
100a955c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a9562:	e8 89 34 05 00       	call   0x100fc9f0
100a9567:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a956a:	6a 01                	push   0x1
100a956c:	83 c0 08             	add    eax,0x8
100a956f:	50                   	push   eax
100a9570:	68 34 23 1c 10       	push   0x101c2334
100a9575:	e8 86 5e ff ff       	call   0x1009f400
100a957a:	8b f0                	mov    esi,eax
100a957c:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
100a9583:	00 
100a9584:	83 c4 24             	add    esp,0x24
100a9587:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a958a:	c7 46 78 60 26 09 10 	mov    DWORD PTR [esi+0x78],0x10092660
100a9591:	c7 81 3c 01 00 00 00 	mov    DWORD PTR [ecx+0x13c],0x41200000
100a9598:	00 20 41 
100a959b:	f3 0f 10 86 e0 00 00 	movss  xmm0,DWORD PTR [esi+0xe0]
100a95a2:	00 
100a95a3:	f3 0f 5e 05 e0 1e 1a 	divss  xmm0,DWORD PTR ds:0x101a1ee0
100a95aa:	10 
100a95ab:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a95b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a95b4:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100a95b8:	8b ce                	mov    ecx,esi
100a95ba:	f3 0f 11 80 e8 01 00 	movss  DWORD PTR [eax+0x1e8],xmm0
100a95c1:	00 
100a95c2:	8b 06                	mov    eax,DWORD PTR [esi]
100a95c4:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a95c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a95ca:	6a 01                	push   0x1
100a95cc:	c7 80 4c 01 00 00 03 	mov    DWORD PTR [eax+0x14c],0x3
100a95d3:	00 00 00 
100a95d6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a95d9:	c7 80 54 01 00 00 00 	mov    DWORD PTR [eax+0x154],0x429a0000
100a95e0:	00 9a 42 
100a95e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a95e6:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x43520000
100a95ed:	00 52 43 
100a95f0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a95f3:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x43020000
100a95fa:	00 02 43 
100a95fd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9600:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x437f0000
100a9607:	00 7f 43 
100a960a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a960d:	c7 80 60 01 00 00 0e 	mov    DWORD PTR [eax+0x160],0xe
100a9614:	00 00 00 
100a9617:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a961a:	83 c0 08             	add    eax,0x8
100a961d:	50                   	push   eax
100a961e:	68 48 23 1c 10       	push   0x101c2348
100a9623:	e8 d8 5d ff ff       	call   0x1009f400
100a9628:	8b f0                	mov    esi,eax
100a962a:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100a9631:	00 
100a9632:	83 c4 08             	add    esp,0x8
100a9635:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a9638:	c7 46 78 60 26 09 10 	mov    DWORD PTR [esi+0x78],0x10092660
100a963f:	c7 81 3c 01 00 00 00 	mov    DWORD PTR [ecx+0x13c],0x41200000
100a9646:	00 20 41 
100a9649:	f3 0f 10 86 e0 00 00 	movss  xmm0,DWORD PTR [esi+0xe0]
100a9650:	00 
100a9651:	f3 0f 5e 05 e0 1e 1a 	divss  xmm0,DWORD PTR ds:0x101a1ee0
100a9658:	10 
100a9659:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a965f:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100a9663:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a9666:	f3 0f 11 81 e8 01 00 	movss  DWORD PTR [ecx+0x1e8],xmm0
100a966d:	00 
100a966e:	8b ce                	mov    ecx,esi
100a9670:	8b 06                	mov    eax,DWORD PTR [esi]
100a9672:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a9675:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9678:	51                   	push   ecx
100a9679:	8b cb                	mov    ecx,ebx
100a967b:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100a9682:	c7 80 4c 01 00 00 03 	mov    DWORD PTR [eax+0x14c],0x3
100a9689:	00 00 00 
100a968c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a968f:	c7 80 54 01 00 00 00 	mov    DWORD PTR [eax+0x154],0x43380000
100a9696:	00 38 43 
100a9699:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a969c:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x437a0000
100a96a3:	00 7a 43 
100a96a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a96a9:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x43560000
100a96b0:	00 56 43 
100a96b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a96b6:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x437f0000
100a96bd:	00 7f 43 
100a96c0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a96c3:	c7 80 60 01 00 00 0e 	mov    DWORD PTR [eax+0x160],0xe
100a96ca:	00 00 00 
100a96cd:	8b 03                	mov    eax,DWORD PTR [ebx]
100a96cf:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a96d2:	5f                   	pop    edi
100a96d3:	5e                   	pop    esi
100a96d4:	5b                   	pop    ebx
100a96d5:	8b e5                	mov    esp,ebp
100a96d7:	5d                   	pop    ebp
100a96d8:	c2 10 00             	ret    0x10
