
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac440 <.text+0xab440>:
100ac440:	55                   	push   ebp
100ac441:	8b ec                	mov    ebp,esp
100ac443:	81 ec 3c 04 00 00    	sub    esp,0x43c
100ac449:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100ac44e:	33 c5                	xor    eax,ebp
100ac450:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100ac453:	56                   	push   esi
100ac454:	57                   	push   edi
100ac455:	6a 1d                	push   0x1d
100ac457:	6a 00                	push   0x0
100ac459:	8b f1                	mov    esi,ecx
100ac45b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac461:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100ac468:	3f 
100ac469:	c7 04 24 9a 99 59 3f 	mov    DWORD PTR [esp],0x3f59999a
100ac470:	8d 78 5f             	lea    edi,[eax+0x5f]
100ac473:	b8 64 00 00 00       	mov    eax,0x64
100ac478:	8d 4f 9e             	lea    ecx,[edi-0x62]
100ac47b:	83 f9 04             	cmp    ecx,0x4
100ac47e:	0f 46 f8             	cmovbe edi,eax
100ac481:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac484:	89 85 f4 fb ff ff    	mov    DWORD PTR [ebp-0x40c],eax
100ac48a:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100ac490:	8b 8d f4 fb ff ff    	mov    ecx,DWORD PTR [ebp-0x40c]
100ac496:	83 c4 08             	add    esp,0x8
100ac499:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100ac4a0:	10 
100ac4a1:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
100ac4a7:	dd 9d ec fb ff ff    	fstp   QWORD PTR [ebp-0x414]
100ac4ad:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
100ac4b4:	00 
100ac4b5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100ac4b8:	0f 54 05 90 1f 1a 10 	andps  xmm0,XMMWORD PTR ds:0x101a1f90
100ac4bf:	f2 0f 5e 05 10 47 1a 	divsd  xmm0,QWORD PTR ds:0x101a4710
100ac4c6:	10 
100ac4c7:	f2 0f 58 85 ec fb ff 	addsd  xmm0,QWORD PTR [ebp-0x414]
100ac4ce:	ff 
100ac4cf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100ac4d3:	f3 0f 5d c8          	minss  xmm1,xmm0
100ac4d7:	f3 0f 11 8d f8 fb ff 	movss  DWORD PTR [ebp-0x408],xmm1
100ac4de:	ff 
100ac4df:	83 f8 08             	cmp    eax,0x8
100ac4e2:	0f 87 75 02 00 00    	ja     0x100ac75d
100ac4e8:	ff 24 85 30 cb 0a 10 	jmp    DWORD PTR [eax*4+0x100acb30]
100ac4ef:	6a 01                	push   0x1
100ac4f1:	6a 00                	push   0x0
100ac4f3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac4f9:	83 c4 08             	add    esp,0x8
100ac4fc:	83 e8 00             	sub    eax,0x0
100ac4ff:	74 26                	je     0x100ac527
100ac501:	83 e8 01             	sub    eax,0x1
100ac504:	75 54                	jne    0x100ac55a
100ac506:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac50d:	ff 
100ac50e:	57                   	push   edi
100ac50f:	50                   	push   eax
100ac510:	83 ec 08             	sub    esp,0x8
100ac513:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac51a:	3f 
100ac51b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac520:	68 20 b3 1c 10       	push   0x101cb320
100ac525:	eb 20                	jmp    0x100ac547
100ac527:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac52e:	ff 
100ac52f:	57                   	push   edi
100ac530:	6a 00                	push   0x0
100ac532:	83 ec 08             	sub    esp,0x8
100ac535:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac53c:	3f 
100ac53d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac542:	68 08 b3 1c 10       	push   0x101cb308
100ac547:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac54a:	6a 02                	push   0x2
100ac54c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac552:	e8 99 04 05 00       	call   0x100fc9f0
100ac557:	83 c4 1c             	add    esp,0x1c
100ac55a:	bf 01 00 00 00       	mov    edi,0x1
100ac55f:	e9 fb 01 00 00       	jmp    0x100ac75f
100ac564:	6a 01                	push   0x1
100ac566:	6a 00                	push   0x0
100ac568:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac56e:	83 c4 08             	add    esp,0x8
100ac571:	83 e8 00             	sub    eax,0x0
100ac574:	74 26                	je     0x100ac59c
100ac576:	83 e8 01             	sub    eax,0x1
100ac579:	75 54                	jne    0x100ac5cf
100ac57b:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac582:	ff 
100ac583:	57                   	push   edi
100ac584:	50                   	push   eax
100ac585:	83 ec 08             	sub    esp,0x8
100ac588:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac58f:	3f 
100ac590:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac595:	68 48 b2 1c 10       	push   0x101cb248
100ac59a:	eb 20                	jmp    0x100ac5bc
100ac59c:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac5a3:	ff 
100ac5a4:	57                   	push   edi
100ac5a5:	6a 00                	push   0x0
100ac5a7:	83 ec 08             	sub    esp,0x8
100ac5aa:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac5b1:	3f 
100ac5b2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac5b7:	68 30 b2 1c 10       	push   0x101cb230
100ac5bc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac5bf:	6a 02                	push   0x2
100ac5c1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac5c7:	e8 24 04 05 00       	call   0x100fc9f0
100ac5cc:	83 c4 1c             	add    esp,0x1c
100ac5cf:	bf 08 00 00 00       	mov    edi,0x8
100ac5d4:	e9 86 01 00 00       	jmp    0x100ac75f
100ac5d9:	6a 01                	push   0x1
100ac5db:	6a 00                	push   0x0
100ac5dd:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac5e3:	83 c4 08             	add    esp,0x8
100ac5e6:	83 e8 00             	sub    eax,0x0
100ac5e9:	74 26                	je     0x100ac611
100ac5eb:	83 e8 01             	sub    eax,0x1
100ac5ee:	75 54                	jne    0x100ac644
100ac5f0:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac5f7:	ff 
100ac5f8:	57                   	push   edi
100ac5f9:	50                   	push   eax
100ac5fa:	83 ec 08             	sub    esp,0x8
100ac5fd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac604:	3f 
100ac605:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac60a:	68 d8 b2 1c 10       	push   0x101cb2d8
100ac60f:	eb 20                	jmp    0x100ac631
100ac611:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac618:	ff 
100ac619:	57                   	push   edi
100ac61a:	6a 00                	push   0x0
100ac61c:	83 ec 08             	sub    esp,0x8
100ac61f:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac626:	3f 
100ac627:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac62c:	68 c0 b2 1c 10       	push   0x101cb2c0
100ac631:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac634:	6a 02                	push   0x2
100ac636:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac63c:	e8 af 03 05 00       	call   0x100fc9f0
100ac641:	83 c4 1c             	add    esp,0x1c
100ac644:	bf 02 00 00 00       	mov    edi,0x2
100ac649:	e9 11 01 00 00       	jmp    0x100ac75f
100ac64e:	6a 01                	push   0x1
100ac650:	6a 00                	push   0x0
100ac652:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac658:	83 c4 08             	add    esp,0x8
100ac65b:	83 e8 00             	sub    eax,0x0
100ac65e:	74 26                	je     0x100ac686
100ac660:	83 e8 01             	sub    eax,0x1
100ac663:	75 54                	jne    0x100ac6b9
100ac665:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac66c:	ff 
100ac66d:	57                   	push   edi
100ac66e:	50                   	push   eax
100ac66f:	83 ec 08             	sub    esp,0x8
100ac672:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac679:	3f 
100ac67a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac67f:	68 90 b2 1c 10       	push   0x101cb290
100ac684:	eb 20                	jmp    0x100ac6a6
100ac686:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac68d:	ff 
100ac68e:	57                   	push   edi
100ac68f:	6a 00                	push   0x0
100ac691:	83 ec 08             	sub    esp,0x8
100ac694:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac69b:	3f 
100ac69c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac6a1:	68 78 b2 1c 10       	push   0x101cb278
100ac6a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac6a9:	6a 02                	push   0x2
100ac6ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac6b1:	e8 3a 03 05 00       	call   0x100fc9f0
100ac6b6:	83 c4 1c             	add    esp,0x1c
100ac6b9:	bf 04 00 00 00       	mov    edi,0x4
100ac6be:	e9 9c 00 00 00       	jmp    0x100ac75f
100ac6c3:	6a 01                	push   0x1
100ac6c5:	6a 00                	push   0x0
100ac6c7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac6cd:	83 c4 08             	add    esp,0x8
100ac6d0:	83 e8 00             	sub    eax,0x0
100ac6d3:	74 26                	je     0x100ac6fb
100ac6d5:	83 e8 01             	sub    eax,0x1
100ac6d8:	75 54                	jne    0x100ac72e
100ac6da:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac6e1:	ff 
100ac6e2:	57                   	push   edi
100ac6e3:	50                   	push   eax
100ac6e4:	83 ec 08             	sub    esp,0x8
100ac6e7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac6ee:	3f 
100ac6ef:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac6f4:	68 88 b3 1c 10       	push   0x101cb388
100ac6f9:	eb 20                	jmp    0x100ac71b
100ac6fb:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac702:	ff 
100ac703:	57                   	push   edi
100ac704:	6a 00                	push   0x0
100ac706:	83 ec 08             	sub    esp,0x8
100ac709:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac710:	3f 
100ac711:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac716:	68 6c b3 1c 10       	push   0x101cb36c
100ac71b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac71e:	6a 02                	push   0x2
100ac720:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac726:	e8 c5 02 05 00       	call   0x100fc9f0
100ac72b:	83 c4 1c             	add    esp,0x1c
100ac72e:	bf 40 00 00 00       	mov    edi,0x40
100ac733:	eb 2a                	jmp    0x100ac75f
100ac735:	57                   	push   edi
100ac736:	6a 00                	push   0x0
100ac738:	83 ec 08             	sub    esp,0x8
100ac73b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac742:	3f 
100ac743:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100ac748:	68 d0 b3 1c 10       	push   0x101cb3d0
100ac74d:	6a 02                	push   0x2
100ac74f:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ac755:	e8 96 02 05 00       	call   0x100fc9f0
100ac75a:	83 c4 1c             	add    esp,0x1c
100ac75d:	33 ff                	xor    edi,edi
100ac75f:	83 be f0 00 00 00 01 	cmp    DWORD PTR [esi+0xf0],0x1
100ac766:	0f 57 c0             	xorps  xmm0,xmm0
100ac769:	f3 0f 11 85 f8 fb ff 	movss  DWORD PTR [ebp-0x408],xmm0
100ac770:	ff 
100ac771:	75 46                	jne    0x100ac7b9
100ac773:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
100ac77a:	10 
100ac77b:	f3 0f 10 0d 28 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f28
100ac782:	10 
100ac783:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ac787:	f3 0f 11 8d f8 fb ff 	movss  DWORD PTR [ebp-0x408],xmm1
100ac78e:	ff 
100ac78f:	f3 0f 10 0d 2c 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f2c
100ac796:	10 
100ac797:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ac79b:	f3 0f 11 8d f0 fb ff 	movss  DWORD PTR [ebp-0x410],xmm1
100ac7a2:	ff 
100ac7a3:	f3 0f 10 0d 30 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f30
100ac7aa:	10 
100ac7ab:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ac7af:	f3 0f 11 8d f4 fb ff 	movss  DWORD PTR [ebp-0x40c],xmm1
100ac7b6:	ff 
100ac7b7:	eb 10                	jmp    0x100ac7c9
100ac7b9:	f3 0f 11 85 f0 fb ff 	movss  DWORD PTR [ebp-0x410],xmm0
100ac7c0:	ff 
100ac7c1:	f3 0f 11 85 f4 fb ff 	movss  DWORD PTR [ebp-0x40c],xmm0
100ac7c8:	ff 
100ac7c9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac7cc:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100ac7d3:	10 
100ac7d4:	6a 00                	push   0x0
100ac7d6:	f3 0f 10 80 e8 00 00 	movss  xmm0,DWORD PTR [eax+0xe8]
100ac7dd:	00 
100ac7de:	f3 0f 58 80 dc 00 00 	addss  xmm0,DWORD PTR [eax+0xdc]
100ac7e5:	00 
100ac7e6:	f3 0f 10 a0 ec 00 00 	movss  xmm4,DWORD PTR [eax+0xec]
100ac7ed:	00 
100ac7ee:	f3 0f 10 b0 e0 00 00 	movss  xmm6,DWORD PTR [eax+0xe0]
100ac7f5:	00 
100ac7f6:	f3 0f 10 a8 f0 00 00 	movss  xmm5,DWORD PTR [eax+0xf0]
100ac7fd:	00 
100ac7fe:	f3 0f 58 f4          	addss  xmm6,xmm4
100ac802:	f3 0f 10 b8 e4 00 00 	movss  xmm7,DWORD PTR [eax+0xe4]
100ac809:	00 
100ac80a:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100ac80f:	f3 0f 58 fd          	addss  xmm7,xmm5
100ac813:	f3 0f 10 58 10       	movss  xmm3,DWORD PTR [eax+0x10]
100ac818:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ac81c:	f3 0f 59 f1          	mulss  xmm6,xmm1
100ac820:	f3 0f 58 40 08       	addss  xmm0,DWORD PTR [eax+0x8]
100ac825:	f3 0f 59 f9          	mulss  xmm7,xmm1
100ac829:	8d 85 dc fb ff ff    	lea    eax,[ebp-0x424]
100ac82f:	50                   	push   eax
100ac830:	f3 0f 58 f2          	addss  xmm6,xmm2
100ac834:	6a 17                	push   0x17
100ac836:	f3 0f 58 fb          	addss  xmm7,xmm3
100ac83a:	f3 0f 11 85 dc fb ff 	movss  DWORD PTR [ebp-0x424],xmm0
100ac841:	ff 
100ac842:	6a 04                	push   0x4
100ac844:	f3 0f 11 b5 e0 fb ff 	movss  DWORD PTR [ebp-0x420],xmm6
100ac84b:	ff 
100ac84c:	f3 0f 11 bd e4 fb ff 	movss  DWORD PTR [ebp-0x41c],xmm7
100ac853:	ff 
100ac854:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ac85a:	6a 6c                	push   0x6c
100ac85c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ac862:	f3 0f 10 85 dc fb ff 	movss  xmm0,DWORD PTR [ebp-0x424]
100ac869:	ff 
100ac86a:	83 c4 10             	add    esp,0x10
100ac86d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac872:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac878:	f3 0f 10 85 e0 fb ff 	movss  xmm0,DWORD PTR [ebp-0x420]
100ac87f:	ff 
100ac880:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac885:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac88b:	f3 0f 10 85 e4 fb ff 	movss  xmm0,DWORD PTR [ebp-0x41c]
100ac892:	ff 
100ac893:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac898:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac89e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac8a1:	f3 0f 10 80 f4 00 00 	movss  xmm0,DWORD PTR [eax+0xf4]
100ac8a8:	00 
100ac8a9:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac8ae:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac8b4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac8b7:	f3 0f 10 80 f8 00 00 	movss  xmm0,DWORD PTR [eax+0xf8]
100ac8be:	00 
100ac8bf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac8c4:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac8ca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac8cd:	f3 0f 10 80 fc 00 00 	movss  xmm0,DWORD PTR [eax+0xfc]
100ac8d4:	00 
100ac8d5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac8da:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac8e0:	f3 0f 10 85 f8 fb ff 	movss  xmm0,DWORD PTR [ebp-0x408]
100ac8e7:	ff 
100ac8e8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac8ed:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac8f3:	f3 0f 10 85 f0 fb ff 	movss  xmm0,DWORD PTR [ebp-0x410]
100ac8fa:	ff 
100ac8fb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac900:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac906:	f3 0f 10 85 f4 fb ff 	movss  xmm0,DWORD PTR [ebp-0x40c]
100ac90d:	ff 
100ac90e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac913:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ac919:	6a 0a                	push   0xa
100ac91b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ac921:	ff b6 f4 00 00 00    	push   DWORD PTR [esi+0xf4]
100ac927:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100ac92d:	6a 00                	push   0x0
100ac92f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ac935:	6a 19                	push   0x19
100ac937:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ac93d:	57                   	push   edi
100ac93e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ac944:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ac94a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac94d:	f3 0f 10 80 c4 00 00 	movss  xmm0,DWORD PTR [eax+0xc4]
100ac954:	00 
100ac955:	f3 0f 11 85 c4 fb ff 	movss  DWORD PTR [ebp-0x43c],xmm0
100ac95c:	ff 
100ac95d:	f3 0f 10 80 c8 00 00 	movss  xmm0,DWORD PTR [eax+0xc8]
100ac964:	00 
100ac965:	f3 0f 11 85 c8 fb ff 	movss  DWORD PTR [ebp-0x438],xmm0
100ac96c:	ff 
100ac96d:	f3 0f 10 80 d0 00 00 	movss  xmm0,DWORD PTR [eax+0xd0]
100ac974:	00 
100ac975:	f3 0f 11 85 d0 fb ff 	movss  DWORD PTR [ebp-0x430],xmm0
100ac97c:	ff 
100ac97d:	f3 0f 10 80 d4 00 00 	movss  xmm0,DWORD PTR [eax+0xd4]
100ac984:	00 
100ac985:	f3 0f 11 85 d4 fb ff 	movss  DWORD PTR [ebp-0x42c],xmm0
100ac98c:	ff 
100ac98d:	f3 0f 10 88 d8 00 00 	movss  xmm1,DWORD PTR [eax+0xd8]
100ac994:	00 
100ac995:	68 00 02 00 00       	push   0x200
100ac99a:	8d 85 d0 fb ff ff    	lea    eax,[ebp-0x430]
100ac9a0:	0f 28 c1             	movaps xmm0,xmm1
100ac9a3:	f3 0f 58 0d d8 1e 1a 	addss  xmm1,DWORD PTR ds:0x101a1ed8
100ac9aa:	10 
100ac9ab:	50                   	push   eax
100ac9ac:	8d 85 c4 fb ff ff    	lea    eax,[ebp-0x43c]
100ac9b2:	f3 0f 11 85 cc fb ff 	movss  DWORD PTR [ebp-0x434],xmm0
100ac9b9:	ff 
100ac9ba:	50                   	push   eax
100ac9bb:	8d 85 fc fb ff ff    	lea    eax,[ebp-0x404]
100ac9c1:	68 00 01 00 00       	push   0x100
100ac9c6:	50                   	push   eax
100ac9c7:	f3 0f 11 8d d8 fb ff 	movss  DWORD PTR [ebp-0x428],xmm1
100ac9ce:	ff 
100ac9cf:	e8 bc b9 06 00       	call   0x10118390
100ac9d4:	8b d0                	mov    edx,eax
100ac9d6:	83 c4 2c             	add    esp,0x2c
100ac9d9:	85 d2                	test   edx,edx
100ac9db:	74 33                	je     0x100aca10
100ac9dd:	33 c9                	xor    ecx,ecx
100ac9df:	85 d2                	test   edx,edx
100ac9e1:	7e 2d                	jle    0x100aca10
100ac9e3:	8b 84 8d fc fb ff ff 	mov    eax,DWORD PTR [ebp+ecx*4-0x404]
100ac9ea:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ac9ed:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100ac9f4:	fd ff ff 
100ac9f7:	8b 84 8d fc fb ff ff 	mov    eax,DWORD PTR [ebp+ecx*4-0x404]
100ac9fe:	41                   	inc    ecx
100ac9ff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100aca02:	c7 80 a0 01 00 00 00 	mov    DWORD PTR [eax+0x1a0],0x0
100aca09:	00 00 00 
100aca0c:	3b ca                	cmp    ecx,edx
100aca0e:	7c d3                	jl     0x100ac9e3
100aca10:	83 be 04 01 00 00 00 	cmp    DWORD PTR [esi+0x104],0x0
100aca17:	75 0d                	jne    0x100aca26
100aca19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aca1c:	c7 80 d0 01 00 00 00 	mov    DWORD PTR [eax+0x1d0],0x0
100aca23:	00 00 00 
100aca26:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aca29:	51                   	push   ecx
100aca2a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100aca31:	8b ce                	mov    ecx,esi
100aca33:	6a 03                	push   0x3
100aca35:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100aca3c:	00 00 00 
100aca3f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aca42:	6a 00                	push   0x0
100aca44:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100aca4b:	00 00 00 
100aca4e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aca51:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x0
100aca58:	00 00 00 
100aca5b:	e8 d0 5e 05 00       	call   0x10102930
100aca60:	8b 8e 04 01 00 00    	mov    ecx,DWORD PTR [esi+0x104]
100aca66:	83 f9 ff             	cmp    ecx,0xffffffff
100aca69:	75 0c                	jne    0x100aca77
100aca6b:	c7 86 80 00 00 00 80 	mov    DWORD PTR [esi+0x80],0x100ad780
100aca72:	d7 0a 10 
100aca75:	eb 2f                	jmp    0x100acaa6
100aca77:	8b 06                	mov    eax,DWORD PTR [esi]
100aca79:	51                   	push   ecx
100aca7a:	85 c9                	test   ecx,ecx
100aca7c:	74 15                	je     0x100aca93
100aca7e:	66 0f 6e c1          	movd   xmm0,ecx
100aca82:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100aca85:	c7 46 78 60 d6 0a 10 	mov    DWORD PTR [esi+0x78],0x100ad660
100aca8c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100aca91:	eb 0e                	jmp    0x100acaa1
100aca93:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100aca9a:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100acaa1:	8b ce                	mov    ecx,esi
100acaa3:	ff 50 08             	call   DWORD PTR [eax+0x8]
100acaa6:	83 be 00 01 00 00 00 	cmp    DWORD PTR [esi+0x100],0x0
100acaad:	74 38                	je     0x100acae7
100acaaf:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100acab2:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100acab8:	8d 41 50             	lea    eax,[ecx+0x50]
100acabb:	50                   	push   eax
100acabc:	51                   	push   ecx
100acabd:	8d 85 e8 fb ff ff    	lea    eax,[ebp-0x418]
100acac3:	50                   	push   eax
100acac4:	e8 57 59 f6 ff       	call   0x10012420
100acac9:	83 c4 08             	add    esp,0x8
100acacc:	50                   	push   eax
100acacd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100acad2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100acad8:	03 86 00 01 00 00    	add    eax,DWORD PTR [esi+0x100]
100acade:	50                   	push   eax
100acadf:	e8 6c ae f6 ff       	call   0x10017950
100acae4:	83 c4 10             	add    esp,0x10
100acae7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100acaea:	8b 88 88 01 00 00    	mov    ecx,DWORD PTR [eax+0x188]
100acaf0:	85 c9                	test   ecx,ecx
100acaf2:	7e 29                	jle    0x100acb1d
100acaf4:	6a 01                	push   0x1
100acaf6:	51                   	push   ecx
100acaf7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100acafd:	83 c0 50             	add    eax,0x50
100acb00:	8d 8d e8 fb ff ff    	lea    ecx,[ebp-0x418]
100acb06:	50                   	push   eax
100acb07:	8b 06                	mov    eax,DWORD PTR [esi]
100acb09:	51                   	push   ecx
100acb0a:	8b ce                	mov    ecx,esi
100acb0c:	8b 80 fc 00 00 00    	mov    eax,DWORD PTR [eax+0xfc]
100acb12:	ff d0                	call   eax
100acb14:	50                   	push   eax
100acb15:	e8 86 de ff ff       	call   0x100aa9a0
100acb1a:	83 c4 14             	add    esp,0x14
100acb1d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100acb20:	5f                   	pop    edi
100acb21:	33 cd                	xor    ecx,ebp
100acb23:	5e                   	pop    esi
100acb24:	e8 8a 10 09 00       	call   0x1013dbb3
100acb29:	8b e5                	mov    esp,ebp
100acb2b:	5d                   	pop    ebp
100acb2c:	c3                   	ret
