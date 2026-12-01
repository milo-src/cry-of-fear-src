
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008b7a0 <.text+0x8a7a0>:
1008b7a0:	55                   	push   ebp
1008b7a1:	8b ec                	mov    ebp,esp
1008b7a3:	83 ec 58             	sub    esp,0x58
1008b7a6:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
1008b7ad:	0f 84 03 03 00 00    	je     0x1008bab6
1008b7b3:	53                   	push   ebx
1008b7b4:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
1008b7b7:	85 db                	test   ebx,ebx
1008b7b9:	0f 8e f6 02 00 00    	jle    0x1008bab5
1008b7bf:	56                   	push   esi
1008b7c0:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008b7c3:	57                   	push   edi
1008b7c4:	6a 00                	push   0x0
1008b7c6:	e8 15 f1 f9 ff       	call   0x1002a8e0
1008b7cb:	83 c4 04             	add    esp,0x4
1008b7ce:	8b f8                	mov    edi,eax
1008b7d0:	8b cf                	mov    ecx,edi
1008b7d2:	68 40 ec 1b 10       	push   0x101bec40
1008b7d7:	e8 a4 f4 ff ff       	call   0x1008ac80
1008b7dc:	6a 02                	push   0x2
1008b7de:	6a 00                	push   0x0
1008b7e0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1008b7e6:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b7e9:	83 c4 08             	add    esp,0x8
1008b7ec:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1008b7f2:	85 f6                	test   esi,esi
1008b7f4:	0f 84 a9 02 00 00    	je     0x1008baa3
1008b7fa:	83 ec 08             	sub    esp,0x8
1008b7fd:	c7 44 24 04 00 00 40 	mov    DWORD PTR [esp+0x4],0x40400000
1008b804:	40 
1008b805:	c7 04 24 00 00 40 c0 	mov    DWORD PTR [esp],0xc0400000
1008b80c:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b812:	d8 45 0c             	fadd   DWORD PTR [ebp+0xc]
1008b815:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b818:	c7 44 24 04 00 00 40 	mov    DWORD PTR [esp+0x4],0x40400000
1008b81f:	40 
1008b820:	c7 04 24 00 00 40 c0 	mov    DWORD PTR [esp],0xc0400000
1008b827:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b82a:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008b82f:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1008b834:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b83a:	d8 45 10             	fadd   DWORD PTR [ebp+0x10]
1008b83d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b840:	c7 44 24 04 00 00 40 	mov    DWORD PTR [esp+0x4],0x40400000
1008b847:	40 
1008b848:	c7 04 24 00 00 40 c0 	mov    DWORD PTR [esp],0xc0400000
1008b84f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b852:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008b857:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1008b85c:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b862:	d8 45 14             	fadd   DWORD PTR [ebp+0x14]
1008b865:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b868:	c7 44 24 04 9a 99 19 	mov    DWORD PTR [esp+0x4],0x3e19999a
1008b86f:	3e 
1008b870:	c7 04 24 9a 99 19 be 	mov    DWORD PTR [esp],0xbe19999a
1008b877:	f3 0f 10 1d d0 13 1a 	movss  xmm3,DWORD PTR ds:0x101a13d0
1008b87e:	10 
1008b87f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b882:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008b887:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1008b88c:	f3 0f 10 15 28 2f 22 	movss  xmm2,DWORD PTR ds:0x10222f28
1008b893:	10 
1008b894:	f3 0f 10 0d 2c 2f 22 	movss  xmm1,DWORD PTR ds:0x10222f2c
1008b89b:	10 
1008b89c:	f3 0f 10 05 30 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f30
1008b8a3:	10 
1008b8a4:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b8a7:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008b8ab:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008b8af:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b8b3:	0f 14 d1             	unpcklps xmm2,xmm1
1008b8b6:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008b8bb:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
1008b8c0:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
1008b8c3:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b8c6:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b8c9:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b8cf:	d8 46 20             	fadd   DWORD PTR [esi+0x20]
1008b8d2:	c7 44 24 04 9a 99 19 	mov    DWORD PTR [esp+0x4],0x3e19999a
1008b8d9:	3e 
1008b8da:	c7 04 24 9a 99 19 be 	mov    DWORD PTR [esp],0xbe19999a
1008b8e1:	d9 5e 20             	fstp   DWORD PTR [esi+0x20]
1008b8e4:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b8e7:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b8ed:	d8 46 24             	fadd   DWORD PTR [esi+0x24]
1008b8f0:	c7 44 24 04 9a 99 19 	mov    DWORD PTR [esp+0x4],0x3e19999a
1008b8f7:	3e 
1008b8f8:	c7 04 24 9a 99 19 be 	mov    DWORD PTR [esp],0xbe19999a
1008b8ff:	d9 5e 24             	fstp   DWORD PTR [esi+0x24]
1008b902:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b905:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b90b:	d8 46 28             	fadd   DWORD PTR [esi+0x28]
1008b90e:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x43c80000
1008b915:	43 
1008b916:	c7 04 24 00 00 7a 43 	mov    DWORD PTR [esp],0x437a0000
1008b91d:	f3 0f 10 1d 40 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f40
1008b924:	10 
1008b925:	d9 5e 28             	fstp   DWORD PTR [esi+0x28]
1008b928:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b92b:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008b930:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008b935:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b93a:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008b93e:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008b942:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b946:	0f 14 d1             	unpcklps xmm2,xmm1
1008b949:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008b94e:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
1008b953:	8b 45 d4             	mov    eax,DWORD PTR [ebp-0x2c]
1008b956:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b959:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b95f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b962:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x43c80000
1008b969:	43 
1008b96a:	c7 04 24 00 00 7a 43 	mov    DWORD PTR [esp],0x437a0000
1008b971:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
1008b974:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b97a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b97d:	83 c4 08             	add    esp,0x8
1008b980:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008b983:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
1008b986:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
1008b98c:	85 c0                	test   eax,eax
1008b98e:	75 12                	jne    0x1008b9a2
1008b990:	50                   	push   eax
1008b991:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1008b997:	83 c4 04             	add    esp,0x4
1008b99a:	85 c0                	test   eax,eax
1008b99c:	75 04                	jne    0x1008b9a2
1008b99e:	33 c9                	xor    ecx,ecx
1008b9a0:	eb 03                	jmp    0x1008b9a5
1008b9a2:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1008b9a5:	8b 01                	mov    eax,DWORD PTR [ecx]
1008b9a7:	ff 50 70             	call   DWORD PTR [eax+0x70]
1008b9aa:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b9ad:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1008b9b3:	f3 0f 10 86 64 01 00 	movss  xmm0,DWORD PTR [esi+0x164]
1008b9ba:	00 
1008b9bb:	0f 2f 05 2c c8 1a 10 	comiss xmm0,DWORD PTR ds:0x101ac82c
1008b9c2:	76 1b                	jbe    0x1008b9df
1008b9c4:	f3 0f 10 1d 3c ef 1b 	movss  xmm3,DWORD PTR ds:0x101bef3c
1008b9cb:	10 
1008b9cc:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b9d1:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b9d5:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
1008b9da:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
1008b9dd:	eb 42                	jmp    0x1008ba21
1008b9df:	0f 2f 05 6c ef 1b 10 	comiss xmm0,DWORD PTR ds:0x101bef6c
1008b9e6:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b9eb:	76 20                	jbe    0x1008ba0d
1008b9ed:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008b9f2:	f3 0f 58 c0          	addss  xmm0,xmm0
1008b9f6:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008b9fb:	f3 0f 58 d2          	addss  xmm2,xmm2
1008b9ff:	f3 0f 58 c9          	addss  xmm1,xmm1
1008ba03:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
1008ba08:	8b 45 bc             	mov    eax,DWORD PTR [ebp-0x44]
1008ba0b:	eb 26                	jmp    0x1008ba33
1008ba0d:	f3 0f 10 1d b8 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1eb8
1008ba14:	10 
1008ba15:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008ba19:	f3 0f 11 45 b0       	movss  DWORD PTR [ebp-0x50],xmm0
1008ba1e:	8b 45 b0             	mov    eax,DWORD PTR [ebp-0x50]
1008ba21:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008ba26:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008ba2b:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008ba2f:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008ba33:	0f 14 d1             	unpcklps xmm2,xmm1
1008ba36:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008ba3b:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008ba3e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008ba41:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1008ba48:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1008ba4f:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1008ba56:	c7 80 08 01 00 00 06 	mov    DWORD PTR [eax+0x108],0x6
1008ba5d:	00 00 00 
1008ba60:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008ba63:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
1008ba6a:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
1008ba71:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1008ba78:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
1008ba7f:	00 00 00 
1008ba82:	8d 45 f0             	lea    eax,[ebp-0x10]
1008ba85:	50                   	push   eax
1008ba86:	8d 45 e4             	lea    eax,[ebp-0x1c]
1008ba89:	50                   	push   eax
1008ba8a:	ff 77 04             	push   DWORD PTR [edi+0x4]
1008ba8d:	e8 9e e5 08 00       	call   0x1011a030
1008ba92:	83 c4 0c             	add    esp,0xc
1008ba95:	c7 47 7c c0 ba 08 10 	mov    DWORD PTR [edi+0x7c],0x1008bac0
1008ba9c:	c7 47 78 00 00 00 00 	mov    DWORD PTR [edi+0x78],0x0
1008baa3:	8b cf                	mov    ecx,edi
1008baa5:	e8 96 e9 ff ff       	call   0x1008a440
1008baaa:	83 eb 01             	sub    ebx,0x1
1008baad:	0f 85 11 fd ff ff    	jne    0x1008b7c4
1008bab3:	5f                   	pop    edi
1008bab4:	5e                   	pop    esi
1008bab5:	5b                   	pop    ebx
1008bab6:	8b e5                	mov    esp,ebp
1008bab8:	5d                   	pop    ebp
1008bab9:	c3                   	ret
