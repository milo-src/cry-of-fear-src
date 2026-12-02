
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061860 <.text+0x60860>:
10061860:	55                   	push   ebp
10061861:	8b ec                	mov    ebp,esp
10061863:	83 e4 f8             	and    esp,0xfffffff8
10061866:	83 ec 34             	sub    esp,0x34
10061869:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1006186c:	53                   	push   ebx
1006186d:	56                   	push   esi
1006186e:	8b f1                	mov    esi,ecx
10061870:	89 74 24 0c          	mov    DWORD PTR [esp+0xc],esi
10061874:	57                   	push   edi
10061875:	85 c0                	test   eax,eax
10061877:	0f 84 5e 03 00 00    	je     0x10061bdb
1006187d:	ff 70 04             	push   DWORD PTR [eax+0x4]
10061880:	e8 5b 0d fb ff       	call   0x100125e0
10061885:	8b f8                	mov    edi,eax
10061887:	83 c4 04             	add    esp,0x4
1006188a:	85 ff                	test   edi,edi
1006188c:	0f 84 49 03 00 00    	je     0x10061bdb
10061892:	8b 17                	mov    edx,DWORD PTR [edi]
10061894:	8b cf                	mov    ecx,edi
10061896:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1006189c:	85 c0                	test   eax,eax
1006189e:	0f 84 37 03 00 00    	je     0x10061bdb
100618a4:	8b 07                	mov    eax,DWORD PTR [edi]
100618a6:	8b cf                	mov    ecx,edi
100618a8:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100618ae:	85 c0                	test   eax,eax
100618b0:	0f 84 25 03 00 00    	je     0x10061bdb
100618b6:	8b 8e 14 01 00 00    	mov    ecx,DWORD PTR [esi+0x114]
100618bc:	8d 9e 14 01 00 00    	lea    ebx,[esi+0x114]
100618c2:	32 c0                	xor    al,al
100618c4:	85 c9                	test   ecx,ecx
100618c6:	74 0d                	je     0x100618d5
100618c8:	3b cf                	cmp    ecx,edi
100618ca:	0f b6 c0             	movzx  eax,al
100618cd:	ba 01 00 00 00       	mov    edx,0x1
100618d2:	0f 44 c2             	cmove  eax,edx
100618d5:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
100618db:	85 c9                	test   ecx,ecx
100618dd:	74 08                	je     0x100618e7
100618df:	3b cf                	cmp    ecx,edi
100618e1:	0f 84 f4 02 00 00    	je     0x10061bdb
100618e7:	84 c0                	test   al,al
100618e9:	0f 85 ec 02 00 00    	jne    0x10061bdb
100618ef:	8b 44 24 10          	mov    eax,DWORD PTR [esp+0x10]
100618f3:	be 01 00 00 00       	mov    esi,0x1
100618f8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100618fb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10061900:	83 c0 50             	add    eax,0x50
10061903:	50                   	push   eax
10061904:	e8 17 7a 0b 00       	call   0x10119320
10061909:	8b 4c 24 14          	mov    ecx,DWORD PTR [esp+0x14]
1006190d:	83 c4 04             	add    esp,0x4
10061910:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061915:	66 0f 6e 89 04 01 00 	movd   xmm1,DWORD PTR [ecx+0x104]
1006191c:	00 
1006191d:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10061922:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10061925:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1006192a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006192d:	0f 5b c9             	cvtdq2ps xmm1,xmm1
10061930:	89 4c 24 24          	mov    DWORD PTR [esp+0x24],ecx
10061934:	f3 0f 10 58 08       	movss  xmm3,DWORD PTR [eax+0x8]
10061939:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
1006193f:	f3 0f 59 c1          	mulss  xmm0,xmm1
10061943:	f3 0f 11 54 24 1c    	movss  DWORD PTR [esp+0x1c],xmm2
10061949:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
1006194e:	f3 0f 5c d8          	subss  xmm3,xmm0
10061952:	0f 28 c2             	movaps xmm0,xmm2
10061955:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1006195a:	f3 0f 59 c1          	mulss  xmm0,xmm1
1006195e:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
10061964:	f3 0f 58 41 0c       	addss  xmm0,DWORD PTR [ecx+0xc]
10061969:	f3 0f 5c d0          	subss  xmm2,xmm0
1006196d:	0f 28 c3             	movaps xmm0,xmm3
10061970:	f3 0f 59 c3          	mulss  xmm0,xmm3
10061974:	0f 28 ca             	movaps xmm1,xmm2
10061977:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1006197d:	f3 0f 59 ca          	mulss  xmm1,xmm2
10061981:	f3 0f 58 c8          	addss  xmm1,xmm0
10061985:	0f 5a c1             	cvtps2pd xmm0,xmm1
10061988:	0f 57 c9             	xorps  xmm1,xmm1
1006198b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1006198f:	77 06                	ja     0x10061997
10061991:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10061995:	eb 05                	jmp    0x1006199c
10061997:	e8 f4 a4 10 00       	call   0x1016be90
1006199c:	0f 57 c9             	xorps  xmm1,xmm1
1006199f:	0f 57 db             	xorps  xmm3,xmm3
100619a2:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100619a6:	0f 2e cb             	ucomiss xmm1,xmm3
100619a9:	9f                   	lahf
100619aa:	f6 c4 44             	test   ah,0x44
100619ad:	7a 08                	jp     0x100619b7
100619af:	0f 57 c9             	xorps  xmm1,xmm1
100619b2:	0f 57 d2             	xorps  xmm2,xmm2
100619b5:	eb 20                	jmp    0x100619d7
100619b7:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100619be:	10 
100619bf:	f3 0f 5e c1          	divss  xmm0,xmm1
100619c3:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100619c9:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [esp+0x18]
100619cf:	f3 0f 59 c8          	mulss  xmm1,xmm0
100619d3:	f3 0f 59 d0          	mulss  xmm2,xmm0
100619d7:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
100619dd:	f3 0f 59 c2          	mulss  xmm0,xmm2
100619e1:	f3 0f 10 54 24 20    	movss  xmm2,DWORD PTR [esp+0x20]
100619e7:	f3 0f 59 d1          	mulss  xmm2,xmm1
100619eb:	f3 0f 58 c2          	addss  xmm0,xmm2
100619ef:	0f 2f c3             	comiss xmm0,xmm3
100619f2:	72 23                	jb     0x10061a17
100619f4:	83 3b 00             	cmp    DWORD PTR [ebx],0x0
100619f7:	75 1e                	jne    0x10061a17
100619f9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100619fc:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
10061a02:	25 00 42 00 00       	and    eax,0x4200
10061a07:	3d 00 02 00 00       	cmp    eax,0x200
10061a0c:	75 09                	jne    0x10061a17
10061a0e:	f6 87 e4 22 00 00 08 	test   BYTE PTR [edi+0x22e4],0x8
10061a15:	74 16                	je     0x10061a2d
10061a17:	46                   	inc    esi
10061a18:	83 c3 04             	add    ebx,0x4
10061a1b:	83 fe 02             	cmp    esi,0x2
10061a1e:	0f 8f b7 01 00 00    	jg     0x10061bdb
10061a24:	8b 44 24 24          	mov    eax,DWORD PTR [esp+0x24]
10061a28:	e9 d3 fe ff ff       	jmp    0x10061900
10061a2d:	8b 5c 24 10          	mov    ebx,DWORD PTR [esp+0x10]
10061a31:	89 bc b3 10 01 00 00 	mov    DWORD PTR [ebx+esi*4+0x110],edi
10061a38:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061a3d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10061a40:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10061a46:	03 81 d4 01 00 00    	add    eax,DWORD PTR [ecx+0x1d4]
10061a4c:	50                   	push   eax
10061a4d:	68 68 61 1b 10       	push   0x101b6168
10061a52:	6a 01                	push   0x1
10061a54:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10061a5a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10061a5d:	83 c4 0c             	add    esp,0xc
10061a60:	80 bb 00 01 00 00 00 	cmp    BYTE PTR [ebx+0x100],0x0
10061a67:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10061a6c:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
10061a72:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10061a77:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
10061a7d:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10061a82:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10061a88:	74 30                	je     0x10061aba
10061a8a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10061a8d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10061a92:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
10061a98:	83 fe 01             	cmp    esi,0x1
10061a9b:	75 0a                	jne    0x10061aa7
10061a9d:	f3 0f 5c 05 30 16 1b 	subss  xmm0,DWORD PTR ds:0x101b1630
10061aa4:	10 
10061aa5:	eb 0d                	jmp    0x10061ab4
10061aa7:	83 fe 02             	cmp    esi,0x2
10061aaa:	75 0e                	jne    0x10061aba
10061aac:	f3 0f 58 05 30 16 1b 	addss  xmm0,DWORD PTR ds:0x101b1630
10061ab3:	10 
10061ab4:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
10061aba:	80 bb 01 01 00 00 00 	cmp    BYTE PTR [ebx+0x101],0x0
10061ac1:	74 30                	je     0x10061af3
10061ac3:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10061ac6:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10061acb:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
10061ad1:	83 fe 01             	cmp    esi,0x1
10061ad4:	75 0a                	jne    0x10061ae0
10061ad6:	f3 0f 5c 05 e4 1e 1a 	subss  xmm0,DWORD PTR ds:0x101a1ee4
10061add:	10 
10061ade:	eb 0d                	jmp    0x10061aed
10061ae0:	83 fe 02             	cmp    esi,0x2
10061ae3:	75 0e                	jne    0x10061af3
10061ae5:	f3 0f 58 05 e4 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ee4
10061aec:	10 
10061aed:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
10061af3:	8d 44 24 28          	lea    eax,[esp+0x28]
10061af7:	50                   	push   eax
10061af8:	57                   	push   edi
10061af9:	e8 e2 84 0b 00       	call   0x10119fe0
10061afe:	8b 84 b3 10 01 00 00 	mov    eax,DWORD PTR [ebx+esi*4+0x110]
10061b05:	83 c4 04             	add    esp,0x4
10061b08:	f3 0f 10 0d ec 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1eec
10061b0f:	10 
10061b10:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10061b13:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
10061b1a:	6a 01                	push   0x1
10061b1c:	c7 40 50 00 00 00 00 	mov    DWORD PTR [eax+0x50],0x0
10061b23:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10061b26:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10061b2b:	8b 84 b3 10 01 00 00 	mov    eax,DWORD PTR [ebx+esi*4+0x110]
10061b32:	f3 0f 58 05 c4 13 1a 	addss  xmm0,DWORD PTR ds:0x101a13c4
10061b39:	10 
10061b3a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10061b3d:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
10061b42:	8b 84 b3 10 01 00 00 	mov    eax,DWORD PTR [ebx+esi*4+0x110]
10061b49:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10061b4c:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
10061b53:	00 00 00 
10061b56:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10061b5b:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10061b60:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
10061b65:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10061b6a:	8b 84 b3 10 01 00 00 	mov    eax,DWORD PTR [ebx+esi*4+0x110]
10061b71:	f3 0f 59 d9          	mulss  xmm3,xmm1
10061b75:	f3 0f 59 d1          	mulss  xmm2,xmm1
10061b79:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10061b7c:	f3 0f 59 c1          	mulss  xmm0,xmm1
10061b80:	0f 14 da             	unpcklps xmm3,xmm2
10061b83:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
10061b88:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
10061b8e:	8b 44 24 44          	mov    eax,DWORD PTR [esp+0x44]
10061b92:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10061b95:	8b 8c b3 10 01 00 00 	mov    ecx,DWORD PTR [ebx+esi*4+0x110]
10061b9c:	e8 9f 75 09 00       	call   0x100f9140
10061ba1:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10061ba4:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10061bab:	10 
10061bac:	6a 01                	push   0x1
10061bae:	68 40 61 1b 10       	push   0x101b6140
10061bb3:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10061bb8:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10061bbd:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10061bc0:	8b cf                	mov    ecx,edi
10061bc2:	e8 79 86 08 00       	call   0x100ea240
10061bc7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10061bca:	8b cf                	mov    ecx,edi
10061bcc:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x42480000
10061bd3:	00 48 42 
10061bd6:	e8 c5 4c 09 00       	call   0x100f68a0
10061bdb:	5f                   	pop    edi
10061bdc:	5e                   	pop    esi
10061bdd:	5b                   	pop    ebx
10061bde:	8b e5                	mov    esp,ebp
10061be0:	5d                   	pop    ebp
10061be1:	c2 10 00             	ret    0x10
