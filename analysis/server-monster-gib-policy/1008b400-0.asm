
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008b400 <.text+0x8a400>:
1008b400:	55                   	push   ebp
1008b401:	8b ec                	mov    ebp,esp
1008b403:	83 ec 5c             	sub    esp,0x5c
1008b406:	53                   	push   ebx
1008b407:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1008b40a:	85 db                	test   ebx,ebx
1008b40c:	0f 84 7f 03 00 00    	je     0x1008b791
1008b412:	56                   	push   esi
1008b413:	57                   	push   edi
1008b414:	6a 00                	push   0x0
1008b416:	e8 c5 f4 f9 ff       	call   0x1002a8e0
1008b41b:	83 c4 04             	add    esp,0x4
1008b41e:	8b f8                	mov    edi,eax
1008b420:	8b cf                	mov    ecx,edi
1008b422:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1008b425:	e8 56 f8 ff ff       	call   0x1008ac80
1008b42a:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b42d:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1008b433:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1008b439:	8b f0                	mov    esi,eax
1008b43b:	83 c4 04             	add    esp,0x4
1008b43e:	89 75 f8             	mov    DWORD PTR [ebp-0x8],esi
1008b441:	85 f6                	test   esi,esi
1008b443:	0f 84 46 03 00 00    	je     0x1008b78f
1008b449:	8b 86 d0 00 00 00    	mov    eax,DWORD PTR [esi+0xd0]
1008b44f:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
1008b452:	85 db                	test   ebx,ebx
1008b454:	0f 8e 35 03 00 00    	jle    0x1008b78f
1008b45a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1008b460:	85 ff                	test   edi,edi
1008b462:	75 18                	jne    0x1008b47c
1008b464:	57                   	push   edi
1008b465:	e8 76 f4 f9 ff       	call   0x1002a8e0
1008b46a:	83 c4 04             	add    esp,0x4
1008b46d:	8b f8                	mov    edi,eax
1008b46f:	8b cf                	mov    ecx,edi
1008b471:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1008b474:	e8 07 f8 ff ff       	call   0x1008ac80
1008b479:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1008b47c:	8b 44 30 40          	mov    eax,DWORD PTR [eax+esi*1+0x40]
1008b480:	48                   	dec    eax
1008b481:	83 7d 10 00          	cmp    DWORD PTR [ebp+0x10],0x0
1008b485:	50                   	push   eax
1008b486:	74 04                	je     0x1008b48c
1008b488:	6a 01                	push   0x1
1008b48a:	eb 02                	jmp    0x1008b48e
1008b48c:	6a 00                	push   0x0
1008b48e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1008b494:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b497:	83 c4 08             	add    esp,0x8
1008b49a:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008b49d:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1008b4a3:	85 f6                	test   esi,esi
1008b4a5:	0f 84 cc 02 00 00    	je     0x1008b777
1008b4ab:	83 ec 08             	sub    esp,0x8
1008b4ae:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1008b4b5:	3f 
1008b4b6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1008b4bd:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b4c3:	d8 8e f4 00 00 00    	fmul   DWORD PTR [esi+0xf4]
1008b4c9:	f3 0f 10 86 c4 00 00 	movss  xmm0,DWORD PTR [esi+0xc4]
1008b4d0:	00 
1008b4d1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b4d4:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1008b4db:	3f 
1008b4dc:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1008b4e3:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b4e6:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
1008b4eb:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1008b4f0:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b4f6:	d8 8e f8 00 00 00    	fmul   DWORD PTR [esi+0xf8]
1008b4fc:	f3 0f 10 86 c8 00 00 	movss  xmm0,DWORD PTR [esi+0xc8]
1008b503:	00 
1008b504:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b507:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1008b50e:	3f 
1008b50f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1008b516:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b519:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
1008b51e:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1008b523:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b529:	d8 8e fc 00 00 00    	fmul   DWORD PTR [esi+0xfc]
1008b52f:	f3 0f 10 86 cc 00 00 	movss  xmm0,DWORD PTR [esi+0xcc]
1008b536:	00 
1008b537:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b53a:	f3 0f 10 1d d0 13 1a 	movss  xmm3,DWORD PTR ds:0x101a13d0
1008b541:	10 
1008b542:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
1008b549:	3e 
1008b54a:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b54d:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
1008b552:	c7 04 24 00 00 80 be 	mov    DWORD PTR [esp],0xbe800000
1008b559:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1008b560:	10 
1008b561:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1008b566:	f3 0f 10 15 28 2f 22 	movss  xmm2,DWORD PTR ds:0x10222f28
1008b56d:	10 
1008b56e:	f3 0f 10 0d 2c 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f2c
1008b575:	10 
1008b576:	f3 0f 10 05 30 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f30
1008b57d:	10 
1008b57e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b581:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008b585:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008b589:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b58d:	0f 14 d1             	unpcklps xmm2,xmm1
1008b590:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008b595:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
1008b59a:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
1008b59d:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b5a0:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b5a3:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b5a9:	d8 46 20             	fadd   DWORD PTR [esi+0x20]
1008b5ac:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
1008b5b3:	3e 
1008b5b4:	c7 04 24 00 00 80 be 	mov    DWORD PTR [esp],0xbe800000
1008b5bb:	d9 5e 20             	fstp   DWORD PTR [esi+0x20]
1008b5be:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b5c1:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b5c7:	d8 46 24             	fadd   DWORD PTR [esi+0x24]
1008b5ca:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
1008b5d1:	3e 
1008b5d2:	c7 04 24 00 00 80 be 	mov    DWORD PTR [esp],0xbe800000
1008b5d9:	d9 5e 24             	fstp   DWORD PTR [esi+0x24]
1008b5dc:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b5df:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b5e5:	d8 46 28             	fadd   DWORD PTR [esi+0x28]
1008b5e8:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x43c80000
1008b5ef:	43 
1008b5f0:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
1008b5f7:	d9 5e 28             	fstp   DWORD PTR [esi+0x28]
1008b5fa:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b600:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b603:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b606:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1008b60b:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
1008b612:	43 
1008b613:	f3 0f 10 59 20       	movss  xmm3,DWORD PTR [ecx+0x20]
1008b618:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1008b61d:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b622:	f3 0f 59 d9          	mulss  xmm3,xmm1
1008b626:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
1008b62d:	f3 0f 59 d1          	mulss  xmm2,xmm1
1008b631:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008b635:	0f 14 da             	unpcklps xmm3,xmm2
1008b638:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1008b63d:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1008b642:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
1008b645:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b648:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b64e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b651:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
1008b654:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
1008b65b:	43 
1008b65c:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
1008b663:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b669:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b66c:	83 c4 08             	add    esp,0x8
1008b66f:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008b672:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
1008b675:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
1008b67b:	85 c0                	test   eax,eax
1008b67d:	75 12                	jne    0x1008b691
1008b67f:	50                   	push   eax
1008b680:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1008b686:	83 c4 04             	add    esp,0x4
1008b689:	85 c0                	test   eax,eax
1008b68b:	75 04                	jne    0x1008b691
1008b68d:	33 c9                	xor    ecx,ecx
1008b68f:	eb 03                	jmp    0x1008b694
1008b691:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1008b694:	8b 01                	mov    eax,DWORD PTR [ecx]
1008b696:	ff 50 70             	call   DWORD PTR [eax+0x70]
1008b699:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b69c:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1008b6a2:	f3 0f 10 86 64 01 00 	movss  xmm0,DWORD PTR [esi+0x164]
1008b6a9:	00 
1008b6aa:	0f 2f 05 2c c8 1a 10 	comiss xmm0,DWORD PTR ds:0x101ac82c
1008b6b1:	76 1b                	jbe    0x1008b6ce
1008b6b3:	f3 0f 10 1d 3c ef 1b 	movss  xmm3,DWORD PTR ds:0x101bef3c
1008b6ba:	10 
1008b6bb:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b6c0:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b6c4:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
1008b6c9:	8b 45 c4             	mov    eax,DWORD PTR [ebp-0x3c]
1008b6cc:	eb 42                	jmp    0x1008b710
1008b6ce:	0f 2f 05 6c ef 1b 10 	comiss xmm0,DWORD PTR ds:0x101bef6c
1008b6d5:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b6da:	76 20                	jbe    0x1008b6fc
1008b6dc:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008b6e1:	f3 0f 58 c0          	addss  xmm0,xmm0
1008b6e5:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008b6ea:	f3 0f 58 d2          	addss  xmm2,xmm2
1008b6ee:	f3 0f 58 c9          	addss  xmm1,xmm1
1008b6f2:	f3 0f 11 45 b8       	movss  DWORD PTR [ebp-0x48],xmm0
1008b6f7:	8b 45 b8             	mov    eax,DWORD PTR [ebp-0x48]
1008b6fa:	eb 26                	jmp    0x1008b722
1008b6fc:	f3 0f 10 1d b8 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1eb8
1008b703:	10 
1008b704:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b708:	f3 0f 11 45 ac       	movss  DWORD PTR [ebp-0x54],xmm0
1008b70d:	8b 45 ac             	mov    eax,DWORD PTR [ebp-0x54]
1008b710:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008b715:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008b71a:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008b71e:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008b722:	0f 14 d1             	unpcklps xmm2,xmm1
1008b725:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008b72a:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b72d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b730:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1008b737:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1008b73e:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1008b745:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
1008b74c:	00 00 00 
1008b74f:	8d 45 ec             	lea    eax,[ebp-0x14]
1008b752:	50                   	push   eax
1008b753:	8d 45 e0             	lea    eax,[ebp-0x20]
1008b756:	c7 45 e0 00 00 00 00 	mov    DWORD PTR [ebp-0x20],0x0
1008b75d:	50                   	push   eax
1008b75e:	ff 77 04             	push   DWORD PTR [edi+0x4]
1008b761:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
1008b768:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
1008b76f:	e8 bc e8 08 00       	call   0x1011a030
1008b774:	83 c4 0c             	add    esp,0xc
1008b777:	8b cf                	mov    ecx,edi
1008b779:	e8 c2 ec ff ff       	call   0x1008a440
1008b77e:	8b 75 f8             	mov    esi,DWORD PTR [ebp-0x8]
1008b781:	33 ff                	xor    edi,edi
1008b783:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1008b786:	83 eb 01             	sub    ebx,0x1
1008b789:	0f 85 d1 fc ff ff    	jne    0x1008b460
1008b78f:	5f                   	pop    edi
1008b790:	5e                   	pop    esi
1008b791:	5b                   	pop    ebx
1008b792:	8b e5                	mov    esp,ebp
1008b794:	5d                   	pop    ebp
1008b795:	c3                   	ret
