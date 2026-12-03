
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e5f0 <.text+0x4d5f0>:
1004e5f0:	55                   	push   ebp
1004e5f1:	8b ec                	mov    ebp,esp
1004e5f3:	83 ec 5c             	sub    esp,0x5c
1004e5f6:	83 7d 18 01          	cmp    DWORD PTR [ebp+0x18],0x1
1004e5fa:	0f 8c 86 02 00 00    	jl     0x1004e886
1004e600:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1004e603:	f3 0f 10 5d 38       	movss  xmm3,DWORD PTR [ebp+0x38]
1004e608:	48                   	dec    eax
1004e609:	f3 0f 10 65 34       	movss  xmm4,DWORD PTR [ebp+0x34]
1004e60e:	f3 0f 10 55 24       	movss  xmm2,DWORD PTR [ebp+0x24]
1004e613:	53                   	push   ebx
1004e614:	8b 5d 20             	mov    ebx,DWORD PTR [ebp+0x20]
1004e617:	56                   	push   esi
1004e618:	8b 75 1c             	mov    esi,DWORD PTR [ebp+0x1c]
1004e61b:	57                   	push   edi
1004e61c:	8b 7d 10             	mov    edi,DWORD PTR [ebp+0x10]
1004e61f:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
1004e622:	83 7d 28 04          	cmp    DWORD PTR [ebp+0x28],0x4
1004e626:	0f 85 1c 01 00 00    	jne    0x1004e748
1004e62c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1004e630:	83 ec 08             	sub    esp,0x8
1004e633:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1004e63a:	3f 
1004e63b:	c7 04 24 00 00 00 bf 	mov    DWORD PTR [esp],0xbf000000
1004e642:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e648:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1004e64b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1004e652:	3f 
1004e653:	c7 04 24 00 00 00 bf 	mov    DWORD PTR [esp],0xbf000000
1004e65a:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e660:	d8 45 fc             	fadd   DWORD PTR [ebp-0x4]
1004e663:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1004e66a:	3f 
1004e66b:	c7 04 24 00 00 00 bf 	mov    DWORD PTR [esp],0xbf000000
1004e672:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1004e675:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e67b:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1004e67e:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1004e685:	3f 
1004e686:	c7 04 24 00 00 00 bf 	mov    DWORD PTR [esp],0xbf000000
1004e68d:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e693:	d8 45 fc             	fadd   DWORD PTR [ebp-0x4]
1004e696:	83 c4 08             	add    esp,0x8
1004e699:	f3 0f 10 55 f8       	movss  xmm2,DWORD PTR [ebp-0x8]
1004e69e:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1004e6a1:	f3 0f 10 5d fc       	movss  xmm3,DWORD PTR [ebp-0x4]
1004e6a6:	0f 28 c2             	movaps xmm0,xmm2
1004e6a9:	0f 28 cb             	movaps xmm1,xmm3
1004e6ac:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004e6b0:	f3 0f 59 cb          	mulss  xmm1,xmm3
1004e6b4:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e6b8:	0f 2f 0d f0 cc 13 10 	comiss xmm1,DWORD PTR ds:0x1013ccf0
1004e6bf:	0f 87 6b ff ff ff    	ja     0x1004e630
1004e6c5:	f3 0f 59 55 34       	mulss  xmm2,DWORD PTR [ebp+0x34]
1004e6ca:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1004e6cd:	f3 0f 59 5d 38       	mulss  xmm3,DWORD PTR [ebp+0x38]
1004e6d2:	f3 0f 10 65 24       	movss  xmm4,DWORD PTR [ebp+0x24]
1004e6d7:	0f 28 ca             	movaps xmm1,xmm2
1004e6da:	f3 0f 59 0f          	mulss  xmm1,DWORD PTR [edi]
1004e6de:	0f 28 c3             	movaps xmm0,xmm3
1004e6e1:	f3 0f 59 00          	mulss  xmm0,DWORD PTR [eax]
1004e6e5:	f3 0f 58 0b          	addss  xmm1,DWORD PTR [ebx]
1004e6e9:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e6ed:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1004e6f2:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e6f6:	f3 0f 59 58 08       	mulss  xmm3,DWORD PTR [eax+0x8]
1004e6fb:	f3 0f 59 cc          	mulss  xmm1,xmm4
1004e6ff:	f3 0f 58 0e          	addss  xmm1,DWORD PTR [esi]
1004e703:	f3 0f 11 4d e8       	movss  DWORD PTR [ebp-0x18],xmm1
1004e708:	0f 28 ca             	movaps xmm1,xmm2
1004e70b:	f3 0f 59 4f 04       	mulss  xmm1,DWORD PTR [edi+0x4]
1004e710:	f3 0f 59 57 08       	mulss  xmm2,DWORD PTR [edi+0x8]
1004e715:	f3 0f 58 4b 04       	addss  xmm1,DWORD PTR [ebx+0x4]
1004e71a:	f3 0f 58 53 08       	addss  xmm2,DWORD PTR [ebx+0x8]
1004e71f:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e723:	f3 0f 58 d3          	addss  xmm2,xmm3
1004e727:	f3 0f 59 cc          	mulss  xmm1,xmm4
1004e72b:	f3 0f 59 d4          	mulss  xmm2,xmm4
1004e72f:	f3 0f 58 4e 04       	addss  xmm1,DWORD PTR [esi+0x4]
1004e734:	f3 0f 58 56 08       	addss  xmm2,DWORD PTR [esi+0x8]
1004e739:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
1004e73e:	f3 0f 11 55 f0       	movss  DWORD PTR [ebp-0x10],xmm2
1004e743:	e9 7a 00 00 00       	jmp    0x1004e7c2
1004e748:	f3 0f 10 0f          	movss  xmm1,DWORD PTR [edi]
1004e74c:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1004e74f:	f3 0f 59 cc          	mulss  xmm1,xmm4
1004e753:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004e757:	f3 0f 58 0b          	addss  xmm1,DWORD PTR [ebx]
1004e75b:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e75f:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e763:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1004e768:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e76c:	f3 0f 59 ca          	mulss  xmm1,xmm2
1004e770:	f3 0f 58 0e          	addss  xmm1,DWORD PTR [esi]
1004e774:	f3 0f 11 4d e8       	movss  DWORD PTR [ebp-0x18],xmm1
1004e779:	f3 0f 10 4f 04       	movss  xmm1,DWORD PTR [edi+0x4]
1004e77e:	f3 0f 59 cc          	mulss  xmm1,xmm4
1004e782:	f3 0f 58 4b 04       	addss  xmm1,DWORD PTR [ebx+0x4]
1004e787:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e78b:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1004e790:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e794:	f3 0f 59 ca          	mulss  xmm1,xmm2
1004e798:	f3 0f 58 4e 04       	addss  xmm1,DWORD PTR [esi+0x4]
1004e79d:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
1004e7a2:	f3 0f 10 4f 08       	movss  xmm1,DWORD PTR [edi+0x8]
1004e7a7:	f3 0f 59 cc          	mulss  xmm1,xmm4
1004e7ab:	f3 0f 58 4b 08       	addss  xmm1,DWORD PTR [ebx+0x8]
1004e7b0:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e7b4:	f3 0f 59 ca          	mulss  xmm1,xmm2
1004e7b8:	f3 0f 58 4e 08       	addss  xmm1,DWORD PTR [esi+0x8]
1004e7bd:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
1004e7c2:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e7c7:	6a 01                	push   0x1
1004e7c9:	6a 00                	push   0x0
1004e7cb:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1004e7ce:	ff d0                	call   eax
1004e7d0:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e7d5:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
1004e7d8:	ff d0                	call   eax
1004e7da:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e7df:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
1004e7e2:	8b 40 34             	mov    eax,DWORD PTR [eax+0x34]
1004e7e5:	ff d0                	call   eax
1004e7e7:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e7ec:	6a 02                	push   0x2
1004e7ee:	8b 40 38             	mov    eax,DWORD PTR [eax+0x38]
1004e7f1:	ff d0                	call   eax
1004e7f3:	8d 45 a4             	lea    eax,[ebp-0x5c]
1004e7f6:	50                   	push   eax
1004e7f7:	6a ff                	push   0xffffffff
1004e7f9:	6a 02                	push   0x2
1004e7fb:	8d 45 e8             	lea    eax,[ebp-0x18]
1004e7fe:	50                   	push   eax
1004e7ff:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e804:	56                   	push   esi
1004e805:	8b 40 3c             	mov    eax,DWORD PTR [eax+0x3c]
1004e808:	ff d0                	call   eax
1004e80a:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
1004e80f:	83 c4 24             	add    esp,0x24
1004e812:	0f 2e 05 f0 cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccf0
1004e819:	9f                   	lahf
1004e81a:	f6 c4 44             	test   ah,0x44
1004e81d:	7b 41                	jnp    0x1004e860
1004e81f:	83 7d b0 00          	cmp    DWORD PTR [ebp-0x50],0x0
1004e823:	75 3b                	jne    0x1004e860
1004e825:	8b 45 28             	mov    eax,DWORD PTR [ebp+0x28]
1004e828:	83 f8 04             	cmp    eax,0x4
1004e82b:	74 25                	je     0x1004e852
1004e82d:	50                   	push   eax
1004e82e:	8d 45 e8             	lea    eax,[ebp-0x18]
1004e831:	50                   	push   eax
1004e832:	56                   	push   esi
1004e833:	8d 45 a4             	lea    eax,[ebp-0x5c]
1004e836:	50                   	push   eax
1004e837:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004e83a:	e8 21 02 00 00       	call   0x1004ea60
1004e83f:	ff 75 28             	push   DWORD PTR [ebp+0x28]
1004e842:	8d 45 a4             	lea    eax,[ebp-0x5c]
1004e845:	dd d8                	fstp   st(0)
1004e847:	50                   	push   eax
1004e848:	e8 63 fd ff ff       	call   0x1004e5b0
1004e84d:	83 c4 1c             	add    esp,0x1c
1004e850:	eb 0e                	jmp    0x1004e860
1004e852:	8d 45 a4             	lea    eax,[ebp-0x5c]
1004e855:	6a 04                	push   0x4
1004e857:	50                   	push   eax
1004e858:	e8 53 fd ff ff       	call   0x1004e5b0
1004e85d:	83 c4 08             	add    esp,0x8
1004e860:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e865:	8b 40 30             	mov    eax,DWORD PTR [eax+0x30]
1004e868:	ff d0                	call   eax
1004e86a:	83 6d 18 01          	sub    DWORD PTR [ebp+0x18],0x1
1004e86e:	f3 0f 10 55 24       	movss  xmm2,DWORD PTR [ebp+0x24]
1004e873:	f3 0f 10 5d 38       	movss  xmm3,DWORD PTR [ebp+0x38]
1004e878:	f3 0f 10 65 34       	movss  xmm4,DWORD PTR [ebp+0x34]
1004e87d:	0f 85 9f fd ff ff    	jne    0x1004e622
1004e883:	5f                   	pop    edi
1004e884:	5e                   	pop    esi
1004e885:	5b                   	pop    ebx
1004e886:	8b e5                	mov    esp,ebp
1004e888:	5d                   	pop    ebp
1004e889:	c3                   	ret
