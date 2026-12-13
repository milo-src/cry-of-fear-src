
D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll:     file format pei-i386


Disassembly of section .text:

10067260 <.text+0x66260>:
10067260:	55                                              	push   ebp
10067261:	8b ec                                           	mov    ebp,esp
10067263:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067268:	83 ec 40                                        	sub    esp,0x40
1006726b:	f3 0f 10 08                                     	movss  xmm1,DWORD PTR [eax]
1006726f:	56                                              	push   esi
10067270:	57                                              	push   edi
10067271:	8b f9                                           	mov    edi,ecx
10067273:	f3 0f 10 87 cc 01 00 00                         	movss  xmm0,DWORD PTR [edi+0x1cc]
1006727b:	0f 2f c1                                        	comiss xmm0,xmm1
1006727e:	0f 87 25 06 00 00                               	ja     0x100678a9
10067284:	83 bf 28 01 00 00 00                            	cmp    DWORD PTR [edi+0x128],0x0
1006728b:	0f 85 18 06 00 00                               	jne    0x100678a9
10067291:	83 bf 40 01 00 00 00                            	cmp    DWORD PTR [edi+0x140],0x0
10067298:	0f 85 0b 06 00 00                               	jne    0x100678a9
1006729e:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100672a4:	f6 80 b0 22 00 00 01                            	test   BYTE PTR [eax+0x22b0],0x1
100672ab:	0f 84 f8 05 00 00                               	je     0x100678a9
100672b1:	8b 40 04                                        	mov    eax,DWORD PTR [eax+0x4]
100672b4:	83 b8 c4 01 00 00 03                            	cmp    DWORD PTR [eax+0x1c4],0x3
100672bb:	75 4b                                           	jne    0x10067308
100672bd:	0f 2f 8f b0 01 00 00                            	comiss xmm1,DWORD PTR [edi+0x1b0]
100672c4:	0f 86 df 05 00 00                               	jbe    0x100678a9
100672ca:	8b 07                                           	mov    eax,DWORD PTR [edi]
100672cc:	6a 00                                           	push   0x0
100672ce:	6a 01                                           	push   0x1
100672d0:	6a 12                                           	push   0x12
100672d2:	ff 90 98 01 00 00                               	call   DWORD PTR [eax+0x198]
100672d8:	8b 07                                           	mov    eax,DWORD PTR [edi]
100672da:	8b cf                                           	mov    ecx,edi
100672dc:	ff 90 90 01 00 00                               	call   DWORD PTR [eax+0x190]
100672e2:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
100672e7:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
100672eb:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
100672ee:	f2 0f 58 05 18 1e 1a 10                         	addsd  xmm0,QWORD PTR ds:0x101a1e18
100672f6:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
100672fa:	f3 0f 11 87 b0 01 00 00                         	movss  DWORD PTR [edi+0x1b0],xmm0
10067302:	5f                                              	pop    edi
10067303:	5e                                              	pop    esi
10067304:	8b e5                                           	mov    esp,ebp
10067306:	5d                                              	pop    ebp
10067307:	c3                                              	ret
10067308:	83 bf e4 01 00 00 00                            	cmp    DWORD PTR [edi+0x1e4],0x0
1006730f:	7f 17                                           	jg     0x10067328
10067311:	83 bf b8 01 00 00 00                            	cmp    DWORD PTR [edi+0x1b8],0x0
10067318:	75 a3                                           	jne    0x100672bd
1006731a:	8b 07                                           	mov    eax,DWORD PTR [edi]
1006731c:	ff 90 c0 01 00 00                               	call   DWORD PTR [eax+0x1c0]
10067322:	5f                                              	pop    edi
10067323:	5e                                              	pop    esi
10067324:	8b e5                                           	mov    esp,ebp
10067326:	5d                                              	pop    ebp
10067327:	c3                                              	ret
10067328:	ff b0 0c 02 00 00                               	push   DWORD PTR [eax+0x20c]
1006732e:	6a 00                                           	push   0x0
10067330:	ff 35 90 64 22 10                               	push   DWORD PTR ds:0x10226490
10067336:	6a 01                                           	push   0x1
10067338:	ff 15 00 30 22 10                               	call   DWORD PTR ds:0x10223000
1006733e:	8b 47 04                                        	mov    eax,DWORD PTR [edi+0x4]
10067341:	ff b0 0c 02 00 00                               	push   DWORD PTR [eax+0x20c]
10067347:	ff 15 64 30 22 10                               	call   DWORD PTR ds:0x10223064
1006734d:	50                                              	push   eax
1006734e:	ff 15 10 30 22 10                               	call   DWORD PTR ds:0x10223010
10067354:	68 e4 b5 1a 10                                  	push   0x101ab5e4
10067359:	ff 15 20 30 22 10                               	call   DWORD PTR ds:0x10223020
1006735f:	6a 01                                           	push   0x1
10067361:	ff 15 08 30 22 10                               	call   DWORD PTR ds:0x10223008
10067367:	68 c8 76 1b 10                                  	push   0x101b76c8
1006736c:	ff 15 20 30 22 10                               	call   DWORD PTR ds:0x10223020
10067372:	6a 00                                           	push   0x0
10067374:	ff 15 10 30 22 10                               	call   DWORD PTR ds:0x10223010
1006737a:	83 c4 28                                        	add    esp,0x28
1006737d:	ff 15 04 30 22 10                               	call   DWORD PTR ds:0x10223004
10067383:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
10067389:	80 b9 ea 21 00 00 00                            	cmp    BYTE PTR [ecx+0x21ea],0x0
10067390:	75 06                                           	jne    0x10067398
10067392:	ff 8f e4 01 00 00                               	dec    DWORD PTR [edi+0x1e4]
10067398:	8b 01                                           	mov    eax,DWORD PTR [ecx]
1006739a:	8d 55 d8                                        	lea    edx,[ebp-0x28]
1006739d:	8b b1 14 28 00 00                               	mov    esi,DWORD PTR [ecx+0x2814]
100673a3:	52                                              	push   edx
100673a4:	ff 90 28 02 00 00                               	call   DWORD PTR [eax+0x228]
100673aa:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
100673af:	f3 0f 10 05 28 97 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a9728
100673b7:	f3 0f 10 65 d8                                  	movss  xmm4,DWORD PTR [ebp-0x28]
100673bc:	6a 00                                           	push   0x0
100673be:	f3 0f 10 48 40                                  	movss  xmm1,DWORD PTR [eax+0x40]
100673c3:	f3 0f 10 50 44                                  	movss  xmm2,DWORD PTR [eax+0x44]
100673c8:	f3 0f 10 58 48                                  	movss  xmm3,DWORD PTR [eax+0x48]
100673cd:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100673d3:	f3 0f 59 c8                                     	mulss  xmm1,xmm0
100673d7:	6a 00                                           	push   0x0
100673d9:	f3 0f 59 d0                                     	mulss  xmm2,xmm0
100673dd:	6a 00                                           	push   0x0
100673df:	ff b7 68 01 00 00                               	push   DWORD PTR [edi+0x168]
100673e5:	f3 0f 59 d8                                     	mulss  xmm3,xmm0
100673e9:	f3 0f 58 e1                                     	addss  xmm4,xmm1
100673ed:	83 ec 08                                        	sub    esp,0x8
100673f0:	f3 0f 10 4d dc                                  	movss  xmm1,DWORD PTR [ebp-0x24]
100673f5:	f3 0f 10 45 e0                                  	movss  xmm0,DWORD PTR [ebp-0x20]
100673fa:	f3 0f 58 ca                                     	addss  xmm1,xmm2
100673fe:	f3 0f 58 c3                                     	addss  xmm0,xmm3
10067402:	c7 44 24 04 00 00 00 00                         	mov    DWORD PTR [esp+0x4],0x0
1006740a:	f3 0f 11 65 cc                                  	movss  DWORD PTR [ebp-0x34],xmm4
1006740f:	c7 04 24 00 00 00 00                            	mov    DWORD PTR [esp],0x0
10067416:	f3 0f 11 4d d0                                  	movss  DWORD PTR [ebp-0x30],xmm1
1006741b:	f3 0f 11 45 d4                                  	movss  DWORD PTR [ebp-0x2c],xmm0
10067420:	8b 48 04                                        	mov    ecx,DWORD PTR [eax+0x4]
10067423:	8d 45 cc                                        	lea    eax,[ebp-0x34]
10067426:	50                                              	push   eax
10067427:	8d 41 08                                        	lea    eax,[ecx+0x8]
1006742a:	50                                              	push   eax
1006742b:	0f b7 05 50 1f 23 10                            	movzx  eax,WORD PTR ds:0x10231f50
10067432:	51                                              	push   ecx
10067433:	c7 04 24 00 00 00 00                            	mov    DWORD PTR [esp],0x0
1006743a:	50                                              	push   eax
1006743b:	ff b1 0c 02 00 00                               	push   DWORD PTR [ecx+0x20c]
10067441:	33 c0                                           	xor    eax,eax
10067443:	83 fe 01                                        	cmp    esi,0x1
10067446:	0f 95 c0                                        	setne  al
10067449:	50                                              	push   eax
1006744a:	ff 15 34 31 22 10                               	call   DWORD PTR ds:0x10223134
10067450:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
10067456:	83 c4 30                                        	add    esp,0x30
10067459:	6a 00                                           	push   0x0
1006745b:	68 34 78 1b 10                                  	push   0x101b7834
10067460:	e8 db 2d 08 00                                  	call   0x100ea240
10067465:	80 bf 06 01 00 00 00                            	cmp    BYTE PTR [edi+0x106],0x0
1006746c:	f3 0f 10 05 b8 1e 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1eb8
10067474:	f3 0f 11 45 fc                                  	movss  DWORD PTR [ebp-0x4],xmm0
10067479:	75 17                                           	jne    0x10067492
1006747b:	6a 09                                           	push   0x9
1006747d:	6a f7                                           	push   0xfffffff7
1006747f:	ff 15 b0 30 22 10                               	call   DWORD PTR ds:0x102230b0
10067485:	f3 0f 10 05 b8 1e 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1eb8
1006748d:	0f 28 d0                                        	movaps xmm2,xmm0
10067490:	eb 1a                                           	jmp    0x100674ac
10067492:	6a 04                                           	push   0x4
10067494:	6a fc                                           	push   0xfffffffc
10067496:	ff 15 b0 30 22 10                               	call   DWORD PTR ds:0x102230b0
1006749c:	f3 0f 10 15 a0 1e 1a 10                         	movss  xmm2,DWORD PTR ds:0x101a1ea0
100674a4:	f3 0f 10 05 80 13 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1380
100674ac:	66 0f 6e c8                                     	movd   xmm1,eax
100674b0:	83 c4 08                                        	add    esp,0x8
100674b3:	83 ec 0c                                        	sub    esp,0xc
100674b6:	0f 5b c9                                        	cvtdq2ps xmm1,xmm1
100674b9:	f3 0f 11 44 24 08                               	movss  DWORD PTR [esp+0x8],xmm0
100674bf:	f3 0f 11 54 24 04                               	movss  DWORD PTR [esp+0x4],xmm2
100674c5:	f3 0f 11 0c 24                                  	movss  DWORD PTR [esp],xmm1
100674ca:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
100674d0:	e8 db 1c 09 00                                  	call   0x100f91b0
100674d5:	80 bf 06 01 00 00 00                            	cmp    BYTE PTR [edi+0x106],0x0
100674dc:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100674e2:	f3 0f 10 05 24 97 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a9724
100674ea:	8b 40 04                                        	mov    eax,DWORD PTR [eax+0x4]
100674ed:	75 4d                                           	jne    0x1006753c
100674ef:	f7 80 a8 01 00 00 00 40 00 00                   	test   DWORD PTR [eax+0x1a8],0x4000
100674f9:	74 1a                                           	je     0x10067515
100674fb:	f3 0f 10 0d bc 79 1b 10                         	movss  xmm1,DWORD PTR ds:0x101b79bc
10067503:	0f 28 d0                                        	movaps xmm2,xmm0
10067506:	f3 0f 10 1d 70 e0 1a 10                         	movss  xmm3,DWORD PTR ds:0x101ae070
1006750e:	f3 0f 10 45 fc                                  	movss  xmm0,DWORD PTR [ebp-0x4]
10067513:	eb 66                                           	jmp    0x1006757b
10067515:	f3 0f 10 05 1c 5e 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a5e1c
1006751d:	f3 0f 10 15 e0 79 1b 10                         	movss  xmm2,DWORD PTR ds:0x101b79e0
10067525:	f3 0f 10 0d 0c 05 1b 10                         	movss  xmm1,DWORD PTR ds:0x101b050c
1006752d:	f3 0f 10 1d bc 79 1b 10                         	movss  xmm3,DWORD PTR ds:0x101b79bc
10067535:	f3 0f 11 45 fc                                  	movss  DWORD PTR [ebp-0x4],xmm0
1006753a:	eb 3f                                           	jmp    0x1006757b
1006753c:	f7 80 a8 01 00 00 00 40 00 00                   	test   DWORD PTR [eax+0x1a8],0x4000
10067546:	74 18                                           	je     0x10067560
10067548:	f3 0f 10 05 80 13 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1380
10067550:	f3 0f 10 0d cc 1d 1a 10                         	movss  xmm1,DWORD PTR ds:0x101a1dcc
10067558:	0f 28 d0                                        	movaps xmm2,xmm0
1006755b:	0f 28 d9                                        	movaps xmm3,xmm1
1006755e:	eb 1b                                           	jmp    0x1006757b
10067560:	f3 0f 10 0d 74 e0 1a 10                         	movss  xmm1,DWORD PTR ds:0x101ae074
10067568:	0f 28 d0                                        	movaps xmm2,xmm0
1006756b:	f3 0f 10 1d 6c e0 1a 10                         	movss  xmm3,DWORD PTR ds:0x101ae06c
10067573:	f3 0f 10 05 80 13 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1380
1006757b:	83 ec 10                                        	sub    esp,0x10
1006757e:	83 c0 08                                        	add    eax,0x8
10067581:	f3 0f 11 44 24 0c                               	movss  DWORD PTR [esp+0xc],xmm0
10067587:	f3 0f 11 5c 24 08                               	movss  DWORD PTR [esp+0x8],xmm3
1006758d:	f3 0f 11 4c 24 04                               	movss  DWORD PTR [esp+0x4],xmm1
10067593:	f3 0f 11 14 24                                  	movss  DWORD PTR [esp],xmm2
10067598:	50                                              	push   eax
10067599:	e8 42 28 0b 00                                  	call   0x10119de0
1006759e:	8b 07                                           	mov    eax,DWORD PTR [edi]
100675a0:	83 c4 14                                        	add    esp,0x14
100675a3:	8b cf                                           	mov    ecx,edi
100675a5:	6a 00                                           	push   0x0
100675a7:	6a 01                                           	push   0x1
100675a9:	6a 03                                           	push   0x3
100675ab:	ff 90 98 01 00 00                               	call   DWORD PTR [eax+0x198]
100675b1:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
100675b7:	6a 05                                           	push   0x5
100675b9:	e8 92 b4 08 00                                  	call   0x100f2a50
100675be:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100675c4:	8b 40 04                                        	mov    eax,DWORD PTR [eax+0x4]
100675c7:	83 88 18 01 00 00 02                            	or     DWORD PTR [eax+0x118],0x2
100675ce:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100675d4:	8b 40 04                                        	mov    eax,DWORD PTR [eax+0x4]
100675d7:	f3 0f 10 50 68                                  	movss  xmm2,DWORD PTR [eax+0x68]
100675dc:	f3 0f 10 48 6c                                  	movss  xmm1,DWORD PTR [eax+0x6c]
100675e1:	f3 0f 10 40 70                                  	movss  xmm0,DWORD PTR [eax+0x70]
100675e6:	f3 0f 58 50 74                                  	addss  xmm2,DWORD PTR [eax+0x74]
100675eb:	f3 0f 58 48 78                                  	addss  xmm1,DWORD PTR [eax+0x78]
100675f0:	f3 0f 58 40 7c                                  	addss  xmm0,DWORD PTR [eax+0x7c]
100675f5:	8d 45 c0                                        	lea    eax,[ebp-0x40]
100675f8:	50                                              	push   eax
100675f9:	f3 0f 11 55 c0                                  	movss  DWORD PTR [ebp-0x40],xmm2
100675fe:	f3 0f 11 4d c4                                  	movss  DWORD PTR [ebp-0x3c],xmm1
10067603:	f3 0f 11 45 c8                                  	movss  DWORD PTR [ebp-0x38],xmm0
10067608:	e8 13 1d 0b 00                                  	call   0x10119320
1006760d:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
10067613:	8d 55 e4                                        	lea    edx,[ebp-0x1c]
10067616:	83 c4 04                                        	add    esp,0x4
10067619:	8b 01                                           	mov    eax,DWORD PTR [ecx]
1006761b:	52                                              	push   edx
1006761c:	ff 90 28 02 00 00                               	call   DWORD PTR [eax+0x228]
10067622:	51                                              	push   ecx
10067623:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
10067629:	8d 45 f0                                        	lea    eax,[ebp-0x10]
1006762c:	c7 04 24 d4 d0 31 3e                            	mov    DWORD PTR [esp],0x3e31d0d4
10067633:	50                                              	push   eax
10067634:	e8 67 88 07 00                                  	call   0x100dfea0
10067639:	f3 0f 10 87 98 01 00 00                         	movss  xmm0,DWORD PTR [edi+0x198]
10067641:	f3 0f 58 87 9c 01 00 00                         	addss  xmm0,DWORD PTR [edi+0x19c]
10067649:	f3 0f 11 87 9c 01 00 00                         	movss  DWORD PTR [edi+0x19c],xmm0
10067651:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067656:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
1006765a:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
10067660:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
10067663:	f2 0f 58 05 d8 79 1b 10                         	addsd  xmm0,QWORD PTR ds:0x101b79d8
1006766b:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
1006766f:	f3 0f 11 87 a0 01 00 00                         	movss  DWORD PTR [edi+0x1a0],xmm0
10067677:	8b 88 88 22 00 00                               	mov    ecx,DWORD PTR [eax+0x2288]
1006767d:	8b 40 04                                        	mov    eax,DWORD PTR [eax+0x4]
10067680:	51                                              	push   ecx
10067681:	50                                              	push   eax
10067682:	f3 0f 2c 05 64 68 22 10                         	cvttss2si eax,DWORD PTR ds:0x10226864
1006768a:	50                                              	push   eax
1006768b:	6a 02                                           	push   0x2
1006768d:	6a 17                                           	push   0x17
1006768f:	83 ec 10                                        	sub    esp,0x10
10067692:	80 bf 06 01 00 00 00                            	cmp    BYTE PTR [edi+0x106],0x0
10067699:	c7 44 24 0c 00 00 00 46                         	mov    DWORD PTR [esp+0xc],0x46000000
100676a1:	75 1e                                           	jne    0x100676c1
100676a3:	8b 87 8c 01 00 00                               	mov    eax,DWORD PTR [edi+0x18c]
100676a9:	8b cc                                           	mov    ecx,esp
100676ab:	89 01                                           	mov    DWORD PTR [ecx],eax
100676ad:	8b 87 90 01 00 00                               	mov    eax,DWORD PTR [edi+0x190]
100676b3:	89 41 04                                        	mov    DWORD PTR [ecx+0x4],eax
100676b6:	8b 87 94 01 00 00                               	mov    eax,DWORD PTR [edi+0x194]
100676bc:	89 41 08                                        	mov    DWORD PTR [ecx+0x8],eax
100676bf:	eb 16                                           	jmp    0x100676d7
100676c1:	8b c4                                           	mov    eax,esp
100676c3:	c7 00 46 08 0f 3c                               	mov    DWORD PTR [eax],0x3c0f0846
100676c9:	c7 40 04 46 08 0f 3c                            	mov    DWORD PTR [eax+0x4],0x3c0f0846
100676d0:	c7 40 08 46 08 0f 3c                            	mov    DWORD PTR [eax+0x8],0x3c0f0846
100676d7:	f3 0f 10 45 f0                                  	movss  xmm0,DWORD PTR [ebp-0x10]
100676dc:	83 ec 0c                                        	sub    esp,0xc
100676df:	8b c4                                           	mov    eax,esp
100676e1:	83 ec 0c                                        	sub    esp,0xc
100676e4:	f3 0f 11 00                                     	movss  DWORD PTR [eax],xmm0
100676e8:	f3 0f 10 45 f4                                  	movss  xmm0,DWORD PTR [ebp-0xc]
100676ed:	f3 0f 11 40 04                                  	movss  DWORD PTR [eax+0x4],xmm0
100676f2:	f3 0f 10 45 f8                                  	movss  xmm0,DWORD PTR [ebp-0x8]
100676f7:	f3 0f 11 40 08                                  	movss  DWORD PTR [eax+0x8],xmm0
100676fc:	8b c4                                           	mov    eax,esp
100676fe:	f3 0f 10 45 e4                                  	movss  xmm0,DWORD PTR [ebp-0x1c]
10067703:	6a 01                                           	push   0x1
10067705:	f3 0f 11 00                                     	movss  DWORD PTR [eax],xmm0
10067709:	f3 0f 10 45 e8                                  	movss  xmm0,DWORD PTR [ebp-0x18]
1006770e:	f3 0f 11 40 04                                  	movss  DWORD PTR [eax+0x4],xmm0
10067713:	f3 0f 10 45 ec                                  	movss  xmm0,DWORD PTR [ebp-0x14]
10067718:	f3 0f 11 40 08                                  	movss  DWORD PTR [eax+0x8],xmm0
1006771d:	8d 45 c0                                        	lea    eax,[ebp-0x40]
10067720:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
10067726:	50                                              	push   eax
10067727:	e8 74 15 02 00                                  	call   0x10088ca0
1006772c:	80 bf 06 01 00 00 00                            	cmp    BYTE PTR [edi+0x106],0x0
10067733:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067738:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
1006773c:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
1006773f:	f2 0f 58 05 c0 79 1b 10                         	addsd  xmm0,QWORD PTR ds:0x101b79c0
10067747:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
1006774b:	f3 0f 11 87 d8 01 00 00                         	movss  DWORD PTR [edi+0x1d8],xmm0
10067753:	75 0a                                           	jne    0x1006775f
10067755:	f3 0f 10 05 24 97 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a9724
1006775d:	eb 08                                           	jmp    0x10067767
1006775f:	f3 0f 10 05 a0 1e 1a 10                         	movss  xmm0,DWORD PTR ds:0x101a1ea0
10067767:	51                                              	push   ecx
10067768:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
1006776e:	f3 0f 11 04 24                                  	movss  DWORD PTR [esp],xmm0
10067773:	e8 88 19 09 00                                  	call   0x100f9100
10067778:	8b 8f 60 01 00 00                               	mov    ecx,DWORD PTR [edi+0x160]
1006777e:	6a 01                                           	push   0x1
10067780:	51                                              	push   ecx
10067781:	83 ec 0c                                        	sub    esp,0xc
10067784:	8b 01                                           	mov    eax,DWORD PTR [ecx]
10067786:	54                                              	push   esp
10067787:	ff 90 04 01 00 00                               	call   DWORD PTR [eax+0x104]
1006778d:	6a 01                                           	push   0x1
1006778f:	6a 00                                           	push   0x0
10067791:	68 48 76 1b 10                                  	push   0x101b7648
10067796:	e8 a5 f2 0a 00                                  	call   0x10116a40
1006779b:	83 c4 20                                        	add    esp,0x20
1006779e:	80 bf 06 01 00 00 00                            	cmp    BYTE PTR [edi+0x106],0x0
100677a5:	74 2a                                           	je     0x100677d1
100677a7:	c7 87 f8 01 00 00 01 00 00 00                   	mov    DWORD PTR [edi+0x1f8],0x1
100677b1:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
100677b6:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
100677ba:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
100677bd:	f2 0f 58 05 50 9b 1a 10                         	addsd  xmm0,QWORD PTR ds:0x101a9b50
100677c5:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
100677c9:	f3 0f 11 87 fc 01 00 00                         	movss  DWORD PTR [edi+0x1fc],xmm0
100677d1:	c7 87 00 02 00 00 01 00 00 00                   	mov    DWORD PTR [edi+0x200],0x1
100677db:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
100677e0:	f2 0f 10 0d d0 79 1b 10                         	movsd  xmm1,QWORD PTR ds:0x101b79d0
100677e8:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
100677ec:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
100677ef:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
100677f5:	f2 0f 58 05 c8 79 1b 10                         	addsd  xmm0,QWORD PTR ds:0x101b79c8
100677fd:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
10067801:	f3 0f 11 87 04 02 00 00                         	movss  DWORD PTR [edi+0x204],xmm0
10067809:	c7 80 98 22 00 00 01 00 00 00                   	mov    DWORD PTR [eax+0x2298],0x1
10067813:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067818:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
1006781c:	8b 87 60 01 00 00                               	mov    eax,DWORD PTR [edi+0x160]
10067822:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
10067825:	f2 0f 58 05 10 1e 1a 10                         	addsd  xmm0,QWORD PTR ds:0x101a1e10
1006782d:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
10067831:	f3 0f 11 80 a0 22 00 00                         	movss  DWORD PTR [eax+0x22a0],xmm0
10067839:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
1006783e:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
10067842:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
10067845:	f2 0f 58 c1                                     	addsd  xmm0,xmm1
10067849:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
1006784d:	f3 0f 11 87 cc 01 00 00                         	movss  DWORD PTR [edi+0x1cc],xmm0
10067855:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
1006785a:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
1006785e:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
10067861:	f2 0f 58 c1                                     	addsd  xmm0,xmm1
10067865:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
10067869:	f3 0f 11 87 d0 01 00 00                         	movss  DWORD PTR [edi+0x1d0],xmm0
10067871:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067876:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
1006787a:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
1006787d:	f2 0f 58 c1                                     	addsd  xmm0,xmm1
10067881:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
10067885:	f3 0f 11 87 d4 01 00 00                         	movss  DWORD PTR [edi+0x1d4],xmm0
1006788d:	a1 88 31 22 10                                  	mov    eax,ds:0x10223188
10067892:	f3 0f 10 00                                     	movss  xmm0,DWORD PTR [eax]
10067896:	0f 5a c0                                        	cvtps2pd xmm0,xmm0
10067899:	f2 0f 58 c1                                     	addsd  xmm0,xmm1
1006789d:	66 0f 5a c0                                     	cvtpd2ps xmm0,xmm0
100678a1:	f3 0f 11 87 d8 01 00 00                         	movss  DWORD PTR [edi+0x1d8],xmm0
100678a9:	5f                                              	pop    edi
100678aa:	5e                                              	pop    esi
100678ab:	8b e5                                           	mov    esp,ebp
100678ad:	5d                                              	pop    ebp
100678ae:	c3                                              	ret
