
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018870 <.text+0x17870>:
10018870:	55                   	push   ebp
10018871:	8b ec                	mov    ebp,esp
10018873:	53                   	push   ebx
10018874:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
10018877:	56                   	push   esi
10018878:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1001887b:	57                   	push   edi
1001887c:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1001887f:	81 be 98 01 00 00 80 	cmp    DWORD PTR [esi+0x198],0x80
10018886:	00 00 00 
10018889:	75 08                	jne    0x10018893
1001888b:	3b f3                	cmp    esi,ebx
1001888d:	0f 85 aa 00 00 00    	jne    0x1001893d
10018893:	83 be 34 01 00 00 00 	cmp    DWORD PTR [esi+0x134],0x0
1001889a:	0f 84 9d 00 00 00    	je     0x1001893d
100188a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100188a5:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100188ab:	03 86 38 01 00 00    	add    eax,DWORD PTR [esi+0x138]
100188b1:	0f 84 86 00 00 00    	je     0x1001893d
100188b7:	8b 86 28 02 00 00    	mov    eax,DWORD PTR [esi+0x228]
100188bd:	25 00 00 00 04       	and    eax,0x4000000
100188c2:	3b f3                	cmp    esi,ebx
100188c4:	74 2c                	je     0x100188f2
100188c6:	85 c0                	test   eax,eax
100188c8:	75 73                	jne    0x1001893d
100188ca:	8b 86 e0 01 00 00    	mov    eax,DWORD PTR [esi+0x1e0]
100188d0:	83 f8 46             	cmp    eax,0x46
100188d3:	74 1d                	je     0x100188f2
100188d5:	3d 89 00 00 00       	cmp    eax,0x89
100188da:	74 16                	je     0x100188f2
100188dc:	83 f8 55             	cmp    eax,0x55
100188df:	74 11                	je     0x100188f2
100188e1:	ff 75 20             	push   DWORD PTR [ebp+0x20]
100188e4:	56                   	push   esi
100188e5:	ff 15 40 31 22 10    	call   DWORD PTR ds:0x10223140
100188eb:	83 c4 08             	add    esp,0x8
100188ee:	85 c0                	test   eax,eax
100188f0:	74 4b                	je     0x1001893d
100188f2:	f7 86 28 02 00 00 00 	test   DWORD PTR [esi+0x228],0x100
100188f9:	01 00 00 
100188fc:	74 0e                	je     0x1001890c
100188fe:	f6 45 18 01          	test   BYTE PTR [ebp+0x18],0x1
10018902:	74 08                	je     0x1001890c
10018904:	39 9e 1c 02 00 00    	cmp    DWORD PTR [esi+0x21c],ebx
1001890a:	74 31                	je     0x1001893d
1001890c:	8b 83 c4 02 00 00    	mov    eax,DWORD PTR [ebx+0x2c4]
10018912:	85 c0                	test   eax,eax
10018914:	74 40                	je     0x10018956
10018916:	6a 00                	push   0x0
10018918:	50                   	push   eax
10018919:	e8 92 16 10 00       	call   0x10119fb0
1001891e:	8b 86 c4 02 00 00    	mov    eax,DWORD PTR [esi+0x2c4]
10018924:	83 c4 08             	add    esp,0x8
10018927:	85 c0                	test   eax,eax
10018929:	74 26                	je     0x10018951
1001892b:	8b 0d 58 10 23 10    	mov    ecx,DWORD PTR ds:0x10231058
10018931:	85 c9                	test   ecx,ecx
10018933:	75 0f                	jne    0x10018944
10018935:	85 83 c4 02 00 00    	test   DWORD PTR [ebx+0x2c4],eax
1001893b:	75 14                	jne    0x10018951
1001893d:	5f                   	pop    edi
1001893e:	5e                   	pop    esi
1001893f:	33 c0                	xor    eax,eax
10018941:	5b                   	pop    ebx
10018942:	5d                   	pop    ebp
10018943:	c3                   	ret
10018944:	83 f9 01             	cmp    ecx,0x1
10018947:	75 08                	jne    0x10018951
10018949:	85 83 c4 02 00 00    	test   DWORD PTR [ebx+0x2c4],eax
1001894f:	75 ec                	jne    0x1001893d
10018951:	e8 1a 1f 10 00       	call   0x1011a870
10018956:	68 4c 01 00 00       	push   0x14c
1001895b:	8d 47 08             	lea    eax,[edi+0x8]
1001895e:	6a 00                	push   0x0
10018960:	50                   	push   eax
10018961:	e8 2a 6b 12 00       	call   0x1013f490
10018966:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10018969:	83 c4 0c             	add    esp,0xc
1001896c:	89 47 04             	mov    DWORD PTR [edi+0x4],eax
1001896f:	b9 02 00 00 00       	mov    ecx,0x2
10018974:	f7 86 28 02 00 00 00 	test   DWORD PTR [esi+0x228],0x20000000
1001897b:	00 00 20 
1001897e:	b8 01 00 00 00       	mov    eax,0x1
10018983:	8b 5d 1c             	mov    ebx,DWORD PTR [ebp+0x1c]
10018986:	0f 45 c1             	cmovne eax,ecx
10018989:	89 07                	mov    DWORD PTR [edi],eax
1001898b:	f3 0f 10 86 b8 01 00 	movss  xmm0,DWORD PTR [esi+0x1b8]
10018992:	00 
10018993:	0f 5a c0             	cvtps2pd xmm0,xmm0
10018996:	f2 0f 59 05 c0 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1ec0
1001899d:	10 
1001899e:	f2 0f 2c c0          	cvttsd2si eax,xmm0
100189a2:	66 0f 6e c0          	movd   xmm0,eax
100189a6:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100189aa:	f2 0f 5e 05 c0 1e 1a 	divsd  xmm0,QWORD PTR ds:0x101a1ec0
100189b1:	10 
100189b2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100189b6:	f3 0f 11 47 5c       	movss  DWORD PTR [edi+0x5c],xmm0
100189bb:	f3 0f 7e 86 88 00 00 	movq   xmm0,QWORD PTR [esi+0x88]
100189c2:	00 
100189c3:	66 0f d6 47 10       	movq   QWORD PTR [edi+0x10],xmm0
100189c8:	8b 86 90 00 00 00    	mov    eax,DWORD PTR [esi+0x90]
100189ce:	89 47 18             	mov    DWORD PTR [edi+0x18],eax
100189d1:	f3 0f 7e 86 d0 00 00 	movq   xmm0,QWORD PTR [esi+0xd0]
100189d8:	00 
100189d9:	66 0f d6 47 1c       	movq   QWORD PTR [edi+0x1c],xmm0
100189de:	8b 86 d8 00 00 00    	mov    eax,DWORD PTR [esi+0xd8]
100189e4:	89 47 24             	mov    DWORD PTR [edi+0x24],eax
100189e7:	f3 0f 7e 86 5c 01 00 	movq   xmm0,QWORD PTR [esi+0x15c]
100189ee:	00 
100189ef:	66 0f d6 47 7c       	movq   QWORD PTR [edi+0x7c],xmm0
100189f4:	8b 86 64 01 00 00    	mov    eax,DWORD PTR [esi+0x164]
100189fa:	89 87 84 00 00 00    	mov    DWORD PTR [edi+0x84],eax
10018a00:	f3 0f 7e 86 68 01 00 	movq   xmm0,QWORD PTR [esi+0x168]
10018a07:	00 
10018a08:	66 0f d6 87 88 00 00 	movq   QWORD PTR [edi+0x88],xmm0
10018a0f:	00 
10018a10:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10018a16:	89 87 90 00 00 00    	mov    DWORD PTR [edi+0x90],eax
10018a1c:	f3 0f 7e 86 0c 01 00 	movq   xmm0,QWORD PTR [esi+0x10c]
10018a23:	00 
10018a24:	66 0f d6 87 e4 00 00 	movq   QWORD PTR [edi+0xe4],xmm0
10018a2b:	00 
10018a2c:	8b 86 14 01 00 00    	mov    eax,DWORD PTR [esi+0x114]
10018a32:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
10018a38:	f3 0f 7e 86 00 01 00 	movq   xmm0,QWORD PTR [esi+0x100]
10018a3f:	00 
10018a40:	66 0f d6 87 f0 00 00 	movq   QWORD PTR [edi+0xf0],xmm0
10018a47:	00 
10018a48:	8b 86 08 01 00 00    	mov    eax,DWORD PTR [esi+0x108]
10018a4e:	89 87 f8 00 00 00    	mov    DWORD PTR [edi+0xf8],eax
10018a54:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
10018a5a:	89 87 fc 00 00 00    	mov    DWORD PTR [edi+0xfc],eax
10018a60:	8b 86 1c 01 00 00    	mov    eax,DWORD PTR [esi+0x11c]
10018a66:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
10018a6c:	8b 86 34 01 00 00    	mov    eax,DWORD PTR [esi+0x134]
10018a72:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10018a75:	8b 86 b4 01 00 00    	mov    eax,DWORD PTR [esi+0x1b4]
10018a7b:	89 47 30             	mov    DWORD PTR [edi+0x30],eax
10018a7e:	66 8b 86 90 01 00 00 	mov    ax,WORD PTR [esi+0x190]
10018a85:	66 89 47 38          	mov    WORD PTR [edi+0x38],ax
10018a89:	8b 86 98 01 00 00    	mov    eax,DWORD PTR [esi+0x198]
10018a8f:	89 47 3c             	mov    DWORD PTR [edi+0x3c],eax
10018a92:	85 db                	test   ebx,ebx
10018a94:	75 4b                	jne    0x10018ae1
10018a96:	f3 0f 10 86 b8 01 00 	movss  xmm0,DWORD PTR [esi+0x1b8]
10018a9d:	00 
10018a9e:	0f 57 c9             	xorps  xmm1,xmm1
10018aa1:	0f 2e c1             	ucomiss xmm0,xmm1
10018aa4:	9f                   	lahf
10018aa5:	f6 c4 44             	test   ah,0x44
10018aa8:	7b 37                	jnp    0x10018ae1
10018aaa:	f3 0f 10 86 a0 00 00 	movss  xmm0,DWORD PTR [esi+0xa0]
10018ab1:	00 
10018ab2:	0f 2e c1             	ucomiss xmm0,xmm1
10018ab5:	9f                   	lahf
10018ab6:	f6 c4 44             	test   ah,0x44
10018ab9:	7a 26                	jp     0x10018ae1
10018abb:	f3 0f 10 86 a4 00 00 	movss  xmm0,DWORD PTR [esi+0xa4]
10018ac2:	00 
10018ac3:	0f 2e c1             	ucomiss xmm0,xmm1
10018ac6:	9f                   	lahf
10018ac7:	f6 c4 44             	test   ah,0x44
10018aca:	7a 15                	jp     0x10018ae1
10018acc:	f3 0f 10 86 a8 00 00 	movss  xmm0,DWORD PTR [esi+0xa8]
10018ad3:	00 
10018ad4:	0f 2e c1             	ucomiss xmm0,xmm1
10018ad7:	9f                   	lahf
10018ad8:	f6 c4 44             	test   ah,0x44
10018adb:	7a 04                	jp     0x10018ae1
10018add:	80 4f 44 01          	or     BYTE PTR [edi+0x44],0x1
10018ae1:	8b 86 c8 01 00 00    	mov    eax,DWORD PTR [esi+0x1c8]
10018ae7:	89 47 40             	mov    DWORD PTR [edi+0x40],eax
10018aea:	66 8b 86 8c 01 00 00 	mov    ax,WORD PTR [esi+0x18c]
10018af1:	56                   	push   esi
10018af2:	66 89 47 3a          	mov    WORD PTR [edi+0x3a],ax
10018af6:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10018afc:	89 47 34             	mov    DWORD PTR [edi+0x34],eax
10018aff:	83 c4 04             	add    esp,0x4
10018b02:	8b 86 88 01 00 00    	mov    eax,DWORD PTR [esi+0x188]
10018b08:	89 47 58             	mov    DWORD PTR [edi+0x58],eax
10018b0b:	8b 86 ac 01 00 00    	mov    eax,DWORD PTR [esi+0x1ac]
10018b11:	89 47 2c             	mov    DWORD PTR [edi+0x2c],eax
10018b14:	8b 86 bc 01 00 00    	mov    eax,DWORD PTR [esi+0x1bc]
10018b1a:	89 47 60             	mov    DWORD PTR [edi+0x60],eax
10018b1d:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10018b23:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
10018b26:	8a 86 c0 01 00 00    	mov    al,BYTE PTR [esi+0x1c0]
10018b2c:	88 47 68             	mov    BYTE PTR [edi+0x68],al
10018b2f:	8a 86 c1 01 00 00    	mov    al,BYTE PTR [esi+0x1c1]
10018b35:	88 47 69             	mov    BYTE PTR [edi+0x69],al
10018b38:	8a 86 c2 01 00 00    	mov    al,BYTE PTR [esi+0x1c2]
10018b3e:	88 47 6a             	mov    BYTE PTR [edi+0x6a],al
10018b41:	8a 86 c3 01 00 00    	mov    al,BYTE PTR [esi+0x1c3]
10018b47:	88 47 6b             	mov    BYTE PTR [edi+0x6b],al
10018b4a:	8a 86 c4 01 00 00    	mov    al,BYTE PTR [esi+0x1c4]
10018b50:	88 47 6c             	mov    BYTE PTR [edi+0x6c],al
10018b53:	8a 86 c5 01 00 00    	mov    al,BYTE PTR [esi+0x1c5]
10018b59:	88 47 6d             	mov    BYTE PTR [edi+0x6d],al
10018b5c:	8b 86 cc 01 00 00    	mov    eax,DWORD PTR [esi+0x1cc]
10018b62:	89 47 48             	mov    DWORD PTR [edi+0x48],eax
10018b65:	f3 0f 2c 86 d0 01 00 	cvttss2si eax,DWORD PTR [esi+0x1d0]
10018b6c:	00 
10018b6d:	89 47 4c             	mov    DWORD PTR [edi+0x4c],eax
10018b70:	8b 86 e0 01 00 00    	mov    eax,DWORD PTR [esi+0x1e0]
10018b76:	89 47 54             	mov    DWORD PTR [edi+0x54],eax
10018b79:	f3 0f 2c 86 d4 01 00 	cvttss2si eax,DWORD PTR [esi+0x1d4]
10018b80:	00 
10018b81:	88 47 50             	mov    BYTE PTR [edi+0x50],al
10018b84:	f3 0f 2c 86 d8 01 00 	cvttss2si eax,DWORD PTR [esi+0x1d8]
10018b8b:	00 
10018b8c:	88 47 51             	mov    BYTE PTR [edi+0x51],al
10018b8f:	f3 0f 2c 86 dc 01 00 	cvttss2si eax,DWORD PTR [esi+0x1dc]
10018b96:	00 
10018b97:	c7 87 94 00 00 00 00 	mov    DWORD PTR [edi+0x94],0x0
10018b9e:	00 00 00 
10018ba1:	88 47 52             	mov    BYTE PTR [edi+0x52],al
10018ba4:	8b 86 18 02 00 00    	mov    eax,DWORD PTR [esi+0x218]
10018baa:	85 c0                	test   eax,eax
10018bac:	74 10                	je     0x10018bbe
10018bae:	50                   	push   eax
10018baf:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10018bb5:	83 c4 04             	add    esp,0x4
10018bb8:	89 87 94 00 00 00    	mov    DWORD PTR [edi+0x94],eax
10018bbe:	c7 87 98 00 00 00 00 	mov    DWORD PTR [edi+0x98],0x0
10018bc5:	00 00 00 
10018bc8:	8b 86 1c 02 00 00    	mov    eax,DWORD PTR [esi+0x21c]
10018bce:	85 c0                	test   eax,eax
10018bd0:	74 24                	je     0x10018bf6
10018bd2:	50                   	push   eax
10018bd3:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10018bd9:	8b c8                	mov    ecx,eax
10018bdb:	83 c4 04             	add    esp,0x4
10018bde:	83 f9 01             	cmp    ecx,0x1
10018be1:	7c 13                	jl     0x10018bf6
10018be3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10018be8:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
10018bee:	7f 06                	jg     0x10018bf6
10018bf0:	89 8f 98 00 00 00    	mov    DWORD PTR [edi+0x98],ecx
10018bf6:	85 db                	test   ebx,ebx
10018bf8:	75 14                	jne    0x10018c0e
10018bfa:	8b 86 90 02 00 00    	mov    eax,DWORD PTR [esi+0x290]
10018c00:	89 87 a8 00 00 00    	mov    DWORD PTR [edi+0xa8],eax
10018c06:	8d 43 01             	lea    eax,[ebx+0x1]
10018c09:	5f                   	pop    edi
10018c0a:	5e                   	pop    esi
10018c0b:	5b                   	pop    ebx
10018c0c:	5d                   	pop    ebp
10018c0d:	c3                   	ret
10018c0e:	f3 0f 7e 86 ac 00 00 	movq   xmm0,QWORD PTR [esi+0xac]
10018c15:	00 
10018c16:	66 0f d6 87 bc 00 00 	movq   QWORD PTR [edi+0xbc],xmm0
10018c1d:	00 
10018c1e:	8b 86 b4 00 00 00    	mov    eax,DWORD PTR [esi+0xb4]
10018c24:	89 87 c4 00 00 00    	mov    DWORD PTR [edi+0xc4],eax
10018c2a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10018c2f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10018c35:	03 86 40 01 00 00    	add    eax,DWORD PTR [esi+0x140]
10018c3b:	50                   	push   eax
10018c3c:	ff 15 54 2f 22 10    	call   DWORD PTR ds:0x10222f54
10018c42:	89 87 b4 00 00 00    	mov    DWORD PTR [edi+0xb4],eax
10018c48:	83 c4 04             	add    esp,0x4
10018c4b:	8b 86 b0 01 00 00    	mov    eax,DWORD PTR [esi+0x1b0]
10018c51:	89 87 b8 00 00 00    	mov    DWORD PTR [edi+0xb8],eax
10018c57:	8b 86 28 02 00 00    	mov    eax,DWORD PTR [esi+0x228]
10018c5d:	25 00 00 00 04       	and    eax,0x4000000
10018c62:	89 87 b0 00 00 00    	mov    DWORD PTR [edi+0xb0],eax
10018c68:	8b 86 a0 01 00 00    	mov    eax,DWORD PTR [esi+0x1a0]
10018c6e:	89 87 9c 00 00 00    	mov    DWORD PTR [edi+0x9c],eax
10018c74:	b8 01 00 00 00       	mov    eax,0x1
10018c79:	8b 8e 9c 01 00 00    	mov    ecx,DWORD PTR [esi+0x19c]
10018c7f:	89 8f a0 00 00 00    	mov    DWORD PTR [edi+0xa0],ecx
10018c85:	8b 8e 28 02 00 00    	mov    ecx,DWORD PTR [esi+0x228]
10018c8b:	c1 e9 0e             	shr    ecx,0xe
10018c8e:	83 e1 01             	and    ecx,0x1
10018c91:	89 8f c8 00 00 00    	mov    DWORD PTR [edi+0xc8],ecx
10018c97:	f3 0f 2c 8e e4 01 00 	cvttss2si ecx,DWORD PTR [esi+0x1e4]
10018c9e:	00 
10018c9f:	89 8f ac 00 00 00    	mov    DWORD PTR [edi+0xac],ecx
10018ca5:	5f                   	pop    edi
10018ca6:	5e                   	pop    esi
10018ca7:	5b                   	pop    ebx
10018ca8:	5d                   	pop    ebp
10018ca9:	c3                   	ret
