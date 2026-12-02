
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10092390 <.text+0x91390>:
10092390:	55                   	push   ebp
10092391:	8b ec                	mov    ebp,esp
10092393:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
10092398:	83 ec 14             	sub    esp,0x14
1009239b:	83 38 00             	cmp    DWORD PTR [eax],0x0
1009239e:	0f 84 a8 04 00 00    	je     0x1009284c
100923a4:	56                   	push   esi
100923a5:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100923ab:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100923b1:	c7 05 44 02 19 10 00 	mov    DWORD PTR ds:0x10190244,0x0
100923b8:	00 00 00 
100923bb:	d9 5d f0             	fstp   DWORD PTR [ebp-0x10]
100923be:	8b 01                	mov    eax,DWORD PTR [ecx]
100923c0:	85 c0                	test   eax,eax
100923c2:	75 04                	jne    0x100923c8
100923c4:	33 f6                	xor    esi,esi
100923c6:	eb 08                	jmp    0x100923d0
100923c8:	6b c0 34             	imul   eax,eax,0x34
100923cb:	8d 71 04             	lea    esi,[ecx+0x4]
100923ce:	03 f0                	add    esi,eax
100923d0:	53                   	push   ebx
100923d1:	57                   	push   edi
100923d2:	68 0c 1c 15 10       	push   0x10151c0c
100923d7:	e8 a4 21 00 00       	call   0x10094580
100923dc:	50                   	push   eax
100923dd:	ff 15 00 27 1b 10    	call   DWORD PTR ds:0x101b2700
100923e3:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
100923e9:	8b d8                	mov    ebx,eax
100923eb:	6a 00                	push   0x0
100923ed:	53                   	push   ebx
100923ee:	8b 49 2c             	mov    ecx,DWORD PTR [ecx+0x2c]
100923f1:	ff d1                	call   ecx
100923f3:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
100923f9:	6a 05                	push   0x5
100923fb:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100923fe:	ff d1                	call   ecx
10092400:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092405:	6a 01                	push   0x1
10092407:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1009240a:	ff d0                	call   eax
1009240c:	68 e4 96 14 10       	push   0x101496e4
10092411:	e8 6a 21 00 00       	call   0x10094580
10092416:	50                   	push   eax
10092417:	ff 15 00 27 1b 10    	call   DWORD PTR ds:0x101b2700
1009241d:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
10092423:	8b f8                	mov    edi,eax
10092425:	6a 00                	push   0x0
10092427:	57                   	push   edi
10092428:	89 7d f4             	mov    DWORD PTR [ebp-0xc],edi
1009242b:	8b 49 2c             	mov    ecx,DWORD PTR [ecx+0x2c]
1009242e:	ff d1                	call   ecx
10092430:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
10092436:	6a 05                	push   0x5
10092438:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1009243b:	ff d1                	call   ecx
1009243d:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092442:	6a 01                	push   0x1
10092444:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
10092447:	ff d0                	call   eax
10092449:	68 a4 1b 15 10       	push   0x10151ba4
1009244e:	e8 2d 21 00 00       	call   0x10094580
10092453:	50                   	push   eax
10092454:	ff 15 00 27 1b 10    	call   DWORD PTR ds:0x101b2700
1009245a:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
10092460:	6a 00                	push   0x0
10092462:	50                   	push   eax
10092463:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
10092466:	8b 49 2c             	mov    ecx,DWORD PTR [ecx+0x2c]
10092469:	ff d1                	call   ecx
1009246b:	8b 0d 50 27 1b 10    	mov    ecx,DWORD PTR ds:0x101b2750
10092471:	83 c4 40             	add    esp,0x40
10092474:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10092477:	6a 05                	push   0x5
10092479:	ff d1                	call   ecx
1009247b:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092480:	6a 01                	push   0x1
10092482:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
10092485:	ff d0                	call   eax
10092487:	83 c4 08             	add    esp,0x8
1009248a:	85 f6                	test   esi,esi
1009248c:	0f 84 b7 03 00 00    	je     0x10092849
10092492:	f3 0f 10 5d f0       	movss  xmm3,DWORD PTR [ebp-0x10]
10092497:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
1009249e:	00 00 
100924a0:	f3 0f 10 05 30 f5 13 	movss  xmm0,DWORD PTR ds:0x1013f530
100924a7:	10 
100924a8:	8b 46 18             	mov    eax,DWORD PTR [esi+0x18]
100924ab:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100924b0:	83 f8 01             	cmp    eax,0x1
100924b3:	75 23                	jne    0x100924d8
100924b5:	8b 47 48             	mov    eax,DWORD PTR [edi+0x48]
100924b8:	8b 4e 1c             	mov    ecx,DWORD PTR [esi+0x1c]
100924bb:	48                   	dec    eax
100924bc:	3b c8                	cmp    ecx,eax
100924be:	7d 06                	jge    0x100924c6
100924c0:	8d 41 01             	lea    eax,[ecx+0x1]
100924c3:	89 46 1c             	mov    DWORD PTR [esi+0x1c],eax
100924c6:	f3 0f 10 0d b4 b1 14 	movss  xmm1,DWORD PTR ds:0x1014b1b4
100924cd:	10 
100924ce:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100924d3:	e9 44 01 00 00       	jmp    0x1009261c
100924d8:	83 f8 02             	cmp    eax,0x2
100924db:	75 51                	jne    0x1009252e
100924dd:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100924e3:	d8 26                	fsub   DWORD PTR [esi]
100924e5:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
100924ec:	10 
100924ed:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
100924f0:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100924f5:	f3 0f 5e 46 04       	divss  xmm0,DWORD PTR [esi+0x4]
100924fa:	f3 0f 10 56 14       	movss  xmm2,DWORD PTR [esi+0x14]
100924ff:	f3 0f 5d c8          	minss  xmm1,xmm0
10092503:	0f 28 c2             	movaps xmm0,xmm2
10092506:	f3 0f 59 c1          	mulss  xmm0,xmm1
1009250a:	0f 5a c9             	cvtps2pd xmm1,xmm1
1009250d:	f3 0f 5c d0          	subss  xmm2,xmm0
10092511:	0f 57 c0             	xorps  xmm0,xmm0
10092514:	f2 0f 2a 46 20       	cvtsi2sd xmm0,DWORD PTR [esi+0x20]
10092519:	f2 0f 59 0d 58 3a 14 	mulsd  xmm1,QWORD PTR ds:0x10143a58
10092520:	10 
10092521:	f2 0f 59 c8          	mulsd  xmm1,xmm0
10092525:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10092529:	e9 e9 00 00 00       	jmp    0x10092617
1009252e:	83 f8 03             	cmp    eax,0x3
10092531:	0f 85 ba 00 00 00    	jne    0x100925f1
10092537:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009253d:	d8 26                	fsub   DWORD PTR [esi]
1009253f:	8d 7e 08             	lea    edi,[esi+0x8]
10092542:	6a 00                	push   0x0
10092544:	57                   	push   edi
10092545:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
1009254c:	10 
1009254d:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10092550:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10092555:	f3 0f 5e 46 04       	divss  xmm0,DWORD PTR [esi+0x4]
1009255a:	f3 0f 5d c8          	minss  xmm1,xmm0
1009255e:	0f 28 c1             	movaps xmm0,xmm1
10092561:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10092566:	f3 0f 59 05 3c 1c 15 	mulss  xmm0,DWORD PTR ds:0x10151c3c
1009256d:	10 
1009256e:	f3 0f 10 4e 2c       	movss  xmm1,DWORD PTR [esi+0x2c]
10092573:	f3 0f 2c c0          	cvttss2si eax,xmm0
10092577:	66 0f 6e c0          	movd   xmm0,eax
1009257b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009257e:	f3 0f 5c c8          	subss  xmm1,xmm0
10092582:	f3 0f 11 4e 2c       	movss  DWORD PTR [esi+0x2c],xmm1
10092587:	f3 0f 11 4e 10       	movss  DWORD PTR [esi+0x10],xmm1
1009258c:	ff 15 ec 26 1b 10    	call   DWORD PTR ds:0x101b26ec
10092592:	f3 0f 10 46 2c       	movss  xmm0,DWORD PTR [esi+0x2c]
10092597:	83 c4 08             	add    esp,0x8
1009259a:	f3 0f 5c 05 3c 1c 15 	subss  xmm0,DWORD PTR ds:0x10151c3c
100925a1:	10 
100925a2:	0f 2f 46 10          	comiss xmm0,DWORD PTR [esi+0x10]
100925a6:	73 25                	jae    0x100925cd
100925a8:	83 f8 fe             	cmp    eax,0xfffffffe
100925ab:	74 20                	je     0x100925cd
100925ad:	83 f8 fd             	cmp    eax,0xfffffffd
100925b0:	74 1b                	je     0x100925cd
100925b2:	f3 0f 10 4e 14       	movss  xmm1,DWORD PTR [esi+0x14]
100925b7:	8b 7d f4             	mov    edi,DWORD PTR [ebp-0xc]
100925ba:	0f 28 c1             	movaps xmm0,xmm1
100925bd:	f3 0f 59 45 f8       	mulss  xmm0,DWORD PTR [ebp-0x8]
100925c2:	f3 0f 5c c8          	subss  xmm1,xmm0
100925c6:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100925cb:	eb 54                	jmp    0x10092621
100925cd:	57                   	push   edi
100925ce:	51                   	push   ecx
100925cf:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100925d6:	68 24 1c 15 10       	push   0x10151c24
100925db:	ff 15 04 27 1b 10    	call   DWORD PTR ds:0x101b2704
100925e1:	8b 7d f4             	mov    edi,DWORD PTR [ebp-0xc]
100925e4:	0f 57 c0             	xorps  xmm0,xmm0
100925e7:	83 c4 0c             	add    esp,0xc
100925ea:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100925ef:	eb 30                	jmp    0x10092621
100925f1:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100925f6:	0f 28 c3             	movaps xmm0,xmm3
100925f9:	f3 0f 58 16          	addss  xmm2,DWORD PTR [esi]
100925fd:	f3 0f 5c 06          	subss  xmm0,DWORD PTR [esi]
10092601:	f3 0f 5c d3          	subss  xmm2,xmm3
10092605:	f3 0f 59 05 24 28 14 	mulss  xmm0,DWORD PTR ds:0x10142824
1009260c:	10 
1009260d:	f3 0f 5e 56 04       	divss  xmm2,DWORD PTR [esi+0x4]
10092612:	f3 0f 59 56 14       	mulss  xmm2,DWORD PTR [esi+0x14]
10092617:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
1009261c:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10092621:	8b 46 18             	mov    eax,DWORD PTR [esi+0x18]
10092624:	83 f8 01             	cmp    eax,0x1
10092627:	75 06                	jne    0x1009262f
10092629:	ff 76 1c             	push   DWORD PTR [esi+0x1c]
1009262c:	57                   	push   edi
1009262d:	eb 14                	jmp    0x10092643
1009262f:	83 f8 02             	cmp    eax,0x2
10092632:	74 0c                	je     0x10092640
10092634:	83 f8 03             	cmp    eax,0x3
10092637:	75 07                	jne    0x10092640
10092639:	6a 00                	push   0x0
1009263b:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
1009263e:	eb 03                	jmp    0x10092643
10092640:	6a 00                	push   0x0
10092642:	53                   	push   ebx
10092643:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092648:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
1009264b:	ff d0                	call   eax
1009264d:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092652:	83 c4 08             	add    esp,0x8
10092655:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1009265a:	83 ec 10             	sub    esp,0x10
1009265d:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10092660:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10092666:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
1009266d:	3f 
1009266e:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10092675:	3f 
10092676:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1009267d:	ff d0                	call   eax
1009267f:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092684:	6a 02                	push   0x2
10092686:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10092689:	ff d0                	call   eax
1009268b:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092690:	83 c4 0c             	add    esp,0xc
10092693:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
10092696:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1009269d:	00 
1009269e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100926a5:	ff d0                	call   eax
100926a7:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
100926ac:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100926b1:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100926b7:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
100926bc:	f3 0f 5c 45 fc       	subss  xmm0,DWORD PTR [ebp-0x4]
100926c1:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100926c4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100926c9:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100926ce:	f3 0f 5c 45 fc       	subss  xmm0,DWORD PTR [ebp-0x4]
100926d3:	51                   	push   ecx
100926d4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100926d9:	ff d0                	call   eax
100926db:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100926e0:	83 c4 04             	add    esp,0x4
100926e3:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
100926e6:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100926ed:	3f 
100926ee:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100926f5:	ff d0                	call   eax
100926f7:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
100926fc:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092701:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10092707:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
1009270c:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
10092711:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
10092714:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092719:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1009271e:	f3 0f 5c 45 fc       	subss  xmm0,DWORD PTR [ebp-0x4]
10092723:	51                   	push   ecx
10092724:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092729:	ff d0                	call   eax
1009272b:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092730:	83 c4 04             	add    esp,0x4
10092733:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
10092736:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1009273d:	3f 
1009273e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10092745:	ff d0                	call   eax
10092747:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
1009274c:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092751:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10092757:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
1009275c:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
10092761:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
10092764:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092769:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1009276e:	f3 0f 58 46 08       	addss  xmm0,DWORD PTR [esi+0x8]
10092773:	51                   	push   ecx
10092774:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092779:	ff d0                	call   eax
1009277b:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
10092780:	83 c4 04             	add    esp,0x4
10092783:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
10092786:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1009278d:	00 
1009278e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10092795:	ff d0                	call   eax
10092797:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
1009279c:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
100927a1:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100927a7:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
100927ac:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100927b1:	f3 0f 5c c1          	subss  xmm0,xmm1
100927b5:	f3 0f 58 4e 08       	addss  xmm1,DWORD PTR [esi+0x8]
100927ba:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100927bd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100927c2:	51                   	push   ecx
100927c3:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100927c8:	ff d0                	call   eax
100927ca:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100927cf:	83 c4 0c             	add    esp,0xc
100927d2:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
100927d5:	ff d0                	call   eax
100927d7:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100927dd:	0f 57 c0             	xorps  xmm0,xmm0
100927e0:	0f 2f 45 f8          	comiss xmm0,DWORD PTR [ebp-0x8]
100927e4:	72 34                	jb     0x1009281a
100927e6:	6b 35 44 02 19 10 34 	imul   esi,DWORD PTR ds:0x10190244,0x34
100927ed:	8b 3c 0e             	mov    edi,DWORD PTR [esi+ecx*1]
100927f0:	6b d7 34             	imul   edx,edi,0x34
100927f3:	8b 04 0a             	mov    eax,DWORD PTR [edx+ecx*1]
100927f6:	89 04 0e             	mov    DWORD PTR [esi+ecx*1],eax
100927f9:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
100927fe:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
10092804:	89 0c 02             	mov    DWORD PTR [edx+eax*1],ecx
10092807:	a1 44 02 19 10       	mov    eax,ds:0x10190244
1009280c:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
10092812:	89 3d 48 02 19 10    	mov    DWORD PTR ds:0x10190248,edi
10092818:	eb 0f                	jmp    0x10092829
1009281a:	6b 05 44 02 19 10 34 	imul   eax,DWORD PTR ds:0x10190244,0x34
10092821:	8b 04 08             	mov    eax,DWORD PTR [eax+ecx*1]
10092824:	a3 44 02 19 10       	mov    ds:0x10190244,eax
10092829:	6b c0 34             	imul   eax,eax,0x34
1009282c:	8b 04 08             	mov    eax,DWORD PTR [eax+ecx*1]
1009282f:	85 c0                	test   eax,eax
10092831:	74 16                	je     0x10092849
10092833:	f3 0f 10 5d f0       	movss  xmm3,DWORD PTR [ebp-0x10]
10092838:	8d 71 04             	lea    esi,[ecx+0x4]
1009283b:	8b 7d f4             	mov    edi,DWORD PTR [ebp-0xc]
1009283e:	6b c0 34             	imul   eax,eax,0x34
10092841:	03 f0                	add    esi,eax
10092843:	0f 85 57 fc ff ff    	jne    0x100924a0
10092849:	5f                   	pop    edi
1009284a:	5b                   	pop    ebx
1009284b:	5e                   	pop    esi
1009284c:	8b e5                	mov    esp,ebp
1009284e:	5d                   	pop    ebp
1009284f:	c3                   	ret
