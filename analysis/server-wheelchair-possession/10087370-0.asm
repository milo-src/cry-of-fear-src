
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10087370 <.text+0x86370>:
10087370:	55                   	push   ebp
10087371:	8b ec                	mov    ebp,esp
10087373:	83 e4 f0             	and    esp,0xfffffff0
10087376:	83 ec 28             	sub    esp,0x28
10087379:	56                   	push   esi
1008737a:	8b f1                	mov    esi,ecx
1008737c:	57                   	push   edi
1008737d:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10087383:	85 c0                	test   eax,eax
10087385:	74 12                	je     0x10087399
10087387:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1008738a:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1008738d:	8b 80 64 01 00 00    	mov    eax,DWORD PTR [eax+0x164]
10087393:	89 82 64 01 00 00    	mov    DWORD PTR [edx+0x164],eax
10087399:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008739c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100873a2:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
100873a8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100873ad:	83 c4 04             	add    esp,0x4
100873b0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100873b4:	0f 2f 86 70 03 00 00 	comiss xmm0,DWORD PTR [esi+0x370]
100873bb:	0f 57 c0             	xorps  xmm0,xmm0
100873be:	0f 29 44 24 20       	movaps XMMWORD PTR [esp+0x20],xmm0
100873c3:	0f 86 22 02 00 00    	jbe    0x100875eb
100873c9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100873cc:	83 c0 50             	add    eax,0x50
100873cf:	50                   	push   eax
100873d0:	e8 4b 1f 09 00       	call   0x10119320
100873d5:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100873d8:	83 c4 04             	add    esp,0x4
100873db:	f3 0f 10 91 60 02 00 	movss  xmm2,DWORD PTR [ecx+0x260]
100873e2:	00 
100873e3:	f3 0f 10 59 20       	movss  xmm3,DWORD PTR [ecx+0x20]
100873e8:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
100873ed:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100873f2:	f3 0f 59 ca          	mulss  xmm1,xmm2
100873f6:	f3 0f 59 c2          	mulss  xmm0,xmm2
100873fa:	f3 0f 59 da          	mulss  xmm3,xmm2
100873fe:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
10087404:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10087408:	0f 14 d9             	unpcklps xmm3,xmm1
1008740b:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
10087410:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10087413:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10087416:	f3 0f 10 91 60 02 00 	movss  xmm2,DWORD PTR [ecx+0x260]
1008741d:	00 
1008741e:	f3 0f 10 59 5c       	movss  xmm3,DWORD PTR [ecx+0x5c]
10087423:	f3 0f 10 49 60       	movss  xmm1,DWORD PTR [ecx+0x60]
10087428:	f3 0f 10 41 64       	movss  xmm0,DWORD PTR [ecx+0x64]
1008742d:	f3 0f 59 ca          	mulss  xmm1,xmm2
10087431:	f3 0f 59 c2          	mulss  xmm0,xmm2
10087435:	f3 0f 59 da          	mulss  xmm3,xmm2
10087439:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1008743f:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10087443:	0f 14 d9             	unpcklps xmm3,xmm1
10087446:	66 0f d6 59 5c       	movq   QWORD PTR [ecx+0x5c],xmm3
1008744b:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
1008744e:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10087451:	f3 0f 10 47 20       	movss  xmm0,DWORD PTR [edi+0x20]
10087456:	0f 28 c8             	movaps xmm1,xmm0
10087459:	f3 0f 59 c8          	mulss  xmm1,xmm0
1008745d:	0f 11 44 24 10       	movups XMMWORD PTR [esp+0x10],xmm0
10087462:	f3 0f 10 47 24       	movss  xmm0,DWORD PTR [edi+0x24]
10087467:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008746b:	f3 0f 58 c8          	addss  xmm1,xmm0
1008746f:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
10087474:	f3 0f 59 c0          	mulss  xmm0,xmm0
10087478:	f3 0f 58 c8          	addss  xmm1,xmm0
1008747c:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008747f:	0f 57 c9             	xorps  xmm1,xmm1
10087482:	66 0f 2e c8          	ucomisd xmm1,xmm0
10087486:	77 06                	ja     0x1008748e
10087488:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1008748c:	eb 05                	jmp    0x10087493
1008748e:	e8 fd 49 0e 00       	call   0x1016be90
10087493:	f3 0f 10 a7 58 02 00 	movss  xmm4,DWORD PTR [edi+0x258]
1008749a:	00 
1008749b:	0f 57 d2             	xorps  xmm2,xmm2
1008749e:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100874a5:	10 
100874a6:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100874aa:	0f 2f d4             	comiss xmm2,xmm4
100874ad:	76 5c                	jbe    0x1008750b
100874af:	0f 28 44 24 20       	movaps xmm0,XMMWORD PTR [esp+0x20]
100874b4:	0f 2e d0             	ucomiss xmm2,xmm0
100874b7:	9f                   	lahf
100874b8:	f6 c4 44             	test   ah,0x44
100874bb:	7a 08                	jp     0x100874c5
100874bd:	0f 28 d0             	movaps xmm2,xmm0
100874c0:	0f 28 d8             	movaps xmm3,xmm0
100874c3:	eb 22                	jmp    0x100874e7
100874c5:	0f 28 c1             	movaps xmm0,xmm1
100874c8:	f3 0f 10 5f 24       	movss  xmm3,DWORD PTR [edi+0x24]
100874cd:	f3 0f 5e c2          	divss  xmm0,xmm2
100874d1:	0f 10 54 24 10       	movups xmm2,XMMWORD PTR [esp+0x10]
100874d6:	f3 0f 10 4f 28       	movss  xmm1,DWORD PTR [edi+0x28]
100874db:	f3 0f 59 d0          	mulss  xmm2,xmm0
100874df:	f3 0f 59 d8          	mulss  xmm3,xmm0
100874e3:	f3 0f 59 c8          	mulss  xmm1,xmm0
100874e7:	f3 0f 59 d4          	mulss  xmm2,xmm4
100874eb:	f3 0f 59 dc          	mulss  xmm3,xmm4
100874ef:	f3 0f 59 cc          	mulss  xmm1,xmm4
100874f3:	0f 14 d3             	unpcklps xmm2,xmm3
100874f6:	66 0f d6 57 20       	movq   QWORD PTR [edi+0x20],xmm2
100874fb:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
10087501:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10087505:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10087508:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1008750b:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10087510:	f3 0f 10 47 60       	movss  xmm0,DWORD PTR [edi+0x60]
10087515:	f3 0f 10 5f 64       	movss  xmm3,DWORD PTR [edi+0x64]
1008751a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008751e:	f3 0f 59 c9          	mulss  xmm1,xmm1
10087522:	f3 0f 11 5c 24 0c    	movss  DWORD PTR [esp+0xc],xmm3
10087528:	f3 0f 58 c8          	addss  xmm1,xmm0
1008752c:	0f 28 c3             	movaps xmm0,xmm3
1008752f:	f3 0f 59 c3          	mulss  xmm0,xmm3
10087533:	f3 0f 58 c8          	addss  xmm1,xmm0
10087537:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008753a:	0f 57 c9             	xorps  xmm1,xmm1
1008753d:	66 0f 2e c8          	ucomisd xmm1,xmm0
10087541:	77 06                	ja     0x10087549
10087543:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10087547:	eb 05                	jmp    0x1008754e
10087549:	e8 42 49 0e 00       	call   0x1016be90
1008754e:	f3 0f 10 a7 5c 02 00 	movss  xmm4,DWORD PTR [edi+0x25c]
10087555:	00 
10087556:	0f 57 d2             	xorps  xmm2,xmm2
10087559:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1008755d:	0f 2f d4             	comiss xmm2,xmm4
10087560:	76 64                	jbe    0x100875c6
10087562:	0f 28 4c 24 20       	movaps xmm1,XMMWORD PTR [esp+0x20]
10087567:	0f 2e d1             	ucomiss xmm2,xmm1
1008756a:	9f                   	lahf
1008756b:	f6 c4 44             	test   ah,0x44
1008756e:	7a 0d                	jp     0x1008757d
10087570:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
10087577:	10 
10087578:	0f 28 d9             	movaps xmm3,xmm1
1008757b:	eb 28                	jmp    0x100875a5
1008757d:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10087584:	10 
10087585:	f3 0f 5e c2          	divss  xmm0,xmm2
10087589:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
1008758e:	f3 0f 10 5f 60       	movss  xmm3,DWORD PTR [edi+0x60]
10087593:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
10087599:	f3 0f 59 c8          	mulss  xmm1,xmm0
1008759d:	f3 0f 59 d8          	mulss  xmm3,xmm0
100875a1:	f3 0f 59 d0          	mulss  xmm2,xmm0
100875a5:	f3 0f 59 cc          	mulss  xmm1,xmm4
100875a9:	f3 0f 59 dc          	mulss  xmm3,xmm4
100875ad:	f3 0f 59 d4          	mulss  xmm2,xmm4
100875b1:	0f 14 cb             	unpcklps xmm1,xmm3
100875b4:	66 0f d6 4f 5c       	movq   QWORD PTR [edi+0x5c],xmm1
100875b9:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100875bf:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
100875c3:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
100875c6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100875cb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100875cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
100875d2:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100875d9:	10 
100875da:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100875de:	f3 0f 11 86 70 03 00 	movss  DWORD PTR [esi+0x370],xmm0
100875e5:	00 
100875e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100875eb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100875ef:	0f 2f 86 74 03 00 00 	comiss xmm0,DWORD PTR [esi+0x374]
100875f6:	76 3d                	jbe    0x10087635
100875f8:	68 10 a6 1a 10       	push   0x101aa610
100875fd:	8b ce                	mov    ecx,esi
100875ff:	e8 ac 73 f8 ff       	call   0x1000e9b0
10087604:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10087607:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1008760d:	74 26                	je     0x10087635
1008760f:	68 10 a6 1a 10       	push   0x101aa610
10087614:	8b ce                	mov    ecx,esi
10087616:	e8 f5 f5 ff ff       	call   0x10086c10
1008761b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008761e:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10087625:	00 00 00 
10087628:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008762b:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x0
10087632:	00 00 00 
10087635:	5f                   	pop    edi
10087636:	5e                   	pop    esi
10087637:	8b e5                	mov    esp,ebp
10087639:	5d                   	pop    ebp
1008763a:	c3                   	ret
