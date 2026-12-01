
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f88c0 <.text+0xf78c0>:
100f88c0:	55                   	push   ebp
100f88c1:	8b ec                	mov    ebp,esp
100f88c3:	57                   	push   edi
100f88c4:	8b f9                	mov    edi,ecx
100f88c6:	80 bf 01 05 00 00 00 	cmp    BYTE PTR [edi+0x501],0x0
100f88cd:	0f 85 a7 02 00 00    	jne    0x100f8b7a
100f88d3:	8d 8f a0 26 00 00    	lea    ecx,[edi+0x26a0]
100f88d9:	e8 a2 ee f1 ff       	call   0x10017780
100f88de:	85 c0                	test   eax,eax
100f88e0:	0f 85 94 02 00 00    	jne    0x100f8b7a
100f88e6:	38 87 e8 04 00 00    	cmp    BYTE PTR [edi+0x4e8],al
100f88ec:	0f 85 88 02 00 00    	jne    0x100f8b7a
100f88f2:	56                   	push   esi
100f88f3:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100f88f6:	85 f6                	test   esi,esi
100f88f8:	0f 84 7b 02 00 00    	je     0x100f8b79
100f88fe:	8b 06                	mov    eax,DWORD PTR [esi]
100f8900:	8b ce                	mov    ecx,esi
100f8902:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100f8908:	85 c0                	test   eax,eax
100f890a:	0f 84 69 02 00 00    	je     0x100f8b79
100f8910:	8b 07                	mov    eax,DWORD PTR [edi]
100f8912:	8b cf                	mov    ecx,edi
100f8914:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100f891a:	85 c0                	test   eax,eax
100f891c:	0f 85 57 02 00 00    	jne    0x100f8b79
100f8922:	8b 06                	mov    eax,DWORD PTR [esi]
100f8924:	8b ce                	mov    ecx,esi
100f8926:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100f892c:	85 c0                	test   eax,eax
100f892e:	0f 84 45 02 00 00    	je     0x100f8b79
100f8934:	53                   	push   ebx
100f8935:	ff 76 04             	push   DWORD PTR [esi+0x4]
100f8938:	e8 a3 9c f1 ff       	call   0x100125e0
100f893d:	8b d8                	mov    ebx,eax
100f893f:	83 c4 04             	add    esp,0x4
100f8942:	85 db                	test   ebx,ebx
100f8944:	0f 84 2e 02 00 00    	je     0x100f8b78
100f894a:	8d 8b 98 26 00 00    	lea    ecx,[ebx+0x2698]
100f8950:	e8 2b ee f1 ff       	call   0x10017780
100f8955:	85 c0                	test   eax,eax
100f8957:	0f 85 1b 02 00 00    	jne    0x100f8b78
100f895d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8960:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
100f8967:	02 00 00 
100f896a:	0f 84 08 02 00 00    	je     0x100f8b78
100f8970:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100f8973:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100f897a:	10 
100f897b:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100f8980:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100f8985:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100f8988:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f898b:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100f898e:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
100f8993:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
100f8998:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
100f899b:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
100f899e:	b9 44 cb 1d 10       	mov    ecx,0x101dcb44
100f89a3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f89a6:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100f89ab:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f89ae:	f3 0f 58 05 c0 13 1a 	addss  xmm0,DWORD PTR ds:0x101a13c0
100f89b5:	10 
100f89b6:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
100f89bb:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f89be:	c7 40 50 00 00 00 00 	mov    DWORD PTR [eax+0x50],0x0
100f89c5:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f89c8:	c7 40 74 00 00 00 00 	mov    DWORD PTR [eax+0x74],0x0
100f89cf:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f89d2:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100f89d9:	00 00 00 
100f89dc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f89df:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
100f89e6:	40 00 00 
100f89e9:	b8 54 cb 1d 10       	mov    eax,0x101dcb54
100f89ee:	0f 45 c1             	cmovne eax,ecx
100f89f1:	8b cf                	mov    ecx,edi
100f89f3:	50                   	push   eax
100f89f4:	e8 b7 5f f1 ff       	call   0x1000e9b0
100f89f9:	8b f0                	mov    esi,eax
100f89fb:	33 c0                	xor    eax,eax
100f89fd:	83 fe ff             	cmp    esi,0xffffffff
100f8a00:	0f 44 f0             	cmove  esi,eax
100f8a03:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8a06:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100f8a0c:	75 09                	jne    0x100f8a17
100f8a0e:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100f8a15:	75 0a                	jne    0x100f8a21
100f8a17:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100f8a1e:	00 00 00 
100f8a21:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f8a24:	56                   	push   esi
100f8a25:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100f8a2c:	00 00 00 
100f8a2f:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f8a32:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f8a38:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100f8a3e:	83 c4 04             	add    esp,0x4
100f8a41:	50                   	push   eax
100f8a42:	e8 49 69 f1 ff       	call   0x1000f390
100f8a47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f8a4c:	83 c4 08             	add    esp,0x8
100f8a4f:	d8 00                	fadd   DWORD PTR [eax]
100f8a51:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f8a54:	d9 9b f4 04 00 00    	fstp   DWORD PTR [ebx+0x4f4]
100f8a5a:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100f8a60:	74 1a                	je     0x100f8a7c
100f8a62:	89 b0 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],esi
100f8a68:	8b cb                	mov    ecx,ebx
100f8a6a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f8a6d:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100f8a74:	00 00 00 
100f8a77:	e8 64 5f f1 ff       	call   0x1000e9e0
100f8a7c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8a7f:	b9 60 cb 1d 10       	mov    ecx,0x101dcb60
100f8a84:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
100f8a8b:	40 00 00 
100f8a8e:	b8 f0 b1 1d 10       	mov    eax,0x101db1f0
100f8a93:	0f 45 c1             	cmovne eax,ecx
100f8a96:	8b cf                	mov    ecx,edi
100f8a98:	50                   	push   eax
100f8a99:	e8 12 5f f1 ff       	call   0x1000e9b0
100f8a9e:	8b f0                	mov    esi,eax
100f8aa0:	33 c0                	xor    eax,eax
100f8aa2:	83 fe ff             	cmp    esi,0xffffffff
100f8aa5:	0f 44 f0             	cmove  esi,eax
100f8aa8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8aab:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100f8ab1:	75 09                	jne    0x100f8abc
100f8ab3:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100f8aba:	75 0d                	jne    0x100f8ac9
100f8abc:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100f8ac3:	00 00 00 
100f8ac6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8ac9:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100f8ad0:	00 00 00 
100f8ad3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8ad6:	56                   	push   esi
100f8ad7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f8add:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100f8ae3:	83 c4 04             	add    esp,0x4
100f8ae6:	50                   	push   eax
100f8ae7:	e8 a4 68 f1 ff       	call   0x1000f390
100f8aec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f8af1:	83 c4 08             	add    esp,0x8
100f8af4:	d8 00                	fadd   DWORD PTR [eax]
100f8af6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8af9:	d9 9f f4 04 00 00    	fstp   DWORD PTR [edi+0x4f4]
100f8aff:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100f8b05:	74 1a                	je     0x100f8b21
100f8b07:	89 b0 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],esi
100f8b0d:	8b cf                	mov    ecx,edi
100f8b0f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8b12:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100f8b19:	00 00 00 
100f8b1c:	e8 bf 5e f1 ff       	call   0x1000e9e0
100f8b21:	68 a0 b6 1c 10       	push   0x101cb6a0
100f8b26:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100f8b2c:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100f8b2f:	f3 0f 2c 75 08       	cvttss2si esi,DWORD PTR [ebp+0x8]
100f8b34:	83 c4 04             	add    esp,0x4
100f8b37:	8d 8b 98 26 00 00    	lea    ecx,[ebx+0x2698]
100f8b3d:	b8 05 00 00 00       	mov    eax,0x5
100f8b42:	57                   	push   edi
100f8b43:	85 f6                	test   esi,esi
100f8b45:	0f 4e f0             	cmovle esi,eax
100f8b48:	e8 f3 eb f1 ff       	call   0x10017740
100f8b4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f8b52:	8d 8f a0 26 00 00    	lea    ecx,[edi+0x26a0]
100f8b58:	66 0f 6e c6          	movd   xmm0,esi
100f8b5c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100f8b5f:	53                   	push   ebx
100f8b60:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100f8b64:	f3 0f 11 83 ac 26 00 	movss  DWORD PTR [ebx+0x26ac],xmm0
100f8b6b:	00 
100f8b6c:	e8 cf eb f1 ff       	call   0x10017740
100f8b71:	8b cb                	mov    ecx,ebx
100f8b73:	e8 28 dd ff ff       	call   0x100f68a0
100f8b78:	5b                   	pop    ebx
100f8b79:	5e                   	pop    esi
100f8b7a:	5f                   	pop    edi
100f8b7b:	5d                   	pop    ebp
100f8b7c:	c2 10 00             	ret    0x10
