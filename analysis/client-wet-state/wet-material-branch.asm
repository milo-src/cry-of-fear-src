
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006747d <.text+0x6647d>:
1006747d:	8b 7d f8             	mov    edi,DWORD PTR [ebp-0x8]
10067480:	0f bf 46 06          	movsx  eax,WORD PTR [esi+0x6]
10067484:	83 ec 08             	sub    esp,0x8
10067487:	66 0f 6e c0          	movd   xmm0,eax
1006748b:	0f bf 46 04          	movsx  eax,WORD PTR [esi+0x4]
1006748f:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10067492:	f3 0f 59 45 d4       	mulss  xmm0,DWORD PTR [ebp-0x2c]
10067497:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1006749d:	66 0f 6e c0          	movd   xmm0,eax
100674a1:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100674a4:	f3 0f 59 45 d0       	mulss  xmm0,DWORD PTR [ebp-0x30]
100674a9:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100674ae:	ff 15 14 e7 1b 10    	call   DWORD PTR ds:0x101be714
100674b4:	a1 bc dd 4c 10       	mov    eax,ds:0x104cddbc
100674b9:	0f 57 c9             	xorps  xmm1,xmm1
100674bc:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100674c1:	0f 2e c1             	ucomiss xmm0,xmm1
100674c4:	9f                   	lahf
100674c5:	f6 c4 44             	test   ah,0x44
100674c8:	0f 8b 4a 02 00 00    	jnp    0x10067718
100674ce:	ff 15 d8 26 1b 10    	call   DWORD PTR ds:0x101b26d8
100674d4:	33 db                	xor    ebx,ebx
100674d6:	39 47 30             	cmp    DWORD PTR [edi+0x30],eax
100674d9:	68 68 dd 14 10       	push   0x1014dd68
100674de:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
100674e1:	0f 94 c3             	sete   bl
100674e4:	e8 07 c8 06 00       	call   0x100d3cf0
100674e9:	83 c4 08             	add    esp,0x8
100674ec:	85 c0                	test   eax,eax
100674ee:	0f 84 b9 00 00 00    	je     0x100675ad
100674f4:	8b 5d f4             	mov    ebx,DWORD PTR [ebp-0xc]
100674f7:	68 3c de 14 10       	push   0x1014de3c
100674fc:	53                   	push   ebx
100674fd:	e8 ee c7 06 00       	call   0x100d3cf0
10067502:	83 c4 08             	add    esp,0x8
10067505:	85 c0                	test   eax,eax
10067507:	74 3e                	je     0x10067547
10067509:	f3 0f 10 05 88 fe 18 	movss  xmm0,DWORD PTR ds:0x1018fe88
10067510:	10 
10067511:	83 ec 10             	sub    esp,0x10
10067514:	80 3d 49 cb 18 10 00 	cmp    BYTE PTR ds:0x1018cb49,0x0
1006751b:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10067521:	0f 85 32 01 00 00    	jne    0x10067659
10067527:	a1 bc dd 4c 10       	mov    eax,ds:0x104cddbc
1006752c:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
10067531:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
10067537:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
1006753d:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10067542:	e9 90 01 00 00       	jmp    0x100676d7
10067547:	a1 bc dd 4c 10       	mov    eax,ds:0x104cddbc
1006754c:	68 74 dd 14 10       	push   0x1014dd74
10067551:	53                   	push   ebx
10067552:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10067557:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
1006755c:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
10067561:	e8 8a c7 06 00       	call   0x100d3cf0
10067566:	83 c4 08             	add    esp,0x8
10067569:	85 c0                	test   eax,eax
1006756b:	74 28                	je     0x10067595
1006756d:	83 ec 08             	sub    esp,0x8
10067570:	c7 44 24 04 cd cc cc 	mov    DWORD PTR [esp+0x4],0x3dcccccd
10067577:	3d 
10067578:	c7 04 24 cd cc cc bd 	mov    DWORD PTR [esp],0xbdcccccd
1006757f:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10067585:	d8 45 ec             	fadd   DWORD PTR [ebp-0x14]
10067588:	83 c4 08             	add    esp,0x8
1006758b:	d9 5d ec             	fstp   DWORD PTR [ebp-0x14]
1006758e:	f3 0f 10 4d ec       	movss  xmm1,DWORD PTR [ebp-0x14]
10067593:	eb 05                	jmp    0x1006759a
10067595:	f3 0f 10 4d c8       	movss  xmm1,DWORD PTR [ebp-0x38]
1006759a:	f3 0f 10 05 88 fe 18 	movss  xmm0,DWORD PTR ds:0x1018fe88
100675a1:	10 
100675a2:	83 ec 10             	sub    esp,0x10
100675a5:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100675ab:	eb 84                	jmp    0x10067531
100675ad:	83 3d 48 6b 55 10 00 	cmp    DWORD PTR ds:0x10556b48,0x0
100675b4:	75 08                	jne    0x100675be
100675b6:	85 db                	test   ebx,ebx
100675b8:	0f 84 87 00 00 00    	je     0x10067645
100675be:	8b 5d f4             	mov    ebx,DWORD PTR [ebp-0xc]
100675c1:	68 38 dd 14 10       	push   0x1014dd38
100675c6:	53                   	push   ebx
100675c7:	e8 24 c7 06 00       	call   0x100d3cf0
100675cc:	83 c4 08             	add    esp,0x8
100675cf:	85 c0                	test   eax,eax
100675d1:	75 12                	jne    0x100675e5
100675d3:	68 48 dd 14 10       	push   0x1014dd48
100675d8:	53                   	push   ebx
100675d9:	e8 12 c7 06 00       	call   0x100d3cf0
100675de:	83 c4 08             	add    esp,0x8
100675e1:	85 c0                	test   eax,eax
100675e3:	74 63                	je     0x10067648
100675e5:	f3 0f 10 05 a4 95 55 	movss  xmm0,DWORD PTR ds:0x105595a4
100675ec:	10 
100675ed:	f3 0f 58 05 a0 95 55 	addss  xmm0,DWORD PTR ds:0x105595a0
100675f4:	10 
100675f5:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
100675fa:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10067600:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [ebp-0x38]
10067605:	d9 5d ec             	fstp   DWORD PTR [ebp-0x14]
10067608:	0f 2f 45 ec          	comiss xmm0,DWORD PTR [ebp-0x14]
1006760c:	0f 86 72 00 00 00    	jbe    0x10067684
10067612:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10067618:	d8 25 a0 95 55 10    	fsub   DWORD PTR ds:0x105595a0
1006761e:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
10067625:	10 
10067626:	d8 35 a4 95 55 10    	fdiv   DWORD PTR ds:0x105595a4
1006762c:	0f 28 c1             	movaps xmm0,xmm1
1006762f:	d9 5d c8             	fstp   DWORD PTR [ebp-0x38]
10067632:	f3 0f 5d 45 c8       	minss  xmm0,DWORD PTR [ebp-0x38]
10067637:	f3 0f 5c c8          	subss  xmm1,xmm0
1006763b:	f3 0f 58 0d e0 e3 13 	addss  xmm1,DWORD PTR ds:0x1013e3e0
10067642:	10 
10067643:	eb 47                	jmp    0x1006768c
10067645:	8b 5d f4             	mov    ebx,DWORD PTR [ebp-0xc]
10067648:	f3 0f 10 05 88 fe 18 	movss  xmm0,DWORD PTR ds:0x1018fe88
1006764f:	10 
10067650:	83 ec 10             	sub    esp,0x10
10067653:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10067659:	0f bf 46 02          	movsx  eax,WORD PTR [esi+0x2]
1006765d:	8d 0c 40             	lea    ecx,[eax+eax*2]
10067660:	a1 ac e4 4c 10       	mov    eax,ds:0x104ce4ac
10067665:	f3 0f 10 44 88 08    	movss  xmm0,DWORD PTR [eax+ecx*4+0x8]
1006766b:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10067671:	f3 0f 10 44 88 04    	movss  xmm0,DWORD PTR [eax+ecx*4+0x4]
10067677:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1006767d:	f3 0f 10 04 88       	movss  xmm0,DWORD PTR [eax+ecx*4]
10067682:	eb 4e                	jmp    0x100676d2
10067684:	f3 0f 10 0d f0 cc 13 	movss  xmm1,DWORD PTR ds:0x1013ccf0
1006768b:	10 
1006768c:	0f bf 46 02          	movsx  eax,WORD PTR [esi+0x2]
10067690:	83 ec 10             	sub    esp,0x10
10067693:	f3 0f 10 05 88 fe 18 	movss  xmm0,DWORD PTR ds:0x1018fe88
1006769a:	10 
1006769b:	8d 0c 40             	lea    ecx,[eax+eax*2]
1006769e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100676a4:	a1 ac e4 4c 10       	mov    eax,ds:0x104ce4ac
100676a9:	f3 0f 10 44 88 08    	movss  xmm0,DWORD PTR [eax+ecx*4+0x8]
100676af:	f3 0f 5e c1          	divss  xmm0,xmm1
100676b3:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100676b9:	f3 0f 10 44 88 04    	movss  xmm0,DWORD PTR [eax+ecx*4+0x4]
100676bf:	f3 0f 5e c1          	divss  xmm0,xmm1
100676c3:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100676c9:	f3 0f 10 04 88       	movss  xmm0,DWORD PTR [eax+ecx*4]
100676ce:	f3 0f 5e c1          	divss  xmm0,xmm1
100676d2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100676d7:	ff 15 64 e6 1b 10    	call   DWORD PTR ds:0x101be664
