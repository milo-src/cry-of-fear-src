
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c5f0 <.text+0x5b5f0>:
1005c5f0:	55                   	push   ebp
1005c5f1:	8b ec                	mov    ebp,esp
1005c5f3:	51                   	push   ecx
1005c5f4:	a1 e4 2e 22 10       	mov    eax,ds:0x10222ee4
1005c5f9:	57                   	push   edi
1005c5fa:	8b f9                	mov    edi,ecx
1005c5fc:	85 c0                	test   eax,eax
1005c5fe:	0f 84 4a 01 00 00    	je     0x1005c74e
1005c604:	56                   	push   esi
1005c605:	6a 00                	push   0x0
1005c607:	68 6c d6 21 10       	push   0x1021d66c
1005c60c:	68 50 d6 21 10       	push   0x1021d650
1005c611:	6a 00                	push   0x0
1005c613:	50                   	push   eax
1005c614:	e8 bd 4b 0e 00       	call   0x101411d6
1005c619:	8b f0                	mov    esi,eax
1005c61b:	83 c4 14             	add    esp,0x14
1005c61e:	85 f6                	test   esi,esi
1005c620:	0f 84 27 01 00 00    	je     0x1005c74d
1005c626:	80 be dc 00 00 00 00 	cmp    BYTE PTR [esi+0xdc],0x0
1005c62d:	0f 84 1a 01 00 00    	je     0x1005c74d
1005c633:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1005c636:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1005c63d:	00 
1005c63e:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1005c645:	9f                   	lahf
1005c646:	f6 c4 44             	test   ah,0x44
1005c649:	0f 8a a2 00 00 00    	jp     0x1005c6f1
1005c64f:	6a 00                	push   0x0
1005c651:	8d 41 50             	lea    eax,[ecx+0x50]
1005c654:	50                   	push   eax
1005c655:	8d 41 08             	lea    eax,[ecx+0x8]
1005c658:	50                   	push   eax
1005c659:	68 84 44 1b 10       	push   0x101b4484
1005c65e:	e8 ed b2 fb ff       	call   0x10017950
1005c663:	83 c4 10             	add    esp,0x10
1005c666:	85 c0                	test   eax,eax
1005c668:	0f 84 df 00 00 00    	je     0x1005c74d
1005c66e:	6a 00                	push   0x0
1005c670:	68 24 d6 21 10       	push   0x1021d624
1005c675:	68 9c c5 21 10       	push   0x1021c59c
1005c67a:	6a 00                	push   0x0
1005c67c:	50                   	push   eax
1005c67d:	e8 54 4b 0e 00       	call   0x101411d6
1005c682:	83 c4 14             	add    esp,0x14
1005c685:	85 c0                	test   eax,eax
1005c687:	0f 84 c0 00 00 00    	je     0x1005c74d
1005c68d:	f3 0f 2c 8e e0 00 00 	cvttss2si ecx,DWORD PTR [esi+0xe0]
1005c694:	00 
1005c695:	f3 0f 10 8e e4 00 00 	movss  xmm1,DWORD PTR [esi+0xe4]
1005c69c:	00 
1005c69d:	0f 57 c0             	xorps  xmm0,xmm0
1005c6a0:	0f 2f c1             	comiss xmm0,xmm1
1005c6a3:	89 88 e4 01 00 00    	mov    DWORD PTR [eax+0x1e4],ecx
1005c6a9:	c7 80 f4 01 00 00 00 	mov    DWORD PTR [eax+0x1f4],0x0
1005c6b0:	00 00 00 
1005c6b3:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1005c6b8:	0f 83 8f 00 00 00    	jae    0x1005c74d
1005c6be:	68 30 21 1a 10       	push   0x101a2130
1005c6c3:	6a 00                	push   0x0
1005c6c5:	e8 96 bd 0b 00       	call   0x10118460
1005c6ca:	83 c4 08             	add    esp,0x8
1005c6cd:	85 c0                	test   eax,eax
1005c6cf:	74 7c                	je     0x1005c74d
1005c6d1:	f3 0f 2c 4d fc       	cvttss2si ecx,DWORD PTR [ebp-0x4]
1005c6d6:	8b 10                	mov    edx,DWORD PTR [eax]
1005c6d8:	6a 01                	push   0x1
1005c6da:	51                   	push   ecx
1005c6db:	68 30 f5 1a 10       	push   0x101af530
1005c6e0:	51                   	push   ecx
1005c6e1:	8b c8                	mov    ecx,eax
1005c6e3:	ff 92 94 00 00 00    	call   DWORD PTR [edx+0x94]
1005c6e9:	5e                   	pop    esi
1005c6ea:	5f                   	pop    edi
1005c6eb:	8b e5                	mov    esp,ebp
1005c6ed:	5d                   	pop    ebp
1005c6ee:	c2 10 00             	ret    0x10
1005c6f1:	68 30 21 1a 10       	push   0x101a2130
1005c6f6:	6a 00                	push   0x0
1005c6f8:	e8 63 bd 0b 00       	call   0x10118460
1005c6fd:	8b f8                	mov    edi,eax
1005c6ff:	83 c4 08             	add    esp,0x8
1005c702:	85 ff                	test   edi,edi
1005c704:	74 47                	je     0x1005c74d
1005c706:	53                   	push   ebx
1005c707:	6a 1b                	push   0x1b
1005c709:	8b cf                	mov    ecx,edi
1005c70b:	e8 00 3c 08 00       	call   0x100e0310
1005c710:	8b d8                	mov    ebx,eax
1005c712:	85 db                	test   ebx,ebx
1005c714:	74 36                	je     0x1005c74c
1005c716:	68 30 f5 1a 10       	push   0x101af530
1005c71b:	e8 40 37 08 00       	call   0x100dfe60
1005c720:	66 0f 6e 83 e4 01 00 	movd   xmm0,DWORD PTR [ebx+0x1e4]
1005c727:	00 
1005c728:	83 c4 04             	add    esp,0x4
1005c72b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005c72e:	8b 8c 87 40 25 00 00 	mov    ecx,DWORD PTR [edi+eax*4+0x2540]
1005c735:	f3 0f 11 86 e0 00 00 	movss  DWORD PTR [esi+0xe0],xmm0
1005c73c:	00 
1005c73d:	66 0f 6e c1          	movd   xmm0,ecx
1005c741:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005c744:	f3 0f 11 86 e4 00 00 	movss  DWORD PTR [esi+0xe4],xmm0
1005c74b:	00 
1005c74c:	5b                   	pop    ebx
1005c74d:	5e                   	pop    esi
1005c74e:	5f                   	pop    edi
1005c74f:	8b e5                	mov    esp,ebp
1005c751:	5d                   	pop    ebp
1005c752:	c2 10 00             	ret    0x10
