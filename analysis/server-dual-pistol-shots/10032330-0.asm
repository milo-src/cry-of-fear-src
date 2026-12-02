
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032330 <.text+0x31330>:
10032330:	55                   	push   ebp
10032331:	8b ec                	mov    ebp,esp
10032333:	83 ec 34             	sub    esp,0x34
10032336:	53                   	push   ebx
10032337:	56                   	push   esi
10032338:	8b f1                	mov    esi,ecx
1003233a:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10032341:	0f 85 d7 07 00 00    	jne    0x10032b1e
10032347:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
1003234e:	0f 85 ca 07 00 00    	jne    0x10032b1e
10032354:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003235a:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1003235d:	8b 82 a8 01 00 00    	mov    eax,DWORD PTR [edx+0x1a8]
10032363:	a9 00 00 04 00       	test   eax,0x40000
10032368:	0f 85 b0 07 00 00    	jne    0x10032b1e
1003236e:	a9 00 02 00 00       	test   eax,0x200
10032373:	0f 84 a5 07 00 00    	je     0x10032b1e
10032379:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
1003237c:	8b 81 b0 22 00 00    	mov    eax,DWORD PTR [ecx+0x22b0]
10032382:	84 db                	test   bl,bl
10032384:	74 5d                	je     0x100323e3
10032386:	a8 01                	test   al,0x1
10032388:	0f 84 90 07 00 00    	je     0x10032b1e
1003238e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032393:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003239a:	00 
1003239b:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1003239e:	0f 87 7a 07 00 00    	ja     0x10032b1e
100323a4:	83 b9 dc 05 00 00 00 	cmp    DWORD PTR [ecx+0x5dc],0x0
100323ab:	0f 8f 8e 00 00 00    	jg     0x1003243f
100323b1:	8b 06                	mov    eax,DWORD PTR [esi]
100323b3:	8b ce                	mov    ecx,esi
100323b5:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
100323bb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100323c0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100323c4:	0f 5a c0             	cvtps2pd xmm0,xmm0
100323c7:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
100323ce:	10 
100323cf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100323d3:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100323da:	00 
100323db:	5e                   	pop    esi
100323dc:	5b                   	pop    ebx
100323dd:	8b e5                	mov    esp,ebp
100323df:	5d                   	pop    ebp
100323e0:	c2 04 00             	ret    0x4
100323e3:	a9 00 08 00 00       	test   eax,0x800
100323e8:	0f 84 30 07 00 00    	je     0x10032b1e
100323ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100323f3:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100323fa:	00 
100323fb:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100323fe:	0f 87 1a 07 00 00    	ja     0x10032b1e
10032404:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
1003240b:	7f 32                	jg     0x1003243f
1003240d:	8b 06                	mov    eax,DWORD PTR [esi]
1003240f:	8b ce                	mov    ecx,esi
10032411:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10032417:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003241c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032420:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032423:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
1003242a:	10 
1003242b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003242f:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10032436:	00 
10032437:	5e                   	pop    esi
10032438:	5b                   	pop    ebx
10032439:	8b e5                	mov    esp,ebp
1003243b:	5d                   	pop    ebp
1003243c:	c2 04 00             	ret    0x4
1003243f:	83 ba c4 01 00 00 03 	cmp    DWORD PTR [edx+0x1c4],0x3
10032446:	75 56                	jne    0x1003249e
10032448:	8b 06                	mov    eax,DWORD PTR [esi]
1003244a:	8b ce                	mov    ecx,esi
1003244c:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10032452:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032457:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003245b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003245e:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10032465:	10 
10032466:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003246a:	84 db                	test   bl,bl
1003246c:	74 18                	je     0x10032486
1003246e:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10032475:	10 
10032476:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003247d:	00 
1003247e:	5e                   	pop    esi
1003247f:	5b                   	pop    ebx
10032480:	8b e5                	mov    esp,ebp
10032482:	5d                   	pop    ebp
10032483:	c2 04 00             	ret    0x4
10032486:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003248d:	00 
1003248e:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10032495:	00 
10032496:	5e                   	pop    esi
10032497:	5b                   	pop    ebx
10032498:	8b e5                	mov    esp,ebp
1003249a:	5d                   	pop    ebp
1003249b:	c2 04 00             	ret    0x4
1003249e:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
100324a5:	10 
100324a6:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100324ab:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100324b0:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
100324b5:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
100324ba:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
100324bf:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
100324c4:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
100324c9:	f3 0f 59 c8          	mulss  xmm1,xmm0
100324cd:	f3 0f 59 f8          	mulss  xmm7,xmm0
100324d1:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100324d6:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
100324db:	f3 0f 59 c8          	mulss  xmm1,xmm0
100324df:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
100324e6:	10 
100324e7:	f3 0f 59 d8          	mulss  xmm3,xmm0
100324eb:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
100324f0:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
100324f5:	f3 0f 59 d0          	mulss  xmm2,xmm0
100324f9:	f3 0f 59 c8          	mulss  xmm1,xmm0
100324fd:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
10032504:	10 
10032505:	f3 0f 59 f0          	mulss  xmm6,xmm0
10032509:	f3 0f 59 e8          	mulss  xmm5,xmm0
1003250d:	f3 0f 59 e0          	mulss  xmm4,xmm0
10032511:	f3 0f 58 f3          	addss  xmm6,xmm3
10032515:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
1003251c:	10 
1003251d:	f3 0f 58 e9          	addss  xmm5,xmm1
10032521:	f3 0f 58 e2          	addss  xmm4,xmm2
10032525:	f3 0f 58 75 08       	addss  xmm6,DWORD PTR [ebp+0x8]
1003252a:	f3 0f 58 ef          	addss  xmm5,xmm7
1003252e:	f3 0f 58 65 fc       	addss  xmm4,DWORD PTR [ebp-0x4]
10032533:	84 db                	test   bl,bl
10032535:	0f 84 d4 00 00 00    	je     0x1003260f
1003253b:	f3 0f 11 6d dc       	movss  DWORD PTR [ebp-0x24],xmm5
10032540:	f3 0f 11 65 e0       	movss  DWORD PTR [ebp-0x20],xmm4
10032545:	f3 0f 11 75 d8       	movss  DWORD PTR [ebp-0x28],xmm6
1003254a:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1003254f:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10032554:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10032559:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
1003255e:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10032563:	f3 0f 59 c8          	mulss  xmm1,xmm0
10032567:	6a 01                	push   0x1
10032569:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
1003256f:	f3 0f 59 f0          	mulss  xmm6,xmm0
10032573:	51                   	push   ecx
10032574:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10032579:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1003257e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10032581:	f3 0f 59 f8          	mulss  xmm7,xmm0
10032585:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
1003258c:	10 
1003258d:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10032594:	00 
10032595:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
1003259c:	00 
1003259d:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
100325a2:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
100325a7:	f3 0f 59 d8          	mulss  xmm3,xmm0
100325ab:	f3 0f 59 c8          	mulss  xmm1,xmm0
100325af:	f3 0f 59 d0          	mulss  xmm2,xmm0
100325b3:	f3 0f 58 eb          	addss  xmm5,xmm3
100325b7:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
100325be:	00 
100325bf:	f3 0f 58 e1          	addss  xmm4,xmm1
100325c3:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
100325c8:	f3 0f 5c 6d 08       	subss  xmm5,DWORD PTR [ebp+0x8]
100325cd:	f3 0f 5c e6          	subss  xmm4,xmm6
100325d1:	f3 0f 58 c2          	addss  xmm0,xmm2
100325d5:	f3 0f 11 6d cc       	movss  DWORD PTR [ebp-0x34],xmm5
100325da:	f3 0f 11 65 d0       	movss  DWORD PTR [ebp-0x30],xmm4
100325df:	f3 0f 5c c7          	subss  xmm0,xmm7
100325e3:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
100325e8:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100325ed:	8d 45 d8             	lea    eax,[ebp-0x28]
100325f0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100325f5:	50                   	push   eax
100325f6:	8d 45 cc             	lea    eax,[ebp-0x34]
100325f9:	50                   	push   eax
100325fa:	e8 71 a9 0e 00       	call   0x1011cf70
100325ff:	f3 0f 10 0d 1c 5e 1a 	movss  xmm1,DWORD PTR ds:0x101a5e1c
10032606:	10 
10032607:	83 c4 14             	add    esp,0x14
1003260a:	e9 3e 01 00 00       	jmp    0x1003274d
1003260f:	f3 0f 11 6d d0       	movss  DWORD PTR [ebp-0x30],xmm5
10032614:	f3 0f 11 65 d4       	movss  DWORD PTR [ebp-0x2c],xmm4
10032619:	f3 0f 11 75 cc       	movss  DWORD PTR [ebp-0x34],xmm6
1003261e:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
10032623:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10032628:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
1003262d:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10032632:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10032637:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003263b:	6a 01                	push   0x1
1003263d:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
10032643:	f3 0f 59 f0          	mulss  xmm6,xmm0
10032647:	51                   	push   ecx
10032648:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
1003264d:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10032652:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10032655:	f3 0f 59 f8          	mulss  xmm7,xmm0
10032659:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10032660:	10 
10032661:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10032668:	00 
10032669:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10032670:	00 
10032671:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10032676:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
1003267b:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003267f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10032683:	f3 0f 59 d0          	mulss  xmm2,xmm0
10032687:	f3 0f 58 eb          	addss  xmm5,xmm3
1003268b:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10032692:	00 
10032693:	f3 0f 58 e1          	addss  xmm4,xmm1
10032697:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
1003269c:	f3 0f 58 6d 08       	addss  xmm5,DWORD PTR [ebp+0x8]
100326a1:	f3 0f 58 e6          	addss  xmm4,xmm6
100326a5:	f3 0f 58 c2          	addss  xmm0,xmm2
100326a9:	f3 0f 11 6d d8       	movss  DWORD PTR [ebp-0x28],xmm5
100326ae:	f3 0f 11 65 dc       	movss  DWORD PTR [ebp-0x24],xmm4
100326b3:	f3 0f 58 c7          	addss  xmm0,xmm7
100326b7:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
100326bc:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100326c1:	8d 45 cc             	lea    eax,[ebp-0x34]
100326c4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100326c9:	50                   	push   eax
100326ca:	8d 45 d8             	lea    eax,[ebp-0x28]
100326cd:	50                   	push   eax
100326ce:	e8 9d a8 0e 00       	call   0x1011cf70
100326d3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100326d9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100326dc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100326e2:	6a 00                	push   0x0
100326e4:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100326ea:	6a 01                	push   0x1
100326ec:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100326f2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100326f5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100326fb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10032701:	50                   	push   eax
10032702:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10032708:	68 e4 b5 1a 10       	push   0x101ab5e4
1003270d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10032713:	6a 01                	push   0x1
10032715:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003271b:	83 c4 34             	add    esp,0x34
1003271e:	8b ce                	mov    ecx,esi
10032720:	6a 00                	push   0x0
10032722:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10032728:	e8 d3 f7 ff ff       	call   0x10031f00
1003272d:	50                   	push   eax
1003272e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10032734:	6a 00                	push   0x0
10032736:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003273c:	83 c4 08             	add    esp,0x8
1003273f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10032745:	f3 0f 10 0d 68 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f68
1003274c:	10 
1003274d:	f3 0f 10 05 80 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1380
10032754:	10 
10032755:	83 ec 0c             	sub    esp,0xc
10032758:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003275e:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
10032763:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x40000000
1003276a:	40 
1003276b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
10032772:	40 
10032773:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10032778:	e8 33 6a 0c 00       	call   0x100f91b0
1003277d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032783:	f3 0f 10 05 24 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9724
1003278a:	10 
1003278b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003278e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
10032795:	40 00 00 
10032798:	74 0d                	je     0x100327a7
1003279a:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
100327a1:	10 
100327a2:	0f 28 c8             	movaps xmm1,xmm0
100327a5:	eb 15                	jmp    0x100327bc
100327a7:	f3 0f 10 0d 6c e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae06c
100327ae:	10 
100327af:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
100327b4:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
100327bb:	10 
100327bc:	83 ec 10             	sub    esp,0x10
100327bf:	83 c0 08             	add    eax,0x8
100327c2:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100327c9:	40 
100327ca:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
100327d0:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100327d6:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100327db:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100327e0:	50                   	push   eax
100327e1:	e8 fa 75 0e 00       	call   0x10119de0
100327e6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100327ec:	83 c4 14             	add    esp,0x14
100327ef:	6a 05                	push   0x5
100327f1:	e8 5a 02 0c 00       	call   0x100f2a50
100327f6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100327fc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100327ff:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
10032806:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003280c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003280f:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
10032814:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
10032819:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
1003281e:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
10032823:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
10032828:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
1003282d:	8d 45 cc             	lea    eax,[ebp-0x34]
10032830:	50                   	push   eax
10032831:	f3 0f 11 55 cc       	movss  DWORD PTR [ebp-0x34],xmm2
10032836:	f3 0f 11 4d d0       	movss  DWORD PTR [ebp-0x30],xmm1
1003283b:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10032840:	e8 db 6a 0e 00       	call   0x10119320
10032845:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003284b:	8d 55 e4             	lea    edx,[ebp-0x1c]
1003284e:	83 c4 04             	add    esp,0x4
10032851:	8b 01                	mov    eax,DWORD PTR [ecx]
10032853:	52                   	push   edx
10032854:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003285a:	51                   	push   ecx
1003285b:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032861:	8d 45 f0             	lea    eax,[ebp-0x10]
10032864:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1003286b:	50                   	push   eax
1003286c:	e8 2f d6 0a 00       	call   0x100dfea0
10032871:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032877:	8b 88 88 22 00 00    	mov    ecx,DWORD PTR [eax+0x2288]
1003287d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10032880:	51                   	push   ecx
10032881:	50                   	push   eax
10032882:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
10032888:	84 db                	test   bl,bl
1003288a:	0f 84 9e 00 00 00    	je     0x1003292e
10032890:	ff b6 10 02 00 00    	push   DWORD PTR [esi+0x210]
10032896:	6a 02                	push   0x2
10032898:	6a 03                	push   0x3
1003289a:	83 ec 10             	sub    esp,0x10
1003289d:	8b cc                	mov    ecx,esp
1003289f:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
100328a6:	46 
100328a7:	83 ec 0c             	sub    esp,0xc
100328aa:	89 01                	mov    DWORD PTR [ecx],eax
100328ac:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
100328b2:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100328b5:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
100328bb:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100328be:	8b c4                	mov    eax,esp
100328c0:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
100328c5:	83 ec 0c             	sub    esp,0xc
100328c8:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100328cc:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100328d1:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100328d6:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100328db:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100328e0:	8b c4                	mov    eax,esp
100328e2:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100328e7:	6a 01                	push   0x1
100328e9:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100328ed:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100328f2:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100328f7:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
100328fc:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10032901:	8d 45 cc             	lea    eax,[ebp-0x34]
10032904:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003290a:	50                   	push   eax
1003290b:	e8 90 63 05 00       	call   0x10088ca0
10032910:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032915:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032919:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10032920:	10 
10032921:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10032928:	10 
10032929:	e9 99 00 00 00       	jmp    0x100329c7
1003292e:	ff b6 18 02 00 00    	push   DWORD PTR [esi+0x218]
10032934:	6a 02                	push   0x2
10032936:	6a 03                	push   0x3
10032938:	83 ec 10             	sub    esp,0x10
1003293b:	8b cc                	mov    ecx,esp
1003293d:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10032944:	46 
10032945:	83 ec 0c             	sub    esp,0xc
10032948:	89 01                	mov    DWORD PTR [ecx],eax
1003294a:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
10032950:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10032953:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10032959:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1003295c:	8b c4                	mov    eax,esp
1003295e:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10032963:	83 ec 0c             	sub    esp,0xc
10032966:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003296a:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1003296f:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10032974:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10032979:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003297e:	8b c4                	mov    eax,esp
10032980:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
10032985:	6a 01                	push   0x1
10032987:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003298b:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
10032990:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10032995:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
1003299a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003299f:	8d 45 cc             	lea    eax,[ebp-0x34]
100329a2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100329a8:	50                   	push   eax
100329a9:	e8 f2 62 05 00       	call   0x10088ca0
100329ae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100329b3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100329b7:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100329be:	10 
100329bf:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100329c6:	00 
100329c7:	51                   	push   ecx
100329c8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100329ce:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100329d5:	e8 26 67 0c 00       	call   0x100f9100
100329da:	6a 0a                	push   0xa
100329dc:	6a 00                	push   0x0
100329de:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100329e4:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100329ea:	83 c4 08             	add    esp,0x8
100329ed:	8a 81 ea 21 00 00    	mov    al,BYTE PTR [ecx+0x21ea]
100329f3:	84 db                	test   bl,bl
100329f5:	74 0c                	je     0x10032a03
100329f7:	84 c0                	test   al,al
100329f9:	75 18                	jne    0x10032a13
100329fb:	ff 89 dc 05 00 00    	dec    DWORD PTR [ecx+0x5dc]
10032a01:	eb 0a                	jmp    0x10032a0d
10032a03:	84 c0                	test   al,al
10032a05:	75 0c                	jne    0x10032a13
10032a07:	ff 89 e0 05 00 00    	dec    DWORD PTR [ecx+0x5e0]
10032a0d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032a13:	8b 01                	mov    eax,DWORD PTR [ecx]
10032a15:	6a 01                	push   0x1
10032a17:	51                   	push   ecx
10032a18:	83 ec 0c             	sub    esp,0xc
10032a1b:	54                   	push   esp
10032a1c:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10032a22:	6a 01                	push   0x1
10032a24:	6a 00                	push   0x0
10032a26:	68 f4 de 1a 10       	push   0x101adef4
10032a2b:	e8 10 40 0e 00       	call   0x10116a40
10032a30:	83 c4 20             	add    esp,0x20
10032a33:	8b ce                	mov    ecx,esi
10032a35:	e8 06 3b 00 00       	call   0x10036540
10032a3a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032a40:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
10032a47:	00 00 00 
10032a4a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032a4f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032a53:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032a59:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032a5c:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10032a63:	10 
10032a64:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10032a68:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10032a6f:	00 
10032a70:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032a76:	84 db                	test   bl,bl
10032a78:	74 6b                	je     0x10032ae5
10032a7a:	8b 81 dc 05 00 00    	mov    eax,DWORD PTR [ecx+0x5dc]
10032a80:	f7 d8                	neg    eax
10032a82:	1b c0                	sbb    eax,eax
10032a84:	83 c0 03             	add    eax,0x3
10032a87:	50                   	push   eax
10032a88:	51                   	push   ecx
10032a89:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10032a8e:	e8 7d 64 00 00       	call   0x10038f10
10032a93:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10032a99:	8b ce                	mov    ecx,esi
10032a9b:	e8 30 f3 ff ff       	call   0x10031dd0
10032aa0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032aa5:	d8 00                	fadd   DWORD PTR [eax]
10032aa7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032aad:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10032ab3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10032ab6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10032abc:	6a 00                	push   0x0
10032abe:	ff 35 14 66 22 10    	push   DWORD PTR ds:0x10226614
10032ac4:	6a 01                	push   0x1
10032ac6:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10032acc:	6a 00                	push   0x0
10032ace:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10032ad4:	83 c4 14             	add    esp,0x14
10032ad7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10032add:	5e                   	pop    esi
10032ade:	5b                   	pop    ebx
10032adf:	8b e5                	mov    esp,ebp
10032ae1:	5d                   	pop    ebp
10032ae2:	c2 04 00             	ret    0x4
10032ae5:	8b 06                	mov    eax,DWORD PTR [esi]
10032ae7:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
10032aee:	8b ce                	mov    ecx,esi
10032af0:	6a 00                	push   0x0
10032af2:	6a 01                	push   0x1
10032af4:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10032afa:	74 04                	je     0x10032b00
10032afc:	6a 02                	push   0x2
10032afe:	eb 02                	jmp    0x10032b02
10032b00:	6a 03                	push   0x3
10032b02:	ff d0                	call   eax
10032b04:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10032b0a:	8b ce                	mov    ecx,esi
10032b0c:	e8 bf f2 ff ff       	call   0x10031dd0
10032b11:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032b16:	d8 00                	fadd   DWORD PTR [eax]
10032b18:	d9 9e d0 01 00 00    	fstp   DWORD PTR [esi+0x1d0]
10032b1e:	5e                   	pop    esi
10032b1f:	5b                   	pop    ebx
10032b20:	8b e5                	mov    esp,ebp
10032b22:	5d                   	pop    ebp
10032b23:	c2 04 00             	ret    0x4
