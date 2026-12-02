
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003b420 <.text+0x3a420>:
1003b420:	55                   	push   ebp
1003b421:	8b ec                	mov    ebp,esp
1003b423:	83 e4 f8             	and    esp,0xfffffff8
1003b426:	83 ec 18             	sub    esp,0x18
1003b429:	56                   	push   esi
1003b42a:	8b f1                	mov    esi,ecx
1003b42c:	57                   	push   edi
1003b42d:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1003b434:	75 13                	jne    0x1003b449
1003b436:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1003b43d:	75 0a                	jne    0x1003b449
1003b43f:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003b446:	00 00 00 
1003b449:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
1003b450:	0f 85 23 01 00 00    	jne    0x1003b579
1003b456:	6a 00                	push   0x0
1003b458:	68 80 00 00 00       	push   0x80
1003b45d:	83 ec 08             	sub    esp,0x8
1003b460:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
1003b467:	00 
1003b468:	8d 44 24 24          	lea    eax,[esp+0x24]
1003b46c:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
1003b473:	00 
1003b474:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
1003b47b:	00 
1003b47c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1003b483:	3f 
1003b484:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1003b48b:	50                   	push   eax
1003b48c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1003b492:	e8 69 e7 0d 00       	call   0x10119c00
1003b497:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b49d:	83 c4 18             	add    esp,0x18
1003b4a0:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
1003b4a7:	08 00 00 
1003b4aa:	0f 84 b1 00 00 00    	je     0x1003b561
1003b4b0:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
1003b4b6:	83 ec 08             	sub    esp,0x8
1003b4b9:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
1003b4c0:	40 
1003b4c1:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1003b4c8:	6a 09                	push   0x9
1003b4ca:	6a 05                	push   0x5
1003b4cc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003b4d2:	83 c4 04             	add    esp,0x4
1003b4d5:	66 0f 6e c0          	movd   xmm0,eax
1003b4d9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003b4dc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003b4e1:	6a 09                	push   0x9
1003b4e3:	6a 05                	push   0x5
1003b4e5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003b4eb:	83 c4 04             	add    esp,0x4
1003b4ee:	66 0f 6e c0          	movd   xmm0,eax
1003b4f2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b4f8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003b4fb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b4fe:	83 c0 08             	add    eax,0x8
1003b501:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003b506:	50                   	push   eax
1003b507:	e8 d4 e8 0d 00       	call   0x10119de0
1003b50c:	6a 02                	push   0x2
1003b50e:	6a 00                	push   0x0
1003b510:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003b516:	83 c4 1c             	add    esp,0x1c
1003b519:	83 f8 02             	cmp    eax,0x2
1003b51c:	75 43                	jne    0x1003b561
1003b51e:	6a 0f                	push   0xf
1003b520:	6a 00                	push   0x0
1003b522:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003b528:	83 c4 08             	add    esp,0x8
1003b52b:	83 c0 5a             	add    eax,0x5a
1003b52e:	50                   	push   eax
1003b52f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b535:	6a 00                	push   0x0
1003b537:	83 ec 08             	sub    esp,0x8
1003b53a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b53d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003b544:	3f 
1003b545:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003b54c:	68 30 8b 1a 10       	push   0x101a8b30
1003b551:	6a 00                	push   0x0
1003b553:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b559:	e8 92 14 0c 00       	call   0x100fc9f0
1003b55e:	83 c4 1c             	add    esp,0x1c
1003b561:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
1003b567:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
1003b56d:	7c 0a                	jl     0x1003b579
1003b56f:	8b 06                	mov    eax,DWORD PTR [esi]
1003b571:	8b ce                	mov    ecx,esi
1003b573:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
1003b579:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
1003b580:	f2 0f 10 0d 00 99 1a 	movsd  xmm1,QWORD PTR ds:0x101a9900
1003b587:	10 
1003b588:	0f 85 b1 00 00 00    	jne    0x1003b63f
1003b58e:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1003b594:	85 c9                	test   ecx,ecx
1003b596:	74 7d                	je     0x1003b615
1003b598:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b59d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b5a1:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003b5a8:	76 6b                	jbe    0x1003b615
1003b5aa:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b5ad:	6a 00                	push   0x0
1003b5af:	6a 01                	push   0x1
1003b5b1:	6a 0a                	push   0xa
1003b5b3:	8b ce                	mov    ecx,esi
1003b5b5:	f2 0f 58 c1          	addsd  xmm0,xmm1
1003b5b9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003b5bd:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003b5c4:	00 
1003b5c5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b5ca:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b5ce:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b5d1:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1003b5d8:	10 
1003b5d9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003b5dd:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003b5e4:	00 
1003b5e5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b5ea:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b5ee:	8b 06                	mov    eax,DWORD PTR [esi]
1003b5f0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b5f3:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003b5fa:	00 00 00 
1003b5fd:	f2 0f 58 c1          	addsd  xmm0,xmm1
1003b601:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003b605:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003b60c:	00 
1003b60d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003b613:	eb 2a                	jmp    0x1003b63f
1003b615:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b61a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b61e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003b625:	76 18                	jbe    0x1003b63f
1003b627:	85 c9                	test   ecx,ecx
1003b629:	75 14                	jne    0x1003b63f
1003b62b:	8b 06                	mov    eax,DWORD PTR [esi]
1003b62d:	8b ce                	mov    ecx,esi
1003b62f:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
1003b636:	00 00 00 
1003b639:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
1003b63f:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
1003b646:	0f 84 87 00 00 00    	je     0x1003b6d3
1003b64c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003b652:	80 b9 e8 1e 00 00 00 	cmp    BYTE PTR [ecx+0x1ee8],0x0
1003b659:	75 78                	jne    0x1003b6d3
1003b65b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b660:	f3 0f 10 81 e4 1e 00 	movss  xmm0,DWORD PTR [ecx+0x1ee4]
1003b667:	00 
1003b668:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003b66c:	0f 2f c1             	comiss xmm0,xmm1
1003b66f:	77 62                	ja     0x1003b6d3
1003b671:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003b678:	00 
1003b679:	0f 2f c1             	comiss xmm0,xmm1
1003b67c:	77 55                	ja     0x1003b6d3
1003b67e:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003b685:	00 
1003b686:	0f 2f c1             	comiss xmm0,xmm1
1003b689:	77 48                	ja     0x1003b6d3
1003b68b:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1003b692:	00 
1003b693:	0f 2f c1             	comiss xmm0,xmm1
1003b696:	77 3b                	ja     0x1003b6d3
1003b698:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003b69f:	75 32                	jne    0x1003b6d3
1003b6a1:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003b6a8:	75 29                	jne    0x1003b6d3
1003b6aa:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003b6b1:	8b ce                	mov    ecx,esi
1003b6b3:	8b 06                	mov    eax,DWORD PTR [esi]
1003b6b5:	74 0f                	je     0x1003b6c6
1003b6b7:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1003b6be:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1003b6c4:	eb 0d                	jmp    0x1003b6d3
1003b6c6:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
1003b6cd:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1003b6d3:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003b6d9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003b6dc:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1003b6e1:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1003b6e6:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003b6ea:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003b6ee:	f3 0f 58 c1          	addss  xmm0,xmm1
1003b6f2:	0f 57 c9             	xorps  xmm1,xmm1
1003b6f5:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b6f8:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003b6fc:	77 06                	ja     0x1003b704
1003b6fe:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003b702:	eb 05                	jmp    0x1003b709
1003b704:	e8 87 07 13 00       	call   0x1016be90
1003b709:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1003b710:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003b714:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1003b71a:	0f 85 08 04 00 00    	jne    0x1003bb28
1003b720:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003b727:	0f 85 fb 03 00 00    	jne    0x1003bb28
1003b72d:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1003b734:	0f 84 ee 03 00 00    	je     0x1003bb28
1003b73a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b73f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b743:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1003b74a:	0f 86 d8 03 00 00    	jbe    0x1003bb28
1003b750:	8b cf                	mov    ecx,edi
1003b752:	e8 49 a6 0b 00       	call   0x100f5da0
1003b757:	85 c0                	test   eax,eax
1003b759:	0f 84 b9 00 00 00    	je     0x1003b818
1003b75f:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003b766:	0f 85 ac 00 00 00    	jne    0x1003b818
1003b76c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b771:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b775:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1003b77c:	0f 86 96 00 00 00    	jbe    0x1003b818
1003b782:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003b789:	0f 85 08 01 00 00    	jne    0x1003b897
1003b78f:	8b 06                	mov    eax,DWORD PTR [esi]
1003b791:	8b ce                	mov    ecx,esi
1003b793:	6a 00                	push   0x0
1003b795:	6a 01                	push   0x1
1003b797:	6a 16                	push   0x16
1003b799:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1003b7a0:	00 00 00 
1003b7a3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003b7a9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b7af:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b7b2:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003b7b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003b7bb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b7c1:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003b7c7:	83 c4 04             	add    esp,0x4
1003b7ca:	50                   	push   eax
1003b7cb:	e8 c0 3b fd ff       	call   0x1000f390
1003b7d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b7d5:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1003b7d9:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
1003b7df:	0f 5a ca             	cvtps2pd xmm1,xmm2
1003b7e2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b7e6:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1003b7ed:	10 
1003b7ee:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b7f1:	f2 0f 58 c8          	addsd  xmm1,xmm0
1003b7f5:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1003b7f9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003b800:	00 
1003b801:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b806:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b80a:	f3 0f 58 c2          	addss  xmm0,xmm2
1003b80e:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003b815:	00 
1003b816:	eb 7c                	jmp    0x1003b894
1003b818:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
1003b81f:	75 76                	jne    0x1003b897
1003b821:	8b 06                	mov    eax,DWORD PTR [esi]
1003b823:	8b ce                	mov    ecx,esi
1003b825:	6a 00                	push   0x0
1003b827:	6a 01                	push   0x1
1003b829:	6a 17                	push   0x17
1003b82b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003b831:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b837:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b83a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003b840:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003b843:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b849:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003b84f:	83 c4 04             	add    esp,0x4
1003b852:	50                   	push   eax
1003b853:	e8 38 3b fd ff       	call   0x1000f390
1003b858:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b85d:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1003b861:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b865:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
1003b86b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003b872:	00 
1003b873:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b878:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b87c:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
1003b882:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003b889:	00 00 00 
1003b88c:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003b893:	00 
1003b894:	83 c4 08             	add    esp,0x8
1003b897:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1003b89d:	0f 57 c0             	xorps  xmm0,xmm0
1003b8a0:	0f 2f c8             	comiss xmm1,xmm0
1003b8a3:	0f 86 c4 00 00 00    	jbe    0x1003b96d
1003b8a9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b8af:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b8b2:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003b8b9:	00 04 00 
1003b8bc:	0f 84 ab 00 00 00    	je     0x1003b96d
1003b8c2:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003b8c8:	83 f8 05             	cmp    eax,0x5
1003b8cb:	0f 84 9c 00 00 00    	je     0x1003b96d
1003b8d1:	83 f8 01             	cmp    eax,0x1
1003b8d4:	0f 84 93 00 00 00    	je     0x1003b96d
1003b8da:	8b 06                	mov    eax,DWORD PTR [esi]
1003b8dc:	8b ce                	mov    ecx,esi
1003b8de:	6a 00                	push   0x0
1003b8e0:	6a 01                	push   0x1
1003b8e2:	6a 08                	push   0x8
1003b8e4:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1003b8eb:	00 00 00 
1003b8ee:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003b8f4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b8fa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b8fd:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003b903:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003b906:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b90c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003b912:	83 c4 04             	add    esp,0x4
1003b915:	50                   	push   eax
1003b916:	e8 75 3a fd ff       	call   0x1000f390
1003b91b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b920:	83 c4 08             	add    esp,0x8
1003b923:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1003b927:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
1003b92d:	0f 5a ca             	cvtps2pd xmm1,xmm2
1003b930:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b934:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1003b93b:	10 
1003b93c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b93f:	f2 0f 58 c8          	addsd  xmm1,xmm0
1003b943:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1003b947:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1003b94d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003b954:	00 
1003b955:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b95a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b95e:	f3 0f 58 c2          	addss  xmm0,xmm2
1003b962:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003b969:	00 
1003b96a:	0f 57 c0             	xorps  xmm0,xmm0
1003b96d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003b973:	8b f9                	mov    edi,ecx
1003b975:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1003b978:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1003b97f:	00 04 00 
1003b982:	0f 84 cf 00 00 00    	je     0x1003ba57
1003b988:	0f 2f c8             	comiss xmm1,xmm0
1003b98b:	0f 86 c6 00 00 00    	jbe    0x1003ba57
1003b991:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003b997:	83 f8 05             	cmp    eax,0x5
1003b99a:	0f 84 b7 00 00 00    	je     0x1003ba57
1003b9a0:	83 f8 01             	cmp    eax,0x1
1003b9a3:	0f 85 ae 00 00 00    	jne    0x1003ba57
1003b9a9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b9ae:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b9b2:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003b9b9:	0f 86 98 00 00 00    	jbe    0x1003ba57
1003b9bf:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1003b9c4:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1003b9c9:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003b9cd:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003b9d1:	f3 0f 58 c1          	addss  xmm0,xmm1
1003b9d5:	0f 57 c9             	xorps  xmm1,xmm1
1003b9d8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b9db:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003b9df:	77 06                	ja     0x1003b9e7
1003b9e1:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003b9e5:	eb 05                	jmp    0x1003b9ec
1003b9e7:	e8 a4 04 13 00       	call   0x1016be90
1003b9ec:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003b9f0:	0f 57 c9             	xorps  xmm1,xmm1
1003b9f3:	0f 2e c1             	ucomiss xmm0,xmm1
1003b9f6:	9f                   	lahf
1003b9f7:	f6 c4 44             	test   ah,0x44
1003b9fa:	7b 5e                	jnp    0x1003ba5a
1003b9fc:	8b 06                	mov    eax,DWORD PTR [esi]
1003b9fe:	8b ce                	mov    ecx,esi
1003ba00:	6a 00                	push   0x0
1003ba02:	6a 01                	push   0x1
1003ba04:	6a 09                	push   0x9
1003ba06:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ba0c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ba12:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003ba15:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003ba1b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ba1e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ba24:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003ba2a:	83 c4 04             	add    esp,0x4
1003ba2d:	50                   	push   eax
1003ba2e:	e8 5d 39 fd ff       	call   0x1000f390
1003ba33:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ba38:	83 c4 08             	add    esp,0x8
1003ba3b:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003ba41:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1003ba45:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ba49:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
1003ba4f:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003ba56:	00 
1003ba57:	0f 57 c9             	xorps  xmm1,xmm1
1003ba5a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003ba5d:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003ba64:	00 04 00 
1003ba67:	74 0b                	je     0x1003ba74
1003ba69:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
1003ba6e:	0f 82 b4 00 00 00    	jb     0x1003bb28
1003ba74:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ba79:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ba7d:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003ba84:	0f 86 9e 00 00 00    	jbe    0x1003bb28
1003ba8a:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003ba90:	83 f8 05             	cmp    eax,0x5
1003ba93:	0f 84 8f 00 00 00    	je     0x1003bb28
1003ba99:	83 f8 01             	cmp    eax,0x1
1003ba9c:	0f 85 86 00 00 00    	jne    0x1003bb28
1003baa2:	8b 06                	mov    eax,DWORD PTR [esi]
1003baa4:	8b ce                	mov    ecx,esi
1003baa6:	6a 00                	push   0x0
1003baa8:	6a 01                	push   0x1
1003baaa:	6a 0a                	push   0xa
1003baac:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003bab2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003bab8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003babb:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003bac1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003bac4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003baca:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003bad0:	83 c4 04             	add    esp,0x4
1003bad3:	50                   	push   eax
1003bad4:	e8 b7 38 fd ff       	call   0x1000f390
1003bad9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bade:	dd d8                	fstp   st(0)
1003bae0:	83 c4 08             	add    esp,0x8
1003bae3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bae7:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003baea:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1003baf1:	10 
1003baf2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003baf6:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003bafd:	00 
1003bafe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bb03:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bb07:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003bb0a:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003bb11:	00 00 00 
1003bb14:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1003bb1b:	10 
1003bb1c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003bb20:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003bb27:	00 
1003bb28:	8b ce                	mov    ecx,esi
1003bb2a:	e8 31 1a 0e 00       	call   0x1011d560
1003bb2f:	5f                   	pop    edi
1003bb30:	5e                   	pop    esi
1003bb31:	8b e5                	mov    esp,ebp
1003bb33:	5d                   	pop    ebp
1003bb34:	c3                   	ret
