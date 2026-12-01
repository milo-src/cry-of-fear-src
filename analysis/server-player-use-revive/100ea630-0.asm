
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ea630 <.text+0xe9630>:
100ea630:	55                   	push   ebp
100ea631:	8b ec                	mov    ebp,esp
100ea633:	81 ec b8 00 00 00    	sub    esp,0xb8
100ea639:	56                   	push   esi
100ea63a:	8b f1                	mov    esi,ecx
100ea63c:	80 be e8 1e 00 00 00 	cmp    BYTE PTR [esi+0x1ee8],0x0
100ea643:	0f 85 1d 07 00 00    	jne    0x100ead66
100ea649:	83 be a0 1e 00 00 00 	cmp    DWORD PTR [esi+0x1ea0],0x0
100ea650:	0f 85 10 07 00 00    	jne    0x100ead66
100ea656:	e8 75 a8 ff ff       	call   0x100e4ed0
100ea65b:	85 c0                	test   eax,eax
100ea65d:	0f 85 03 07 00 00    	jne    0x100ead66
100ea663:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea666:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
100ea66c:	0b 86 b0 22 00 00    	or     eax,DWORD PTR [esi+0x22b0]
100ea672:	0b 86 b4 22 00 00    	or     eax,DWORD PTR [esi+0x22b4]
100ea678:	a8 20                	test   al,0x20
100ea67a:	0f 84 e6 06 00 00    	je     0x100ead66
100ea680:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ea685:	f3 0f 10 86 10 06 00 	movss  xmm0,DWORD PTR [esi+0x610]
100ea68c:	00 
100ea68d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100ea690:	0f 87 d0 06 00 00    	ja     0x100ead66
100ea696:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100ea69c:	e8 df d0 f2 ff       	call   0x10017780
100ea6a1:	85 c0                	test   eax,eax
100ea6a3:	0f 85 bd 06 00 00    	jne    0x100ead66
100ea6a9:	f6 86 b0 22 00 00 20 	test   BYTE PTR [esi+0x22b0],0x20
100ea6b0:	57                   	push   edi
100ea6b1:	0f 84 1c 01 00 00    	je     0x100ea7d3
100ea6b7:	8d 8e dc 24 00 00    	lea    ecx,[esi+0x24dc]
100ea6bd:	e8 be d0 f2 ff       	call   0x10017780
100ea6c2:	85 c0                	test   eax,eax
100ea6c4:	74 34                	je     0x100ea6fa
100ea6c6:	8d 8e dc 24 00 00    	lea    ecx,[esi+0x24dc]
100ea6cc:	e8 cf d0 f2 ff       	call   0x100177a0
100ea6d1:	51                   	push   ecx
100ea6d2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ea6d9:	8b c8                	mov    ecx,eax
100ea6db:	6a 00                	push   0x0
100ea6dd:	8b 10                	mov    edx,DWORD PTR [eax]
100ea6df:	56                   	push   esi
100ea6e0:	56                   	push   esi
100ea6e1:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
100ea6e7:	6a 00                	push   0x0
100ea6e9:	8d 8e dc 24 00 00    	lea    ecx,[esi+0x24dc]
100ea6ef:	e8 4c d0 f2 ff       	call   0x10017740
100ea6f4:	5f                   	pop    edi
100ea6f5:	5e                   	pop    esi
100ea6f6:	8b e5                	mov    esp,ebp
100ea6f8:	5d                   	pop    ebp
100ea6f9:	c3                   	ret
100ea6fa:	8b 8e 0c 23 00 00    	mov    ecx,DWORD PTR [esi+0x230c]
100ea700:	85 c9                	test   ecx,ecx
100ea702:	74 24                	je     0x100ea728
100ea704:	8b 01                	mov    eax,DWORD PTR [ecx]
100ea706:	51                   	push   ecx
100ea707:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ea70e:	6a 00                	push   0x0
100ea710:	56                   	push   esi
100ea711:	56                   	push   esi
100ea712:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100ea718:	5f                   	pop    edi
100ea719:	c7 86 0c 23 00 00 00 	mov    DWORD PTR [esi+0x230c],0x0
100ea720:	00 00 00 
100ea723:	5e                   	pop    esi
100ea724:	8b e5                	mov    esp,ebp
100ea726:	5d                   	pop    ebp
100ea727:	c3                   	ret
100ea728:	8b 86 e4 22 00 00    	mov    eax,DWORD PTR [esi+0x22e4]
100ea72e:	a8 02                	test   al,0x2
100ea730:	74 19                	je     0x100ea74b
100ea732:	83 e0 fd             	and    eax,0xfffffffd
100ea735:	c7 86 d4 24 00 00 c0 	mov    DWORD PTR [esi+0x24d4],0xc0
100ea73c:	00 00 00 
100ea73f:	5f                   	pop    edi
100ea740:	89 86 e4 22 00 00    	mov    DWORD PTR [esi+0x22e4],eax
100ea746:	5e                   	pop    esi
100ea747:	8b e5                	mov    esp,ebp
100ea749:	5d                   	pop    ebp
100ea74a:	c3                   	ret
100ea74b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea74e:	8b 80 a0 01 00 00    	mov    eax,DWORD PTR [eax+0x1a0]
100ea754:	85 c0                	test   eax,eax
100ea756:	75 0e                	jne    0x100ea766
100ea758:	50                   	push   eax
100ea759:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100ea75f:	83 c4 04             	add    esp,0x4
100ea762:	85 c0                	test   eax,eax
100ea764:	74 6d                	je     0x100ea7d3
100ea766:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100ea769:	85 ff                	test   edi,edi
100ea76b:	74 66                	je     0x100ea7d3
100ea76d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea770:	f6 80 84 01 00 00 02 	test   BYTE PTR [eax+0x184],0x2
100ea777:	75 5a                	jne    0x100ea7d3
100ea779:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
100ea780:	02 00 00 
100ea783:	74 4e                	je     0x100ea7d3
100ea785:	8b 07                	mov    eax,DWORD PTR [edi]
100ea787:	8b cf                	mov    ecx,edi
100ea789:	ff 50 40             	call   DWORD PTR [eax+0x40]
100ea78c:	a8 40                	test   al,0x40
100ea78e:	74 43                	je     0x100ea7d3
100ea790:	8b 07                	mov    eax,DWORD PTR [edi]
100ea792:	8b cf                	mov    ecx,edi
100ea794:	ff 76 04             	push   DWORD PTR [esi+0x4]
100ea797:	ff 90 b4 00 00 00    	call   DWORD PTR [eax+0xb4]
100ea79d:	85 c0                	test   eax,eax
100ea79f:	74 32                	je     0x100ea7d3
100ea7a1:	83 8e e4 22 00 00 02 	or     DWORD PTR [esi+0x22e4],0x2
100ea7a8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ea7ab:	ff b0 88 01 00 00    	push   DWORD PTR [eax+0x188]
100ea7b1:	f3 0f 2c 80 fc 01 00 	cvttss2si eax,DWORD PTR [eax+0x1fc]
100ea7b8:	00 
100ea7b9:	50                   	push   eax
100ea7ba:	e8 81 c2 00 00       	call   0x100f6a40
100ea7bf:	83 c4 08             	add    esp,0x8
100ea7c2:	0d c0 00 00 00       	or     eax,0xc0
100ea7c7:	89 86 d4 24 00 00    	mov    DWORD PTR [esi+0x24d4],eax
100ea7cd:	5f                   	pop    edi
100ea7ce:	5e                   	pop    esi
100ea7cf:	8b e5                	mov    esp,ebp
100ea7d1:	5d                   	pop    ebp
100ea7d2:	c3                   	ret
100ea7d3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea7d6:	f3 0f 10 05 3c ef 1b 	movss  xmm0,DWORD PTR ds:0x101bef3c
100ea7dd:	10 
100ea7de:	83 c0 74             	add    eax,0x74
100ea7e1:	53                   	push   ebx
100ea7e2:	33 db                	xor    ebx,ebx
100ea7e4:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
100ea7e9:	50                   	push   eax
100ea7ea:	89 5d f8             	mov    DWORD PTR [ebp-0x8],ebx
100ea7ed:	e8 2e eb 02 00       	call   0x10119320
100ea7f2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ea7f5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ea7fa:	f3 0f 10 15 14 1f 1a 	movss  xmm2,DWORD PTR ds:0x101a1f14
100ea801:	10 
100ea802:	f3 0f 10 89 78 01 00 	movss  xmm1,DWORD PTR [ecx+0x178]
100ea809:	00 
100ea80a:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100ea80f:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
100ea814:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100ea819:	f3 0f 10 a9 7c 01 00 	movss  xmm5,DWORD PTR [ecx+0x17c]
100ea820:	00 
100ea821:	f3 0f 10 59 0c       	movss  xmm3,DWORD PTR [ecx+0xc]
100ea826:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100ea82d:	00 
100ea82e:	f3 0f 58 eb          	addss  xmm5,xmm3
100ea832:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
100ea837:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100ea83c:	f3 0f 58 f4          	addss  xmm6,xmm4
100ea840:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100ea845:	8d 85 48 ff ff ff    	lea    eax,[ebp-0xb8]
100ea84b:	f3 0f 59 c2          	mulss  xmm0,xmm2
100ea84f:	50                   	push   eax
100ea850:	f3 0f 59 fa          	mulss  xmm7,xmm2
100ea854:	8d 45 d0             	lea    eax,[ebp-0x30]
100ea857:	f3 0f 58 c8          	addss  xmm1,xmm0
100ea85b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100ea860:	f3 0f 59 c2          	mulss  xmm0,xmm2
100ea864:	f3 0f 58 ef          	addss  xmm5,xmm7
100ea868:	f3 0f 58 f0          	addss  xmm6,xmm0
100ea86c:	f3 0f 11 4d d0       	movss  DWORD PTR [ebp-0x30],xmm1
100ea871:	f3 0f 11 6d d4       	movss  DWORD PTR [ebp-0x2c],xmm5
100ea876:	f3 0f 11 75 d8       	movss  DWORD PTR [ebp-0x28],xmm6
100ea87b:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100ea882:	00 
100ea883:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100ea88a:	00 
100ea88b:	f3 0f 10 81 78 01 00 	movss  xmm0,DWORD PTR [ecx+0x178]
100ea892:	00 
100ea893:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100ea898:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100ea89d:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100ea8a2:	f3 0f 11 55 c8       	movss  DWORD PTR [ebp-0x38],xmm2
100ea8a7:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
100ea8ac:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
100ea8b1:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ea8b7:	53                   	push   ebx
100ea8b8:	50                   	push   eax
100ea8b9:	8d 45 c4             	lea    eax,[ebp-0x3c]
100ea8bc:	50                   	push   eax
100ea8bd:	e8 3e ff 02 00       	call   0x1011a800
100ea8c2:	8b bd 78 ff ff ff    	mov    edi,DWORD PTR [ebp-0x88]
100ea8c8:	83 c4 18             	add    esp,0x18
100ea8cb:	85 ff                	test   edi,edi
100ea8cd:	74 16                	je     0x100ea8e5
100ea8cf:	8b 7f 7c             	mov    edi,DWORD PTR [edi+0x7c]
100ea8d2:	85 ff                	test   edi,edi
100ea8d4:	74 0f                	je     0x100ea8e5
100ea8d6:	8b 07                	mov    eax,DWORD PTR [edi]
100ea8d8:	8b cf                	mov    ecx,edi
100ea8da:	ff 50 40             	call   DWORD PTR [eax+0x40]
100ea8dd:	a8 38                	test   al,0x38
100ea8df:	0f 85 eb 03 00 00    	jne    0x100eacd0
100ea8e5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea8e8:	51                   	push   ecx
100ea8e9:	83 c0 08             	add    eax,0x8
100ea8ec:	c7 04 24 00 00 a0 42 	mov    DWORD PTR [esp],0x42a00000
100ea8f3:	50                   	push   eax
100ea8f4:	6a 00                	push   0x0
100ea8f6:	e8 b5 dd 02 00       	call   0x101186b0
100ea8fb:	8b f8                	mov    edi,eax
100ea8fd:	83 c4 0c             	add    esp,0xc
100ea900:	85 ff                	test   edi,edi
100ea902:	0f 84 c0 02 00 00    	je     0x100eabc8
100ea908:	8b 17                	mov    edx,DWORD PTR [edi]
100ea90a:	8b cf                	mov    ecx,edi
100ea90c:	ff 52 40             	call   DWORD PTR [edx+0x40]
100ea90f:	3b fe                	cmp    edi,esi
100ea911:	0f 84 8f 02 00 00    	je     0x100eaba6
100ea917:	a8 38                	test   al,0x38
100ea919:	0f 84 87 02 00 00    	je     0x100eaba6
100ea91f:	a9 00 01 00 00       	test   eax,0x100
100ea924:	0f 85 7c 02 00 00    	jne    0x100eaba6
100ea92a:	8b 07                	mov    eax,DWORD PTR [edi]
100ea92c:	8b cf                	mov    ecx,edi
100ea92e:	ff 50 78             	call   DWORD PTR [eax+0x78]
100ea931:	8b d8                	mov    ebx,eax
100ea933:	85 db                	test   ebx,ebx
100ea935:	0f 84 fc 00 00 00    	je     0x100eaa37
100ea93b:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100ea93e:	8d 45 d0             	lea    eax,[ebp-0x30]
100ea941:	50                   	push   eax
100ea942:	8d 45 c4             	lea    eax,[ebp-0x3c]
100ea945:	50                   	push   eax
100ea946:	ff b1 2c 01 00 00    	push   DWORD PTR [ecx+0x12c]
100ea94c:	8b cb                	mov    ecx,ebx
100ea94e:	e8 dd 3d f2 ff       	call   0x1000e730
100ea953:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ea956:	f3 0f 10 5d c4       	movss  xmm3,DWORD PTR [ebp-0x3c]
100ea95b:	f3 0f 58 5d d0       	addss  xmm3,DWORD PTR [ebp-0x30]
100ea960:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100ea967:	10 
100ea968:	f3 0f 10 81 80 01 00 	movss  xmm0,DWORD PTR [ecx+0x180]
100ea96f:	00 
100ea970:	f3 0f 10 6d c8       	movss  xmm5,DWORD PTR [ebp-0x38]
100ea975:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100ea978:	f3 0f 58 6d d4       	addss  xmm5,DWORD PTR [ebp-0x2c]
100ea97d:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100ea982:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100ea987:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
100ea98c:	f3 0f 10 b9 7c 01 00 	movss  xmm7,DWORD PTR [ecx+0x17c]
100ea993:	00 
100ea994:	f3 0f 10 71 0c       	movss  xmm6,DWORD PTR [ecx+0xc]
100ea999:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100ea99e:	f3 0f 58 f7          	addss  xmm6,xmm7
100ea9a2:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
100ea9a7:	f3 0f 58 45 d8       	addss  xmm0,DWORD PTR [ebp-0x28]
100ea9ac:	f3 0f 10 60 10       	movss  xmm4,DWORD PTR [eax+0x10]
100ea9b1:	f3 0f 59 d9          	mulss  xmm3,xmm1
100ea9b5:	f3 0f 59 e9          	mulss  xmm5,xmm1
100ea9b9:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ea9bd:	0f 28 cb             	movaps xmm1,xmm3
100ea9c0:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
100ea9c5:	8d 45 b8             	lea    eax,[ebp-0x48]
100ea9c8:	f3 0f 11 5d b8       	movss  DWORD PTR [ebp-0x48],xmm3
100ea9cd:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100ea9d2:	f3 0f 10 81 78 01 00 	movss  xmm0,DWORD PTR [ecx+0x178]
100ea9d9:	00 
100ea9da:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100ea9df:	50                   	push   eax
100ea9e0:	8d 45 ec             	lea    eax,[ebp-0x14]
100ea9e3:	f3 0f 11 6d bc       	movss  DWORD PTR [ebp-0x44],xmm5
100ea9e8:	50                   	push   eax
100ea9e9:	8d 45 98             	lea    eax,[ebp-0x68]
100ea9ec:	f3 0f 5c c8          	subss  xmm1,xmm0
100ea9f0:	0f 28 c5             	movaps xmm0,xmm5
100ea9f3:	f3 0f 58 c2          	addss  xmm0,xmm2
100ea9f7:	f3 0f 10 55 fc       	movss  xmm2,DWORD PTR [ebp-0x4]
100ea9fc:	50                   	push   eax
100ea9fd:	f3 0f 11 55 c0       	movss  DWORD PTR [ebp-0x40],xmm2
100eaa02:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100eaa07:	f3 0f 10 4d e8       	movss  xmm1,DWORD PTR [ebp-0x18]
100eaa0c:	f3 0f 5c c6          	subss  xmm0,xmm6
100eaa10:	f3 0f 58 4d e4       	addss  xmm1,DWORD PTR [ebp-0x1c]
100eaa15:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100eaa1a:	0f 28 c2             	movaps xmm0,xmm2
100eaa1d:	f3 0f 58 c4          	addss  xmm0,xmm4
100eaa21:	f3 0f 5c c1          	subss  xmm0,xmm1
100eaa25:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100eaa2a:	e8 c1 d3 02 00       	call   0x10117df0
100eaa2f:	83 c4 0c             	add    esp,0xc
100eaa32:	e9 ed 00 00 00       	jmp    0x100eab24
100eaa37:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100eaa3a:	ff 77 04             	push   DWORD PTR [edi+0x4]
100eaa3d:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
100eaa44:	00 
100eaa45:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100eaa4a:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100eaa4f:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100eaa54:	f3 0f 10 80 7c 01 00 	movss  xmm0,DWORD PTR [eax+0x17c]
100eaa5b:	00 
100eaa5c:	f3 0f 11 45 a8       	movss  DWORD PTR [ebp-0x58],xmm0
100eaa61:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100eaa66:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100eaa6b:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
100eaa72:	00 
100eaa73:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
100eaa78:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100eaa7d:	8d 45 8c             	lea    eax,[ebp-0x74]
100eaa80:	50                   	push   eax
100eaa81:	f3 0f 11 45 a4       	movss  DWORD PTR [ebp-0x5c],xmm0
100eaa86:	e8 95 79 f2 ff       	call   0x10012420
100eaa8b:	f3 0f 10 5d e4       	movss  xmm3,DWORD PTR [ebp-0x1c]
100eaa90:	f3 0f 58 5d e8       	addss  xmm3,DWORD PTR [ebp-0x18]
100eaa95:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100eaa99:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
100eaa9e:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
100eaaa3:	f3 0f 5c c3          	subss  xmm0,xmm3
100eaaa7:	f3 0f 10 1d d8 1d 1a 	movss  xmm3,DWORD PTR ds:0x101a1dd8
100eaaae:	10 
100eaaaf:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
100eaab4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100eaab9:	f3 0f 58 45 a8       	addss  xmm0,DWORD PTR [ebp-0x58]
100eaabe:	f3 0f 5c c8          	subss  xmm1,xmm0
100eaac2:	f3 0f 10 45 a4       	movss  xmm0,DWORD PTR [ebp-0x5c]
100eaac7:	f3 0f 58 45 e0       	addss  xmm0,DWORD PTR [ebp-0x20]
100eaacc:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
100eaad1:	f3 0f 5c d0          	subss  xmm2,xmm0
100eaad5:	f3 0f 11 55 f4       	movss  DWORD PTR [ebp-0xc],xmm2
100eaada:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100eaadd:	f3 0f 10 90 f8 00 00 	movss  xmm2,DWORD PTR [eax+0xf8]
100eaae4:	00 
100eaae5:	f3 0f 10 88 fc 00 00 	movss  xmm1,DWORD PTR [eax+0xfc]
100eaaec:	00 
100eaaed:	f3 0f 10 80 f4 00 00 	movss  xmm0,DWORD PTR [eax+0xf4]
100eaaf4:	00 
100eaaf5:	8d 45 ac             	lea    eax,[ebp-0x54]
100eaaf8:	50                   	push   eax
100eaaf9:	8d 45 ec             	lea    eax,[ebp-0x14]
100eaafc:	f3 0f 59 d3          	mulss  xmm2,xmm3
100eab00:	50                   	push   eax
100eab01:	f3 0f 59 cb          	mulss  xmm1,xmm3
100eab05:	8d 45 80             	lea    eax,[ebp-0x80]
100eab08:	50                   	push   eax
100eab09:	f3 0f 59 c3          	mulss  xmm0,xmm3
100eab0d:	f3 0f 11 55 b0       	movss  DWORD PTR [ebp-0x50],xmm2
100eab12:	f3 0f 11 4d b4       	movss  DWORD PTR [ebp-0x4c],xmm1
100eab17:	f3 0f 11 45 ac       	movss  DWORD PTR [ebp-0x54],xmm0
100eab1c:	e8 cf d2 02 00       	call   0x10117df0
100eab21:	83 c4 14             	add    esp,0x14
100eab24:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100eab28:	66 0f d6 45 ec       	movq   QWORD PTR [ebp-0x14],xmm0
100eab2d:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100eab30:	f3 0f 10 5d f0       	movss  xmm3,DWORD PTR [ebp-0x10]
100eab35:	f3 0f 10 55 ec       	movss  xmm2,DWORD PTR [ebp-0x14]
100eab3a:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
100eab3d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100eab42:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100eab47:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100eab4c:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100eab51:	f3 0f 59 c2          	mulss  xmm0,xmm2
100eab55:	f3 0f 59 cb          	mulss  xmm1,xmm3
100eab59:	f3 0f 58 c8          	addss  xmm1,xmm0
100eab5d:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100eab62:	f3 0f 59 c4          	mulss  xmm0,xmm4
100eab66:	f3 0f 58 c8          	addss  xmm1,xmm0
100eab6a:	0f 2f 4d dc          	comiss xmm1,DWORD PTR [ebp-0x24]
100eab6e:	77 27                	ja     0x100eab97
100eab70:	0f 2e 15 34 2f 22 10 	ucomiss xmm2,DWORD PTR ds:0x10222f34
100eab77:	9f                   	lahf
100eab78:	f6 c4 44             	test   ah,0x44
100eab7b:	7a 26                	jp     0x100eaba3
100eab7d:	0f 2e 1d 38 2f 22 10 	ucomiss xmm3,DWORD PTR ds:0x10222f38
100eab84:	9f                   	lahf
100eab85:	f6 c4 44             	test   ah,0x44
100eab88:	7a 19                	jp     0x100eaba3
100eab8a:	0f 2e 25 3c 2f 22 10 	ucomiss xmm4,DWORD PTR ds:0x10222f3c
100eab91:	9f                   	lahf
100eab92:	f6 c4 44             	test   ah,0x44
100eab95:	7a 0c                	jp     0x100eaba3
100eab97:	8b df                	mov    ebx,edi
100eab99:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
100eab9e:	89 5d f8             	mov    DWORD PTR [ebp-0x8],ebx
100eaba1:	eb 03                	jmp    0x100eaba6
100eaba3:	8b 5d f8             	mov    ebx,DWORD PTR [ebp-0x8]
100eaba6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100eaba9:	51                   	push   ecx
100eabaa:	83 c0 08             	add    eax,0x8
100eabad:	c7 04 24 00 00 a0 42 	mov    DWORD PTR [esp],0x42a00000
100eabb4:	50                   	push   eax
100eabb5:	57                   	push   edi
100eabb6:	e8 f5 da 02 00       	call   0x101186b0
100eabbb:	8b f8                	mov    edi,eax
100eabbd:	83 c4 0c             	add    esp,0xc
100eabc0:	85 ff                	test   edi,edi
100eabc2:	0f 85 40 fd ff ff    	jne    0x100ea908
100eabc8:	8b fb                	mov    edi,ebx
100eabca:	85 db                	test   ebx,ebx
100eabcc:	0f 85 fe 00 00 00    	jne    0x100eacd0
100eabd2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100eabd5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100eabda:	f3 0f 10 15 c4 fe 1a 	movss  xmm2,DWORD PTR ds:0x101afec4
100eabe1:	10 
100eabe2:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
100eabe7:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100eabec:	f3 0f 58 89 78 01 00 	addss  xmm1,DWORD PTR [ecx+0x178]
100eabf3:	00 
100eabf4:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100eabf9:	f3 0f 10 a9 7c 01 00 	movss  xmm5,DWORD PTR [ecx+0x17c]
100eac00:	00 
100eac01:	f3 0f 10 59 0c       	movss  xmm3,DWORD PTR [ecx+0xc]
100eac06:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100eac0d:	00 
100eac0e:	f3 0f 58 eb          	addss  xmm5,xmm3
100eac12:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
100eac17:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
100eac1c:	f3 0f 58 f4          	addss  xmm6,xmm4
100eac20:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100eac25:	8d 85 48 ff ff ff    	lea    eax,[ebp-0xb8]
100eac2b:	f3 0f 59 c2          	mulss  xmm0,xmm2
100eac2f:	50                   	push   eax
100eac30:	f3 0f 59 fa          	mulss  xmm7,xmm2
100eac34:	8d 45 ac             	lea    eax,[ebp-0x54]
100eac37:	f3 0f 58 c8          	addss  xmm1,xmm0
100eac3b:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100eac40:	f3 0f 59 c2          	mulss  xmm0,xmm2
100eac44:	f3 0f 58 ef          	addss  xmm5,xmm7
100eac48:	f3 0f 58 f0          	addss  xmm6,xmm0
100eac4c:	f3 0f 11 4d ac       	movss  DWORD PTR [ebp-0x54],xmm1
100eac51:	f3 0f 11 6d b0       	movss  DWORD PTR [ebp-0x50],xmm5
100eac56:	f3 0f 11 75 b4       	movss  DWORD PTR [ebp-0x4c],xmm6
100eac5b:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100eac62:	00 
100eac63:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100eac6a:	00 
100eac6b:	f3 0f 10 81 78 01 00 	movss  xmm0,DWORD PTR [ecx+0x178]
100eac72:	00 
100eac73:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100eac78:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100eac7d:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100eac82:	f3 0f 11 55 bc       	movss  DWORD PTR [ebp-0x44],xmm2
100eac87:	f3 0f 11 4d c0       	movss  DWORD PTR [ebp-0x40],xmm1
100eac8c:	f3 0f 11 45 b8       	movss  DWORD PTR [ebp-0x48],xmm0
100eac91:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100eac97:	53                   	push   ebx
100eac98:	50                   	push   eax
100eac99:	8d 45 b8             	lea    eax,[ebp-0x48]
100eac9c:	50                   	push   eax
100eac9d:	e8 5e fb 02 00       	call   0x1011a800
100eaca2:	8b bd 78 ff ff ff    	mov    edi,DWORD PTR [ebp-0x88]
100eaca8:	83 c4 14             	add    esp,0x14
100eacab:	85 ff                	test   edi,edi
100eacad:	0f 84 b1 00 00 00    	je     0x100ead64
100eacb3:	8b 7f 7c             	mov    edi,DWORD PTR [edi+0x7c]
100eacb6:	85 ff                	test   edi,edi
100eacb8:	0f 84 a6 00 00 00    	je     0x100ead64
100eacbe:	8b 07                	mov    eax,DWORD PTR [edi]
100eacc0:	8b cf                	mov    ecx,edi
100eacc2:	ff 50 40             	call   DWORD PTR [eax+0x40]
100eacc5:	a9 00 02 00 00       	test   eax,0x200
100eacca:	0f 84 94 00 00 00    	je     0x100ead64
100eacd0:	3b fe                	cmp    edi,esi
100eacd2:	0f 84 8c 00 00 00    	je     0x100ead64
100eacd8:	8b 07                	mov    eax,DWORD PTR [edi]
100eacda:	8b cf                	mov    ecx,edi
100eacdc:	ff 50 40             	call   DWORD PTR [eax+0x40]
100eacdf:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100eace2:	8b d8                	mov    ebx,eax
100eace4:	83 e3 10             	and    ebx,0x10
100eace7:	f6 81 84 01 00 00 20 	test   BYTE PTR [ecx+0x184],0x20
100eacee:	74 04                	je     0x100eacf4
100eacf0:	85 db                	test   ebx,ebx
100eacf2:	75 11                	jne    0x100ead05
100eacf4:	f6 86 b0 22 00 00 20 	test   BYTE PTR [esi+0x22b0],0x20
100eacfb:	74 19                	je     0x100ead16
100eacfd:	a8 28                	test   al,0x28
100eacff:	74 15                	je     0x100ead16
100ead01:	85 db                	test   ebx,ebx
100ead03:	74 07                	je     0x100ead0c
100ead05:	83 8e e4 22 00 00 10 	or     DWORD PTR [esi+0x22e4],0x10
100ead0c:	51                   	push   ecx
100ead0d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ead14:	eb 1c                	jmp    0x100ead32
100ead16:	f6 86 b4 22 00 00 20 	test   BYTE PTR [esi+0x22b4],0x20
100ead1d:	74 45                	je     0x100ead64
100ead1f:	8b 07                	mov    eax,DWORD PTR [edi]
100ead21:	8b cf                	mov    ecx,edi
100ead23:	ff 50 40             	call   DWORD PTR [eax+0x40]
100ead26:	a8 20                	test   al,0x20
100ead28:	74 3a                	je     0x100ead64
100ead2a:	51                   	push   ecx
100ead2b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ead32:	8b 07                	mov    eax,DWORD PTR [edi]
100ead34:	8b cf                	mov    ecx,edi
100ead36:	6a 02                	push   0x2
100ead38:	56                   	push   esi
100ead39:	56                   	push   esi
100ead3a:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100ead40:	85 db                	test   ebx,ebx
100ead42:	75 20                	jne    0x100ead64
100ead44:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ead49:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ead4d:	0f 5a c0             	cvtps2pd xmm0,xmm0
100ead50:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
100ead57:	10 
100ead58:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100ead5c:	f3 0f 11 86 10 06 00 	movss  DWORD PTR [esi+0x610],xmm0
100ead63:	00 
100ead64:	5b                   	pop    ebx
100ead65:	5f                   	pop    edi
100ead66:	5e                   	pop    esi
100ead67:	8b e5                	mov    esp,ebp
100ead69:	5d                   	pop    ebp
100ead6a:	c3                   	ret
