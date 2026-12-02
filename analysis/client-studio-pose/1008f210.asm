
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008f210 <.text+0x8e210>:
1008f210:	55                   	push   ebp
1008f211:	8b ec                	mov    ebp,esp
1008f213:	83 ec 24             	sub    esp,0x24
1008f216:	56                   	push   esi
1008f217:	8b f1                	mov    esi,ecx
1008f219:	0f 57 ff             	xorps  xmm7,xmm7
1008f21c:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008f21f:	f3 0f 10 81 d4 02 00 	movss  xmm0,DWORD PTR [ecx+0x2d4]
1008f226:	00 
1008f227:	f3 0f 10 a1 48 0b 00 	movss  xmm4,DWORD PTR [ecx+0xb48]
1008f22e:	00 
1008f22f:	f3 0f 10 a9 4c 0b 00 	movss  xmm5,DWORD PTR [ecx+0xb4c]
1008f236:	00 
1008f237:	f3 0f 10 b1 50 0b 00 	movss  xmm6,DWORD PTR [ecx+0xb50]
1008f23e:	00 
1008f23f:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1008f244:	f3 0f 10 89 d0 02 00 	movss  xmm1,DWORD PTR [ecx+0x2d0]
1008f24b:	00 
1008f24c:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1008f251:	f3 0f 10 81 cc 02 00 	movss  xmm0,DWORD PTR [ecx+0x2cc]
1008f258:	00 
1008f259:	f3 0f 11 4d e0       	movss  DWORD PTR [ebp-0x20],xmm1
1008f25e:	8b 81 08 03 00 00    	mov    eax,DWORD PTR [ecx+0x308]
1008f264:	f3 0f 11 65 fc       	movss  DWORD PTR [ebp-0x4],xmm4
1008f269:	f3 0f 11 6d f8       	movss  DWORD PTR [ebp-0x8],xmm5
1008f26e:	f3 0f 11 75 f4       	movss  DWORD PTR [ebp-0xc],xmm6
1008f273:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1008f278:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
1008f27d:	83 f8 04             	cmp    eax,0x4
1008f280:	0f 85 7c 01 00 00    	jne    0x1008f402
1008f286:	f3 0f 10 89 0c 03 00 	movss  xmm1,DWORD PTR [ecx+0x30c]
1008f28d:	00 
1008f28e:	f3 0f 10 1d f0 cc 13 	movss  xmm3,DWORD PTR ds:0x1013ccf0
1008f295:	10 
1008f296:	0f 28 c1             	movaps xmm0,xmm1
1008f299:	f2 0f 10 56 08       	movsd  xmm2,QWORD PTR [esi+0x8]
1008f29e:	f3 0f 58 c3          	addss  xmm0,xmm3
1008f2a2:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f2a5:	66 0f 2f c2          	comisd xmm0,xmm2
1008f2a9:	76 29                	jbe    0x1008f2d4
1008f2ab:	0f 2e 89 10 0b 00 00 	ucomiss xmm1,DWORD PTR [ecx+0xb10]
1008f2b2:	9f                   	lahf
1008f2b3:	f6 c4 44             	test   ah,0x44
1008f2b6:	7b 1c                	jnp    0x1008f2d4
1008f2b8:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008f2bb:	f3 0f 5c 89 10 0b 00 	subss  xmm1,DWORD PTR [ecx+0xb10]
1008f2c2:	00 
1008f2c3:	f2 0f 5c d0          	subsd  xmm2,xmm0
1008f2c7:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008f2ca:	f2 0f 5e d0          	divsd  xmm2,xmm0
1008f2ce:	66 0f 5a c2          	cvtpd2ps xmm0,xmm2
1008f2d2:	eb 03                	jmp    0x1008f2d7
1008f2d4:	0f 57 c0             	xorps  xmm0,xmm0
1008f2d7:	83 7e 18 00          	cmp    DWORD PTR [esi+0x18],0x0
1008f2db:	74 0f                	je     0x1008f2ec
1008f2dd:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f2e0:	f2 0f 5c 05 c0 ee 13 	subsd  xmm0,QWORD PTR ds:0x1013eec0
1008f2e7:	10 
1008f2e8:	66 0f 5a f8          	cvtpd2ps xmm7,xmm0
1008f2ec:	f3 0f 10 81 48 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb48]
1008f2f3:	00 
1008f2f4:	f3 0f 5d df          	minss  xmm3,xmm7
1008f2f8:	f3 0f 5c 81 1c 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb1c]
1008f2ff:	00 
1008f300:	f3 0f 10 15 28 e4 13 	movss  xmm2,DWORD PTR ds:0x1013e428
1008f307:	10 
1008f308:	f3 0f 10 89 54 0b 00 	movss  xmm1,DWORD PTR [ecx+0xb54]
1008f30f:	00 
1008f310:	f3 0f 5c 89 28 0b 00 	subss  xmm1,DWORD PTR [ecx+0xb28]
1008f317:	00 
1008f318:	f3 0f 5f d3          	maxss  xmm2,xmm3
1008f31c:	f3 0f 10 1d 24 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e424
1008f323:	10 
1008f324:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f328:	f3 0f 58 c4          	addss  xmm0,xmm4
1008f32c:	f3 0f 10 25 2c e4 13 	movss  xmm4,DWORD PTR ds:0x1013e42c
1008f333:	10 
1008f334:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008f339:	f3 0f 10 81 4c 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb4c]
1008f340:	00 
1008f341:	f3 0f 5c 81 20 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb20]
1008f348:	00 
1008f349:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f34d:	f3 0f 58 c5          	addss  xmm0,xmm5
1008f351:	f3 0f 10 2d 1c e4 13 	movss  xmm5,DWORD PTR ds:0x1013e41c
1008f358:	10 
1008f359:	0f 2f cd             	comiss xmm1,xmm5
1008f35c:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1008f361:	f3 0f 10 81 50 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb50]
1008f368:	00 
1008f369:	f3 0f 5c 81 24 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb24]
1008f370:	00 
1008f371:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f375:	f3 0f 58 c6          	addss  xmm0,xmm6
1008f379:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1008f37e:	76 06                	jbe    0x1008f386
1008f380:	f3 0f 5c cb          	subss  xmm1,xmm3
1008f384:	eb 09                	jmp    0x1008f38f
1008f386:	0f 2f e1             	comiss xmm4,xmm1
1008f389:	76 04                	jbe    0x1008f38f
1008f38b:	f3 0f 58 cb          	addss  xmm1,xmm3
1008f38f:	f3 0f 10 81 58 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb58]
1008f396:	00 
1008f397:	f3 0f 5c 81 2c 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb2c]
1008f39e:	00 
1008f39f:	f3 0f 59 ca          	mulss  xmm1,xmm2
1008f3a3:	0f 2f c5             	comiss xmm0,xmm5
1008f3a6:	f3 0f 58 4d f0       	addss  xmm1,DWORD PTR [ebp-0x10]
1008f3ab:	76 06                	jbe    0x1008f3b3
1008f3ad:	f3 0f 5c c3          	subss  xmm0,xmm3
1008f3b1:	eb 09                	jmp    0x1008f3bc
1008f3b3:	0f 2f e0             	comiss xmm4,xmm0
1008f3b6:	76 04                	jbe    0x1008f3bc
1008f3b8:	f3 0f 58 c3          	addss  xmm0,xmm3
1008f3bc:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f3c0:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
1008f3c5:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
1008f3ca:	f3 0f 10 81 5c 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb5c]
1008f3d1:	00 
1008f3d2:	f3 0f 5c 81 30 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb30]
1008f3d9:	00 
1008f3da:	0f 2f c5             	comiss xmm0,xmm5
1008f3dd:	76 0f                	jbe    0x1008f3ee
1008f3df:	f3 0f 5c c3          	subss  xmm0,xmm3
1008f3e3:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f3e7:	f3 0f 58 45 e8       	addss  xmm0,DWORD PTR [ebp-0x18]
1008f3ec:	eb 38                	jmp    0x1008f426
1008f3ee:	0f 2f e0             	comiss xmm4,xmm0
1008f3f1:	76 04                	jbe    0x1008f3f7
1008f3f3:	f3 0f 58 c3          	addss  xmm0,xmm3
1008f3f7:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008f3fb:	f3 0f 58 45 e8       	addss  xmm0,DWORD PTR [ebp-0x18]
1008f400:	eb 24                	jmp    0x1008f426
1008f402:	0f 28 c8             	movaps xmm1,xmm0
1008f405:	85 c0                	test   eax,eax
1008f407:	74 22                	je     0x1008f42b
1008f409:	f3 0f 10 81 58 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb58]
1008f410:	00 
1008f411:	f3 0f 10 89 54 0b 00 	movss  xmm1,DWORD PTR [ecx+0xb54]
1008f418:	00 
1008f419:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
1008f41e:	f3 0f 10 81 5c 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb5c]
1008f425:	00 
1008f426:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1008f42b:	ff b6 a0 40 00 00    	push   DWORD PTR [esi+0x40a0]
1008f431:	0f 57 0d 30 e4 13 10 	xorps  xmm1,XMMWORD PTR ds:0x1013e430
1008f438:	8d 45 dc             	lea    eax,[ebp-0x24]
1008f43b:	50                   	push   eax
1008f43c:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
1008f441:	e8 ea 17 00 00       	call   0x10090c30
1008f446:	83 c4 08             	add    esp,0x8
1008f449:	ff 15 50 58 54 10    	call   DWORD PTR ds:0x10545850
1008f44f:	85 c0                	test   eax,eax
1008f451:	0f 85 c7 02 00 00    	jne    0x1008f71e
1008f457:	f3 0f 10 86 74 40 00 	movss  xmm0,DWORD PTR [esi+0x4074]
1008f45e:	00 
1008f45f:	f3 0f 11 05 18 0f 55 	movss  DWORD PTR ds:0x10550f18,xmm0
1008f466:	10 
1008f467:	f3 0f 10 86 78 40 00 	movss  xmm0,DWORD PTR [esi+0x4078]
1008f46e:	00 
1008f46f:	f3 0f 11 05 1c 0f 55 	movss  DWORD PTR ds:0x10550f1c,xmm0
1008f476:	10 
1008f477:	f3 0f 10 86 7c 40 00 	movss  xmm0,DWORD PTR [esi+0x407c]
1008f47e:	00 
1008f47f:	f3 0f 11 05 20 0f 55 	movss  DWORD PTR ds:0x10550f20,xmm0
1008f486:	10 
1008f487:	f3 0f 10 86 68 40 00 	movss  xmm0,DWORD PTR [esi+0x4068]
1008f48e:	00 
1008f48f:	f3 0f 11 05 28 0f 55 	movss  DWORD PTR ds:0x10550f28,xmm0
1008f496:	10 
1008f497:	f3 0f 10 86 6c 40 00 	movss  xmm0,DWORD PTR [esi+0x406c]
1008f49e:	00 
1008f49f:	f3 0f 11 05 2c 0f 55 	movss  DWORD PTR ds:0x10550f2c,xmm0
1008f4a6:	10 
1008f4a7:	f3 0f 10 86 70 40 00 	movss  xmm0,DWORD PTR [esi+0x4070]
1008f4ae:	00 
1008f4af:	68 28 0f 55 10       	push   0x10550f28
1008f4b4:	f3 0f 11 05 30 0f 55 	movss  DWORD PTR ds:0x10550f30,xmm0
1008f4bb:	10 
1008f4bc:	e8 6f 52 00 00       	call   0x10094730
1008f4c1:	f3 0f 10 86 80 40 00 	movss  xmm0,DWORD PTR [esi+0x4080]
1008f4c8:	00 
1008f4c9:	f3 0f 11 05 38 0f 55 	movss  DWORD PTR ds:0x10550f38,xmm0
1008f4d0:	10 
1008f4d1:	f3 0f 10 86 84 40 00 	movss  xmm0,DWORD PTR [esi+0x4084]
1008f4d8:	00 
1008f4d9:	f3 0f 11 05 3c 0f 55 	movss  DWORD PTR ds:0x10550f3c,xmm0
1008f4e0:	10 
1008f4e1:	f3 0f 10 86 88 40 00 	movss  xmm0,DWORD PTR [esi+0x4088]
1008f4e8:	00 
1008f4e9:	f3 0f 11 05 40 0f 55 	movss  DWORD PTR ds:0x10550f40,xmm0
1008f4f0:	10 
1008f4f1:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008f4f6:	f3 0f 5c 86 8c 40 00 	subss  xmm0,DWORD PTR [esi+0x408c]
1008f4fd:	00 
1008f4fe:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f504:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1008f509:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1008f50e:	f3 0f 5c 86 90 40 00 	subss  xmm0,DWORD PTR [esi+0x4090]
1008f515:	00 
1008f516:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f51c:	f3 0f 11 40 1c       	movss  DWORD PTR [eax+0x1c],xmm0
1008f521:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1008f526:	f3 0f 5c 86 94 40 00 	subss  xmm0,DWORD PTR [esi+0x4094]
1008f52d:	00 
1008f52e:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f534:	f3 0f 11 40 2c       	movss  DWORD PTR [eax+0x2c],xmm0
1008f539:	ff b6 a4 40 00 00    	push   DWORD PTR [esi+0x40a4]
1008f53f:	ff b6 a0 40 00 00    	push   DWORD PTR [esi+0x40a0]
1008f545:	68 18 0f 55 10       	push   0x10550f18
1008f54a:	e8 c1 19 00 00       	call   0x10090f10
1008f54f:	83 c4 10             	add    esp,0x10
1008f552:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1008f556:	0f 84 c2 01 00 00    	je     0x1008f71e
1008f55c:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f562:	f3 0f 10 8e 60 40 00 	movss  xmm1,DWORD PTR [esi+0x4060]
1008f569:	00 
1008f56a:	f2 0f 10 15 a8 17 15 	movsd  xmm2,QWORD PTR ds:0x101517a8
1008f571:	10 
1008f572:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f575:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008f579:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f57c:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f580:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f584:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f588:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1008f58c:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f592:	f3 0f 10 8e 64 40 00 	movss  xmm1,DWORD PTR [esi+0x4064]
1008f599:	00 
1008f59a:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f59d:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1008f5a2:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f5a5:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f5a9:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f5ad:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f5b1:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1008f5b6:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f5bc:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1008f5c1:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f5c4:	f2 0f 59 c2          	mulsd  xmm0,xmm2
1008f5c8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f5cc:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
1008f5d1:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f5d7:	f3 0f 10 8e 60 40 00 	movss  xmm1,DWORD PTR [esi+0x4060]
1008f5de:	00 
1008f5df:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f5e2:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1008f5e7:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f5ea:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f5ee:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f5f2:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f5f6:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1008f5fb:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f601:	f3 0f 10 8e 64 40 00 	movss  xmm1,DWORD PTR [esi+0x4064]
1008f608:	00 
1008f609:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f60c:	f3 0f 10 40 14       	movss  xmm0,DWORD PTR [eax+0x14]
1008f611:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f614:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f618:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f61c:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f620:	f3 0f 11 40 14       	movss  DWORD PTR [eax+0x14],xmm0
1008f625:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f62b:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
1008f630:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f633:	f2 0f 59 c2          	mulsd  xmm0,xmm2
1008f637:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f63b:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
1008f640:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f646:	f3 0f 10 8e 60 40 00 	movss  xmm1,DWORD PTR [esi+0x4060]
1008f64d:	00 
1008f64e:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f651:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1008f656:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f659:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f65d:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f661:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f665:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1008f66a:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f670:	f3 0f 10 8e 64 40 00 	movss  xmm1,DWORD PTR [esi+0x4064]
1008f677:	00 
1008f678:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f67b:	f3 0f 10 40 18       	movss  xmm0,DWORD PTR [eax+0x18]
1008f680:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f683:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f687:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f68b:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f68f:	f3 0f 11 40 18       	movss  DWORD PTR [eax+0x18],xmm0
1008f694:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f69a:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1008f69f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f6a2:	f2 0f 59 c2          	mulsd  xmm0,xmm2
1008f6a6:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f6aa:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
1008f6af:	f3 0f 10 8e 60 40 00 	movss  xmm1,DWORD PTR [esi+0x4060]
1008f6b6:	00 
1008f6b7:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f6bd:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f6c0:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008f6c5:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f6c8:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f6cc:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f6d0:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f6d4:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1008f6d9:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f6df:	f3 0f 10 8e 64 40 00 	movss  xmm1,DWORD PTR [esi+0x4064]
1008f6e6:	00 
1008f6e7:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008f6ea:	f3 0f 10 40 1c       	movss  xmm0,DWORD PTR [eax+0x1c]
1008f6ef:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f6f2:	f2 0f 59 ca          	mulsd  xmm1,xmm2
1008f6f6:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008f6fa:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f6fe:	f3 0f 11 40 1c       	movss  DWORD PTR [eax+0x1c],xmm0
1008f703:	8b 86 a4 40 00 00    	mov    eax,DWORD PTR [esi+0x40a4]
1008f709:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1008f70e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008f711:	f2 0f 59 c2          	mulsd  xmm0,xmm2
1008f715:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f719:	f3 0f 11 40 2c       	movss  DWORD PTR [eax+0x2c],xmm0
1008f71e:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f724:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008f729:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1008f72e:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f734:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1008f739:	f3 0f 11 40 1c       	movss  DWORD PTR [eax+0x1c],xmm0
1008f73e:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f744:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1008f749:	f3 0f 11 40 2c       	movss  DWORD PTR [eax+0x2c],xmm0
1008f74e:	0f 57 c0             	xorps  xmm0,xmm0
1008f751:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f754:	f3 0f 10 88 f0 02 00 	movss  xmm1,DWORD PTR [eax+0x2f0]
1008f75b:	00 
1008f75c:	0f 2e c8             	ucomiss xmm1,xmm0
1008f75f:	9f                   	lahf
1008f760:	f6 c4 44             	test   ah,0x44
1008f763:	0f 8b ea 00 00 00    	jnp    0x1008f853
1008f769:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008f76f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008f773:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008f777:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1008f77b:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f77e:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f784:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f78b:	00 
1008f78c:	f3 0f 59 41 04       	mulss  xmm0,DWORD PTR [ecx+0x4]
1008f791:	f3 0f 11 41 04       	movss  DWORD PTR [ecx+0x4],xmm0
1008f796:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f799:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f79f:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f7a6:	00 
1008f7a7:	f3 0f 59 41 08       	mulss  xmm0,DWORD PTR [ecx+0x8]
1008f7ac:	f3 0f 11 41 08       	movss  DWORD PTR [ecx+0x8],xmm0
1008f7b1:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f7b4:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f7ba:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f7c1:	00 
1008f7c2:	f3 0f 59 41 10       	mulss  xmm0,DWORD PTR [ecx+0x10]
1008f7c7:	f3 0f 11 41 10       	movss  DWORD PTR [ecx+0x10],xmm0
1008f7cc:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f7cf:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f7d5:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f7dc:	00 
1008f7dd:	f3 0f 59 41 14       	mulss  xmm0,DWORD PTR [ecx+0x14]
1008f7e2:	f3 0f 11 41 14       	movss  DWORD PTR [ecx+0x14],xmm0
1008f7e7:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f7ea:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f7f0:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f7f7:	00 
1008f7f8:	f3 0f 59 41 18       	mulss  xmm0,DWORD PTR [ecx+0x18]
1008f7fd:	f3 0f 11 41 18       	movss  DWORD PTR [ecx+0x18],xmm0
1008f802:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f805:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f80b:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f812:	00 
1008f813:	f3 0f 59 41 20       	mulss  xmm0,DWORD PTR [ecx+0x20]
1008f818:	f3 0f 11 41 20       	movss  DWORD PTR [ecx+0x20],xmm0
1008f81d:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f820:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f826:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f82d:	00 
1008f82e:	f3 0f 59 41 24       	mulss  xmm0,DWORD PTR [ecx+0x24]
1008f833:	f3 0f 11 41 24       	movss  DWORD PTR [ecx+0x24],xmm0
1008f838:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008f83b:	8b 8e a0 40 00 00    	mov    ecx,DWORD PTR [esi+0x40a0]
1008f841:	f3 0f 10 80 f0 02 00 	movss  xmm0,DWORD PTR [eax+0x2f0]
1008f848:	00 
1008f849:	f3 0f 59 41 28       	mulss  xmm0,DWORD PTR [ecx+0x28]
1008f84e:	f3 0f 11 41 28       	movss  DWORD PTR [ecx+0x28],xmm0
1008f853:	5e                   	pop    esi
1008f854:	8b e5                	mov    esp,ebp
1008f856:	5d                   	pop    ebp
1008f857:	c2 04 00             	ret    0x4
