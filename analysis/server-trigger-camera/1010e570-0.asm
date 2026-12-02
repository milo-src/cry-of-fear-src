
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010e570 <.text+0x10d570>:
1010e570:	55                   	push   ebp
1010e571:	8b ec                	mov    ebp,esp
1010e573:	83 e4 f8             	and    esp,0xfffffff8
1010e576:	83 ec 20             	sub    esp,0x20
1010e579:	56                   	push   esi
1010e57a:	57                   	push   edi
1010e57b:	8b f9                	mov    edi,ecx
1010e57d:	8b 8f fc 00 00 00    	mov    ecx,DWORD PTR [edi+0xfc]
1010e583:	85 c9                	test   ecx,ecx
1010e585:	0f 84 aa 02 00 00    	je     0x1010e835
1010e58b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010e58e:	f3 0f 10 8f 10 01 00 	movss  xmm1,DWORD PTR [edi+0x110]
1010e595:	00 
1010e596:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1010e59d:	00 
1010e59e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e5a3:	f3 0f 59 40 04       	mulss  xmm0,DWORD PTR [eax+0x4]
1010e5a8:	f3 0f 5c c8          	subss  xmm1,xmm0
1010e5ac:	0f 57 c0             	xorps  xmm0,xmm0
1010e5af:	0f 2f c1             	comiss xmm0,xmm1
1010e5b2:	f3 0f 11 8f 10 01 00 	movss  DWORD PTR [edi+0x110],xmm1
1010e5b9:	00 
1010e5ba:	0f 82 57 01 00 00    	jb     0x1010e717
1010e5c0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010e5c3:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
1010e5c9:	85 d2                	test   edx,edx
1010e5cb:	74 44                	je     0x1010e611
1010e5cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e5d2:	51                   	push   ecx
1010e5d3:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010e5da:	6a 03                	push   0x3
1010e5dc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010e5e2:	57                   	push   edi
1010e5e3:	03 c2                	add    eax,edx
1010e5e5:	57                   	push   edi
1010e5e6:	50                   	push   eax
1010e5e7:	e8 04 3a ff ff       	call   0x10101ff0
1010e5ec:	8b 8f fc 00 00 00    	mov    ecx,DWORD PTR [edi+0xfc]
1010e5f2:	83 c4 14             	add    esp,0x14
1010e5f5:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010e5f8:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1010e5ff:	74 10                	je     0x1010e611
1010e601:	c7 80 d8 01 00 00 00 	mov    DWORD PTR [eax+0x1d8],0x0
1010e608:	00 00 00 
1010e60b:	8b 8f fc 00 00 00    	mov    ecx,DWORD PTR [edi+0xfc]
1010e611:	8b 01                	mov    eax,DWORD PTR [ecx]
1010e613:	ff 90 dc 00 00 00    	call   DWORD PTR [eax+0xdc]
1010e619:	8b c8                	mov    ecx,eax
1010e61b:	89 8f fc 00 00 00    	mov    DWORD PTR [edi+0xfc],ecx
1010e621:	85 c9                	test   ecx,ecx
1010e623:	75 1d                	jne    0x1010e642
1010e625:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010e628:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1010e62f:	10 
1010e630:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
1010e635:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1010e63a:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1010e63d:	e9 d5 00 00 00       	jmp    0x1010e717
1010e642:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1010e645:	f3 0f 10 82 fc 01 00 	movss  xmm0,DWORD PTR [edx+0x1fc]
1010e64c:	00 
1010e64d:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1010e654:	9f                   	lahf
1010e655:	f6 c4 44             	test   ah,0x44
1010e658:	7b 0b                	jnp    0x1010e665
1010e65a:	f3 0f 11 87 14 01 00 	movss  DWORD PTR [edi+0x114],xmm0
1010e661:	00 
1010e662:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1010e665:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1010e668:	f3 0f 10 4a 0c       	movss  xmm1,DWORD PTR [edx+0xc]
1010e66d:	f3 0f 10 52 08       	movss  xmm2,DWORD PTR [edx+0x8]
1010e672:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
1010e677:	f3 0f 5c 4e 0c       	subss  xmm1,DWORD PTR [esi+0xc]
1010e67c:	f3 0f 5c 56 08       	subss  xmm2,DWORD PTR [esi+0x8]
1010e681:	f3 0f 5c 46 10       	subss  xmm0,DWORD PTR [esi+0x10]
1010e686:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
1010e68c:	f3 0f 59 c9          	mulss  xmm1,xmm1
1010e690:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
1010e696:	f3 0f 59 d2          	mulss  xmm2,xmm2
1010e69a:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1010e6a0:	f3 0f 59 c0          	mulss  xmm0,xmm0
1010e6a4:	f3 0f 58 ca          	addss  xmm1,xmm2
1010e6a8:	f3 0f 58 c8          	addss  xmm1,xmm0
1010e6ac:	0f 5a c1             	cvtps2pd xmm0,xmm1
1010e6af:	0f 57 c9             	xorps  xmm1,xmm1
1010e6b2:	66 0f 2e c8          	ucomisd xmm1,xmm0
1010e6b6:	77 06                	ja     0x1010e6be
1010e6b8:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1010e6bc:	eb 05                	jmp    0x1010e6c3
1010e6be:	e8 cd d7 05 00       	call   0x1016be90
1010e6c3:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1010e6c7:	8d 44 24 1c          	lea    eax,[esp+0x1c]
1010e6cb:	50                   	push   eax
1010e6cc:	8d 4c 24 14          	lea    ecx,[esp+0x14]
1010e6d0:	f3 0f 11 87 10 01 00 	movss  DWORD PTR [edi+0x110],xmm0
1010e6d7:	00 
1010e6d8:	e8 93 97 f0 ff       	call   0x10017e70
1010e6dd:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1010e6e1:	66 0f d6 46 44       	movq   QWORD PTR [esi+0x44],xmm0
1010e6e6:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1010e6e9:	89 46 4c             	mov    DWORD PTR [esi+0x4c],eax
1010e6ec:	8b 8f fc 00 00 00    	mov    ecx,DWORD PTR [edi+0xfc]
1010e6f2:	8b 01                	mov    eax,DWORD PTR [ecx]
1010e6f4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010e6fa:	ff d0                	call   eax
1010e6fc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e701:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1010e705:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1010e70b:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1010e70f:	f3 0f 11 87 0c 01 00 	movss  DWORD PTR [edi+0x10c],xmm0
1010e716:	00 
1010e717:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e71c:	83 ec 0c             	sub    esp,0xc
1010e71f:	f3 0f 10 87 0c 01 00 	movss  xmm0,DWORD PTR [edi+0x10c]
1010e726:	00 
1010e727:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1010e72a:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1010e72f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010e732:	76 34                	jbe    0x1010e768
1010e734:	f3 0f 59 87 20 01 00 	mulss  xmm0,DWORD PTR [edi+0x120]
1010e73b:	00 
1010e73c:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1010e742:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1010e749:	00 
1010e74a:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1010e750:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010e757:	e8 44 8d 00 00       	call   0x101174a0
1010e75c:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1010e760:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
1010e766:	eb 38                	jmp    0x1010e7a0
1010e768:	f3 0f 59 87 1c 01 00 	mulss  xmm0,DWORD PTR [edi+0x11c]
1010e76f:	00 
1010e770:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1010e776:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1010e77d:	00 
1010e77e:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1010e784:	f3 0f 10 87 14 01 00 	movss  xmm0,DWORD PTR [edi+0x114]
1010e78b:	00 
1010e78c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010e791:	e8 0a 8d 00 00       	call   0x101174a0
1010e796:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1010e79a:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
1010e7a0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010e7a3:	83 c4 0c             	add    esp,0xc
1010e7a6:	f3 0f 10 2d 90 13 1a 	movss  xmm5,DWORD PTR ds:0x101a1390
1010e7ad:	10 
1010e7ae:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
1010e7b5:	00 
1010e7b6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e7bb:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010e7be:	f3 0f 10 70 04       	movss  xmm6,DWORD PTR [eax+0x4]
1010e7c3:	f3 0f 10 99 fc 01 00 	movss  xmm3,DWORD PTR [ecx+0x1fc]
1010e7ca:	00 
1010e7cb:	f3 0f 58 f6          	addss  xmm6,xmm6
1010e7cf:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
1010e7d4:	0f 28 e3             	movaps xmm4,xmm3
1010e7d7:	f3 0f 59 61 44       	mulss  xmm4,DWORD PTR [ecx+0x44]
1010e7dc:	f3 0f 10 51 48       	movss  xmm2,DWORD PTR [ecx+0x48]
1010e7e1:	f3 0f 10 49 4c       	movss  xmm1,DWORD PTR [ecx+0x4c]
1010e7e6:	f3 0f 5c ee          	subss  xmm5,xmm6
1010e7ea:	f3 0f 59 e6          	mulss  xmm4,xmm6
1010e7ee:	f3 0f 59 d3          	mulss  xmm2,xmm3
1010e7f2:	f3 0f 59 c5          	mulss  xmm0,xmm5
1010e7f6:	f3 0f 59 d6          	mulss  xmm2,xmm6
1010e7fa:	f3 0f 58 e0          	addss  xmm4,xmm0
1010e7fe:	f3 0f 59 cb          	mulss  xmm1,xmm3
1010e802:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
1010e807:	f3 0f 59 c5          	mulss  xmm0,xmm5
1010e80b:	f3 0f 59 ce          	mulss  xmm1,xmm6
1010e80f:	f3 0f 58 d0          	addss  xmm2,xmm0
1010e813:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1010e818:	f3 0f 59 c5          	mulss  xmm0,xmm5
1010e81c:	f3 0f 58 c8          	addss  xmm1,xmm0
1010e820:	0f 14 e2             	unpcklps xmm4,xmm2
1010e823:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1010e828:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
1010e82e:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1010e832:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1010e835:	5f                   	pop    edi
1010e836:	5e                   	pop    esi
1010e837:	8b e5                	mov    esp,ebp
1010e839:	5d                   	pop    ebp
1010e83a:	c3                   	ret
