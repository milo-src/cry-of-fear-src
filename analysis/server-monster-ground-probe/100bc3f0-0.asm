
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bc3f0 <.text+0xbb3f0>:
100bc3f0:	55                   	push   ebp
100bc3f1:	8b ec                	mov    ebp,esp
100bc3f3:	83 e4 f8             	and    esp,0xfffffff8
100bc3f6:	83 ec 6c             	sub    esp,0x6c
100bc3f9:	56                   	push   esi
100bc3fa:	8b f1                	mov    esi,ecx
100bc3fc:	8d 4c 24 38          	lea    ecx,[esp+0x38]
100bc400:	51                   	push   ecx
100bc401:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc404:	f3 0f 10 88 f4 00 00 	movss  xmm1,DWORD PTR [eax+0xf4]
100bc40b:	00 
100bc40c:	f3 0f 59 0d d8 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dd8
100bc413:	10 
100bc414:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
100bc419:	f3 0f 10 98 f8 00 00 	movss  xmm3,DWORD PTR [eax+0xf8]
100bc420:	00 
100bc421:	f3 0f 59 1d d8 1d 1a 	mulss  xmm3,DWORD PTR ds:0x101a1dd8
100bc428:	10 
100bc429:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc42d:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
100bc433:	f3 0f 11 5c 24 10    	movss  DWORD PTR [esp+0x10],xmm3
100bc439:	f3 0f 11 54 24 24    	movss  DWORD PTR [esp+0x24],xmm2
100bc43f:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
100bc444:	f3 0f 58 cb          	addss  xmm1,xmm3
100bc448:	0f 57 db             	xorps  xmm3,xmm3
100bc44b:	f3 0f 5c d3          	subss  xmm2,xmm3
100bc44f:	f3 0f 11 4c 24 28    	movss  DWORD PTR [esp+0x28],xmm1
100bc455:	f3 0f 5c cb          	subss  xmm1,xmm3
100bc459:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100bc45e:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
100bc464:	f3 0f 5c 05 1c 1f 1a 	subss  xmm0,DWORD PTR ds:0x101a1f1c
100bc46b:	10 
100bc46c:	f3 0f 11 54 24 30    	movss  DWORD PTR [esp+0x30],xmm2
100bc472:	f3 0f 11 4c 24 34    	movss  DWORD PTR [esp+0x34],xmm1
100bc478:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
100bc47e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100bc484:	8d 44 24 34          	lea    eax,[esp+0x34]
100bc488:	6a 01                	push   0x1
100bc48a:	50                   	push   eax
100bc48b:	8d 44 24 30          	lea    eax,[esp+0x30]
100bc48f:	50                   	push   eax
100bc490:	e8 6b e3 05 00       	call   0x1011a800
100bc495:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
100bc49b:	8d 4c 24 4c          	lea    ecx,[esp+0x4c]
100bc49f:	f3 0f 5c 44 24 60    	subss  xmm0,DWORD PTR [esp+0x60]
100bc4a5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc4a8:	0f 57 db             	xorps  xmm3,xmm3
100bc4ab:	f3 0f 10 54 24 3c    	movss  xmm2,DWORD PTR [esp+0x3c]
100bc4b1:	51                   	push   ecx
100bc4b2:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
100bc4b7:	f3 0f 5c 4c 24 20    	subss  xmm1,DWORD PTR [esp+0x20]
100bc4bd:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
100bc4c3:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
100bc4c9:	f3 0f 5c 44 24 68    	subss  xmm0,DWORD PTR [esp+0x68]
100bc4cf:	f3 0f 11 4c 24 38    	movss  DWORD PTR [esp+0x38],xmm1
100bc4d5:	f3 0f 5c cb          	subss  xmm1,xmm3
100bc4d9:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
100bc4df:	0f 28 c2             	movaps xmm0,xmm2
100bc4e2:	f3 0f 5c 44 24 6c    	subss  xmm0,DWORD PTR [esp+0x6c]
100bc4e8:	f3 0f 5c 15 1c 1f 1a 	subss  xmm2,DWORD PTR ds:0x101a1f1c
100bc4ef:	10 
100bc4f0:	f3 0f 11 4c 24 44    	movss  DWORD PTR [esp+0x44],xmm1
100bc4f6:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100bc4fc:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100bc501:	f3 0f 5c 44 24 24    	subss  xmm0,DWORD PTR [esp+0x24]
100bc507:	f3 0f 11 54 24 4c    	movss  DWORD PTR [esp+0x4c],xmm2
100bc50d:	f3 0f 11 44 24 3c    	movss  DWORD PTR [esp+0x3c],xmm0
100bc513:	f3 0f 5c c3          	subss  xmm0,xmm3
100bc517:	f3 0f 11 44 24 48    	movss  DWORD PTR [esp+0x48],xmm0
100bc51d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100bc523:	8d 44 24 48          	lea    eax,[esp+0x48]
100bc527:	6a 01                	push   0x1
100bc529:	50                   	push   eax
100bc52a:	8d 44 24 44          	lea    eax,[esp+0x44]
100bc52e:	50                   	push   eax
100bc52f:	e8 cc e2 05 00       	call   0x1011a800
100bc534:	f3 0f 10 4c 24 48    	movss  xmm1,DWORD PTR [esp+0x48]
100bc53a:	83 c4 28             	add    esp,0x28
100bc53d:	f3 0f 10 54 24 24    	movss  xmm2,DWORD PTR [esp+0x24]
100bc543:	f3 0f 5c 54 24 50    	subss  xmm2,DWORD PTR [esp+0x50]
100bc549:	f3 0f 5c 4c 24 4c    	subss  xmm1,DWORD PTR [esp+0x4c]
100bc54f:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
100bc555:	f3 0f 5c 44 24 54    	subss  xmm0,DWORD PTR [esp+0x54]
100bc55b:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bc55f:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc563:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc567:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc56b:	0f 57 c9             	xorps  xmm1,xmm1
100bc56e:	f3 0f 58 d0          	addss  xmm2,xmm0
100bc572:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bc575:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc579:	77 06                	ja     0x100bc581
100bc57b:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc57f:	eb 05                	jmp    0x100bc586
100bc581:	e8 0a f9 0a 00       	call   0x1016be90
100bc586:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100bc58c:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc590:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc594:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100bc59a:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100bc5a0:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc5a4:	f3 0f 58 c8          	addss  xmm1,xmm0
100bc5a8:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
100bc5ae:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc5b2:	f3 0f 58 c8          	addss  xmm1,xmm0
100bc5b6:	0f 5a c1             	cvtps2pd xmm0,xmm1
100bc5b9:	0f 57 c9             	xorps  xmm1,xmm1
100bc5bc:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc5c0:	77 06                	ja     0x100bc5c8
100bc5c2:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc5c6:	eb 05                	jmp    0x100bc5cd
100bc5c8:	e8 c3 f8 0a 00       	call   0x1016be90
100bc5cd:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100bc5d3:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc5d7:	0f 2f c8             	comiss xmm1,xmm0
100bc5da:	0f 87 a6 01 00 00    	ja     0x100bc786
100bc5e0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc5e3:	8d 4c 24 38          	lea    ecx,[esp+0x38]
100bc5e7:	0f 57 d2             	xorps  xmm2,xmm2
100bc5ea:	51                   	push   ecx
100bc5eb:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
100bc5f0:	f3 0f 5c 4c 24 0c    	subss  xmm1,DWORD PTR [esp+0xc]
100bc5f6:	f3 0f 11 4c 24 24    	movss  DWORD PTR [esp+0x24],xmm1
100bc5fc:	f3 0f 5c ca          	subss  xmm1,xmm2
100bc600:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100bc605:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100bc60b:	f3 0f 11 4c 24 30    	movss  DWORD PTR [esp+0x30],xmm1
100bc611:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100bc617:	f3 0f 5c c2          	subss  xmm0,xmm2
100bc61b:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100bc621:	f3 0f 10 44 24 2c    	movss  xmm0,DWORD PTR [esp+0x2c]
100bc627:	f3 0f 5c 05 1c 1f 1a 	subss  xmm0,DWORD PTR ds:0x101a1f1c
100bc62e:	10 
100bc62f:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
100bc635:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100bc63b:	8d 44 24 34          	lea    eax,[esp+0x34]
100bc63f:	6a 01                	push   0x1
100bc641:	50                   	push   eax
100bc642:	8d 44 24 30          	lea    eax,[esp+0x30]
100bc646:	50                   	push   eax
100bc647:	e8 b4 e1 05 00       	call   0x1011a800
100bc64c:	f3 0f 10 4c 24 34    	movss  xmm1,DWORD PTR [esp+0x34]
100bc652:	83 c4 14             	add    esp,0x14
100bc655:	f3 0f 10 54 24 24    	movss  xmm2,DWORD PTR [esp+0x24]
100bc65b:	f3 0f 5c 54 24 50    	subss  xmm2,DWORD PTR [esp+0x50]
100bc661:	f3 0f 5c 4c 24 4c    	subss  xmm1,DWORD PTR [esp+0x4c]
100bc667:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
100bc66d:	f3 0f 5c 44 24 54    	subss  xmm0,DWORD PTR [esp+0x54]
100bc673:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bc677:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc67b:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc67f:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc683:	0f 57 c9             	xorps  xmm1,xmm1
100bc686:	f3 0f 58 d0          	addss  xmm2,xmm0
100bc68a:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bc68d:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc691:	77 06                	ja     0x100bc699
100bc693:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc697:	eb 05                	jmp    0x100bc69e
100bc699:	e8 f2 f7 0a 00       	call   0x1016be90
100bc69e:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc6a2:	0f 2f 44 24 10       	comiss xmm0,DWORD PTR [esp+0x10]
100bc6a7:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100bc6ad:	0f 87 d3 00 00 00    	ja     0x100bc786
100bc6b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100bc6b6:	8d 4c 24 38          	lea    ecx,[esp+0x38]
100bc6ba:	0f 57 d2             	xorps  xmm2,xmm2
100bc6bd:	51                   	push   ecx
100bc6be:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
100bc6c3:	f3 0f 58 4c 24 0c    	addss  xmm1,DWORD PTR [esp+0xc]
100bc6c9:	f3 0f 11 4c 24 24    	movss  DWORD PTR [esp+0x24],xmm1
100bc6cf:	f3 0f 5c ca          	subss  xmm1,xmm2
100bc6d3:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100bc6d8:	f3 0f 5c 44 24 10    	subss  xmm0,DWORD PTR [esp+0x10]
100bc6de:	f3 0f 11 4c 24 30    	movss  DWORD PTR [esp+0x30],xmm1
100bc6e4:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100bc6ea:	f3 0f 5c c2          	subss  xmm0,xmm2
100bc6ee:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100bc6f4:	f3 0f 10 44 24 2c    	movss  xmm0,DWORD PTR [esp+0x2c]
100bc6fa:	f3 0f 5c 05 1c 1f 1a 	subss  xmm0,DWORD PTR ds:0x101a1f1c
100bc701:	10 
100bc702:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
100bc708:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100bc70e:	8d 44 24 34          	lea    eax,[esp+0x34]
100bc712:	6a 01                	push   0x1
100bc714:	50                   	push   eax
100bc715:	8d 44 24 30          	lea    eax,[esp+0x30]
100bc719:	50                   	push   eax
100bc71a:	e8 e1 e0 05 00       	call   0x1011a800
100bc71f:	f3 0f 10 4c 24 34    	movss  xmm1,DWORD PTR [esp+0x34]
100bc725:	83 c4 14             	add    esp,0x14
100bc728:	f3 0f 10 54 24 24    	movss  xmm2,DWORD PTR [esp+0x24]
100bc72e:	f3 0f 5c 54 24 50    	subss  xmm2,DWORD PTR [esp+0x50]
100bc734:	f3 0f 5c 4c 24 4c    	subss  xmm1,DWORD PTR [esp+0x4c]
100bc73a:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
100bc740:	f3 0f 5c 44 24 54    	subss  xmm0,DWORD PTR [esp+0x54]
100bc746:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bc74a:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bc74e:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bc752:	f3 0f 58 d1          	addss  xmm2,xmm1
100bc756:	0f 57 c9             	xorps  xmm1,xmm1
100bc759:	f3 0f 58 d0          	addss  xmm2,xmm0
100bc75d:	0f 5a c2             	cvtps2pd xmm0,xmm2
100bc760:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bc764:	77 06                	ja     0x100bc76c
100bc766:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bc76a:	eb 05                	jmp    0x100bc771
100bc76c:	e8 1f f7 0a 00       	call   0x1016be90
100bc771:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100bc775:	0f 2f 44 24 1c       	comiss xmm0,DWORD PTR [esp+0x1c]
100bc77a:	77 0a                	ja     0x100bc786
100bc77c:	b8 01 00 00 00       	mov    eax,0x1
100bc781:	5e                   	pop    esi
100bc782:	8b e5                	mov    esp,ebp
100bc784:	5d                   	pop    ebp
100bc785:	c3                   	ret
100bc786:	33 c0                	xor    eax,eax
100bc788:	5e                   	pop    esi
100bc789:	8b e5                	mov    esp,ebp
100bc78b:	5d                   	pop    ebp
100bc78c:	c3                   	ret
