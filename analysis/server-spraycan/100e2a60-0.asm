
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e2a60 <.text+0xe1a60>:
100e2a60:	55                   	push   ebp
100e2a61:	8b ec                	mov    ebp,esp
100e2a63:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2a68:	83 ec 54             	sub    esp,0x54
100e2a6b:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
100e2a71:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
100e2a74:	56                   	push   esi
100e2a75:	03 c2                	add    eax,edx
100e2a77:	be 20 85 1a 10       	mov    esi,0x101a8520
100e2a7c:	57                   	push   edi
100e2a7d:	8b f9                	mov    edi,ecx
100e2a7f:	8b d0                	mov    edx,eax
100e2a81:	8a 0a                	mov    cl,BYTE PTR [edx]
100e2a83:	3a 0e                	cmp    cl,BYTE PTR [esi]
100e2a85:	75 1a                	jne    0x100e2aa1
100e2a87:	84 c9                	test   cl,cl
100e2a89:	74 12                	je     0x100e2a9d
100e2a8b:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
100e2a8e:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
100e2a91:	75 0e                	jne    0x100e2aa1
100e2a93:	83 c2 02             	add    edx,0x2
100e2a96:	83 c6 02             	add    esi,0x2
100e2a99:	84 c9                	test   cl,cl
100e2a9b:	75 e4                	jne    0x100e2a81
100e2a9d:	33 c9                	xor    ecx,ecx
100e2a9f:	eb 05                	jmp    0x100e2aa6
100e2aa1:	1b c9                	sbb    ecx,ecx
100e2aa3:	83 c9 01             	or     ecx,0x1
100e2aa6:	85 c9                	test   ecx,ecx
100e2aa8:	0f 84 27 04 00 00    	je     0x100e2ed5
100e2aae:	ba 5c 85 1a 10       	mov    edx,0x101a855c
100e2ab3:	8b c8                	mov    ecx,eax
100e2ab5:	53                   	push   ebx
100e2ab6:	8a 19                	mov    bl,BYTE PTR [ecx]
100e2ab8:	3a 1a                	cmp    bl,BYTE PTR [edx]
100e2aba:	75 1a                	jne    0x100e2ad6
100e2abc:	84 db                	test   bl,bl
100e2abe:	74 12                	je     0x100e2ad2
100e2ac0:	8a 59 01             	mov    bl,BYTE PTR [ecx+0x1]
100e2ac3:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100e2ac6:	75 0e                	jne    0x100e2ad6
100e2ac8:	83 c1 02             	add    ecx,0x2
100e2acb:	83 c2 02             	add    edx,0x2
100e2ace:	84 db                	test   bl,bl
100e2ad0:	75 e4                	jne    0x100e2ab6
100e2ad2:	33 c9                	xor    ecx,ecx
100e2ad4:	eb 05                	jmp    0x100e2adb
100e2ad6:	1b c9                	sbb    ecx,ecx
100e2ad8:	83 c9 01             	or     ecx,0x1
100e2adb:	85 c9                	test   ecx,ecx
100e2add:	0f 84 f1 03 00 00    	je     0x100e2ed4
100e2ae3:	ba c0 85 1a 10       	mov    edx,0x101a85c0
100e2ae8:	8b c8                	mov    ecx,eax
100e2aea:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100e2af0:	8a 19                	mov    bl,BYTE PTR [ecx]
100e2af2:	3a 1a                	cmp    bl,BYTE PTR [edx]
100e2af4:	75 1a                	jne    0x100e2b10
100e2af6:	84 db                	test   bl,bl
100e2af8:	74 12                	je     0x100e2b0c
100e2afa:	8a 59 01             	mov    bl,BYTE PTR [ecx+0x1]
100e2afd:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100e2b00:	75 0e                	jne    0x100e2b10
100e2b02:	83 c1 02             	add    ecx,0x2
100e2b05:	83 c2 02             	add    edx,0x2
100e2b08:	84 db                	test   bl,bl
100e2b0a:	75 e4                	jne    0x100e2af0
100e2b0c:	33 c9                	xor    ecx,ecx
100e2b0e:	eb 05                	jmp    0x100e2b15
100e2b10:	1b c9                	sbb    ecx,ecx
100e2b12:	83 c9 01             	or     ecx,0x1
100e2b15:	85 c9                	test   ecx,ecx
100e2b17:	0f 84 b7 03 00 00    	je     0x100e2ed4
100e2b1d:	b9 8c 85 1a 10       	mov    ecx,0x101a858c
100e2b22:	8a 10                	mov    dl,BYTE PTR [eax]
100e2b24:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e2b26:	75 1a                	jne    0x100e2b42
100e2b28:	84 d2                	test   dl,dl
100e2b2a:	74 12                	je     0x100e2b3e
100e2b2c:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e2b2f:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e2b32:	75 0e                	jne    0x100e2b42
100e2b34:	83 c0 02             	add    eax,0x2
100e2b37:	83 c1 02             	add    ecx,0x2
100e2b3a:	84 d2                	test   dl,dl
100e2b3c:	75 e4                	jne    0x100e2b22
100e2b3e:	33 c0                	xor    eax,eax
100e2b40:	eb 05                	jmp    0x100e2b47
100e2b42:	1b c0                	sbb    eax,eax
100e2b44:	83 c8 01             	or     eax,0x1
100e2b47:	85 c0                	test   eax,eax
100e2b49:	0f 84 85 03 00 00    	je     0x100e2ed4
100e2b4f:	83 bf a0 1e 00 00 00 	cmp    DWORD PTR [edi+0x1ea0],0x0
100e2b56:	0f 85 78 03 00 00    	jne    0x100e2ed4
100e2b5c:	8b cf                	mov    ecx,edi
100e2b5e:	e8 cd 7a 00 00       	call   0x100ea630
100e2b63:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e2b66:	8b 91 88 01 00 00    	mov    edx,DWORD PTR [ecx+0x188]
100e2b6c:	8d 42 9d             	lea    eax,[edx-0x63]
100e2b6f:	83 f8 69             	cmp    eax,0x69
100e2b72:	0f 87 47 03 00 00    	ja     0x100e2ebf
100e2b78:	0f b6 80 f0 2e 0e 10 	movzx  eax,BYTE PTR [eax+0x100e2ef0]
100e2b7f:	ff 24 85 dc 2e 0e 10 	jmp    DWORD PTR [eax*4+0x100e2edc]
100e2b86:	a1 e0 64 22 10       	mov    eax,ds:0x102264e0
100e2b8b:	85 c0                	test   eax,eax
100e2b8d:	75 1c                	jne    0x100e2bab
100e2b8f:	8d 70 01             	lea    esi,[eax+0x1]
100e2b92:	56                   	push   esi
100e2b93:	68 50 b9 1d 10       	push   0x101db950
100e2b98:	ff 15 74 30 22 10    	call   DWORD PTR ds:0x10223074
100e2b9e:	a3 e0 64 22 10       	mov    ds:0x102264e0,eax
100e2ba3:	83 c4 08             	add    esp,0x8
100e2ba6:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e2ba9:	eb 02                	jmp    0x100e2bad
100e2bab:	33 f6                	xor    esi,esi
100e2bad:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e2bb3:	6a 00                	push   0x0
100e2bb5:	50                   	push   eax
100e2bb6:	6a 01                	push   0x1
100e2bb8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e2bbe:	56                   	push   esi
100e2bbf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e2bc5:	83 c4 14             	add    esp,0x14
100e2bc8:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e2bce:	85 f6                	test   esi,esi
100e2bd0:	0f 85 f1 02 00 00    	jne    0x100e2ec7
100e2bd6:	89 35 e0 64 22 10    	mov    DWORD PTR ds:0x102264e0,esi
100e2bdc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2bdf:	5b                   	pop    ebx
100e2be0:	5f                   	pop    edi
100e2be1:	89 b0 88 01 00 00    	mov    DWORD PTR [eax+0x188],esi
100e2be7:	5e                   	pop    esi
100e2be8:	8b e5                	mov    esp,ebp
100e2bea:	5d                   	pop    ebp
100e2beb:	c3                   	ret
100e2bec:	8d 41 74             	lea    eax,[ecx+0x74]
100e2bef:	50                   	push   eax
100e2bf0:	e8 2b 67 03 00       	call   0x10119320
100e2bf5:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e2bf8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2bfd:	f3 0f 10 15 c4 fe 1a 	movss  xmm2,DWORD PTR ds:0x101afec4
100e2c04:	10 
100e2c05:	f3 0f 10 89 78 01 00 	movss  xmm1,DWORD PTR [ecx+0x178]
100e2c0c:	00 
100e2c0d:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100e2c12:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
100e2c17:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100e2c1c:	f3 0f 10 a9 7c 01 00 	movss  xmm5,DWORD PTR [ecx+0x17c]
100e2c23:	00 
100e2c24:	f3 0f 10 59 0c       	movss  xmm3,DWORD PTR [ecx+0xc]
100e2c29:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100e2c30:	00 
100e2c31:	f3 0f 58 eb          	addss  xmm5,xmm3
100e2c35:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
100e2c3a:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100e2c3f:	f3 0f 58 f4          	addss  xmm6,xmm4
100e2c43:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100e2c48:	8d 45 ac             	lea    eax,[ebp-0x54]
100e2c4b:	f3 0f 59 c2          	mulss  xmm0,xmm2
100e2c4f:	50                   	push   eax
100e2c50:	f3 0f 59 fa          	mulss  xmm7,xmm2
100e2c54:	8d 45 f0             	lea    eax,[ebp-0x10]
100e2c57:	f3 0f 58 c8          	addss  xmm1,xmm0
100e2c5b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e2c60:	f3 0f 59 c2          	mulss  xmm0,xmm2
100e2c64:	f3 0f 58 ef          	addss  xmm5,xmm7
100e2c68:	f3 0f 58 f0          	addss  xmm6,xmm0
100e2c6c:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
100e2c71:	f3 0f 11 6d f4       	movss  DWORD PTR [ebp-0xc],xmm5
100e2c76:	f3 0f 11 75 f8       	movss  DWORD PTR [ebp-0x8],xmm6
100e2c7b:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100e2c82:	00 
100e2c83:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100e2c8a:	00 
100e2c8b:	f3 0f 10 81 78 01 00 	movss  xmm0,DWORD PTR [ecx+0x178]
100e2c92:	00 
100e2c93:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100e2c98:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100e2c9d:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100e2ca2:	f3 0f 11 55 e8       	movss  DWORD PTR [ebp-0x18],xmm2
100e2ca7:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e2cac:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100e2cb1:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e2cb7:	6a 01                	push   0x1
100e2cb9:	50                   	push   eax
100e2cba:	8d 45 e4             	lea    eax,[ebp-0x1c]
100e2cbd:	50                   	push   eax
100e2cbe:	e8 3d 7b 03 00       	call   0x1011a800
100e2cc3:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
100e2cc6:	83 c4 18             	add    esp,0x18
100e2cc9:	85 c0                	test   eax,eax
100e2ccb:	0f 84 f6 01 00 00    	je     0x100e2ec7
100e2cd1:	f3 0f 10 80 f0 01 00 	movss  xmm0,DWORD PTR [eax+0x1f0]
100e2cd8:	00 
100e2cd9:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100e2ce0:	9f                   	lahf
100e2ce1:	f6 c4 44             	test   ah,0x44
100e2ce4:	0f 8b dd 01 00 00    	jnp    0x100e2ec7
100e2cea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2cef:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e2cf2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100e2cf8:	03 01                	add    eax,DWORD PTR [ecx]
100e2cfa:	50                   	push   eax
100e2cfb:	68 58 b9 1d 10       	push   0x101db958
100e2d00:	6a 01                	push   0x1
100e2d02:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100e2d08:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2d0b:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100e2d11:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2d16:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100e2d1c:	51                   	push   ecx
100e2d1d:	68 70 b9 1d 10       	push   0x101db970
100e2d22:	6a 01                	push   0x1
100e2d24:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100e2d2a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2d2d:	83 c4 18             	add    esp,0x18
100e2d30:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
100e2d37:	0f 84 8a 01 00 00    	je     0x100e2ec7
100e2d3d:	68 84 b9 1d 10       	push   0x101db984
100e2d42:	6a 01                	push   0x1
100e2d44:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100e2d4a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2d4d:	83 c4 08             	add    esp,0x8
100e2d50:	5b                   	pop    ebx
100e2d51:	5f                   	pop    edi
100e2d52:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
100e2d59:	00 00 00 
100e2d5c:	5e                   	pop    esi
100e2d5d:	8b e5                	mov    esp,ebp
100e2d5f:	5d                   	pop    ebp
100e2d60:	c3                   	ret
100e2d61:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2d66:	f3 0f 10 87 64 26 00 	movss  xmm0,DWORD PTR [edi+0x2664]
100e2d6d:	00 
100e2d6e:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100e2d71:	0f 87 50 01 00 00    	ja     0x100e2ec7
100e2d77:	8d 41 74             	lea    eax,[ecx+0x74]
100e2d7a:	50                   	push   eax
100e2d7b:	e8 a0 65 03 00       	call   0x10119320
100e2d80:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e2d83:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2d88:	f3 0f 10 15 c4 fe 1a 	movss  xmm2,DWORD PTR ds:0x101afec4
100e2d8f:	10 
100e2d90:	f3 0f 10 89 78 01 00 	movss  xmm1,DWORD PTR [ecx+0x178]
100e2d97:	00 
100e2d98:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100e2d9d:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
100e2da2:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100e2da7:	f3 0f 10 99 7c 01 00 	movss  xmm3,DWORD PTR [ecx+0x17c]
100e2dae:	00 
100e2daf:	f3 0f 10 69 0c       	movss  xmm5,DWORD PTR [ecx+0xc]
100e2db4:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100e2dbb:	00 
100e2dbc:	f3 0f 58 eb          	addss  xmm5,xmm3
100e2dc0:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
100e2dc5:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100e2dca:	f3 0f 58 f4          	addss  xmm6,xmm4
100e2dce:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100e2dd3:	8d 45 ac             	lea    eax,[ebp-0x54]
100e2dd6:	f3 0f 59 c2          	mulss  xmm0,xmm2
100e2dda:	50                   	push   eax
100e2ddb:	f3 0f 59 fa          	mulss  xmm7,xmm2
100e2ddf:	8d 45 e4             	lea    eax,[ebp-0x1c]
100e2de2:	f3 0f 58 c8          	addss  xmm1,xmm0
100e2de6:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e2deb:	f3 0f 59 c2          	mulss  xmm0,xmm2
100e2def:	f3 0f 58 ef          	addss  xmm5,xmm7
100e2df3:	f3 0f 58 f0          	addss  xmm6,xmm0
100e2df7:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
100e2dfc:	f3 0f 11 6d e8       	movss  DWORD PTR [ebp-0x18],xmm5
100e2e01:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
100e2e06:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100e2e0d:	00 
100e2e0e:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100e2e15:	00 
100e2e16:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100e2e1b:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100e2e20:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100e2e25:	f3 0f 58 81 78 01 00 	addss  xmm0,DWORD PTR [ecx+0x178]
100e2e2c:	00 
100e2e2d:	f3 0f 11 55 f4       	movss  DWORD PTR [ebp-0xc],xmm2
100e2e32:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100e2e37:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e2e3c:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e2e42:	6a 01                	push   0x1
100e2e44:	50                   	push   eax
100e2e45:	8d 45 f0             	lea    eax,[ebp-0x10]
100e2e48:	50                   	push   eax
100e2e49:	e8 b2 79 03 00       	call   0x1011a800
100e2e4e:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [ebp-0x44]
100e2e53:	83 c4 18             	add    esp,0x18
100e2e56:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100e2e5d:	9f                   	lahf
100e2e5e:	f6 c4 44             	test   ah,0x44
100e2e61:	7b 64                	jnp    0x100e2ec7
100e2e63:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e2e68:	6a 00                	push   0x0
100e2e6a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100e2e6e:	f3 0f 58 05 bc 46 21 	addss  xmm0,DWORD PTR ds:0x102146bc
100e2e75:	10 
100e2e76:	f3 0f 11 87 64 26 00 	movss  DWORD PTR [edi+0x2664],xmm0
100e2e7d:	00 
100e2e7e:	e8 1d 73 ff ff       	call   0x100da1a0
100e2e83:	83 c4 04             	add    esp,0x4
100e2e86:	8b c8                	mov    ecx,eax
100e2e88:	ff 77 04             	push   DWORD PTR [edi+0x4]
100e2e8b:	e8 a0 1d 01 00       	call   0x100f4c30
100e2e90:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2e93:	5b                   	pop    ebx
100e2e94:	5f                   	pop    edi
100e2e95:	5e                   	pop    esi
100e2e96:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
100e2e9d:	00 00 00 
100e2ea0:	8b e5                	mov    esp,ebp
100e2ea2:	5d                   	pop    ebp
100e2ea3:	c3                   	ret
100e2ea4:	8b cf                	mov    ecx,edi
100e2ea6:	e8 d5 cc ff ff       	call   0x100dfb80
100e2eab:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2eae:	5b                   	pop    ebx
100e2eaf:	5f                   	pop    edi
100e2eb0:	5e                   	pop    esi
100e2eb1:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
100e2eb8:	00 00 00 
100e2ebb:	8b e5                	mov    esp,ebp
100e2ebd:	5d                   	pop    ebp
100e2ebe:	c3                   	ret
100e2ebf:	52                   	push   edx
100e2ec0:	8b cf                	mov    ecx,edi
100e2ec2:	e8 09 92 ff ff       	call   0x100dc0d0
100e2ec7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e2eca:	c7 80 88 01 00 00 00 	mov    DWORD PTR [eax+0x188],0x0
100e2ed1:	00 00 00 
100e2ed4:	5b                   	pop    ebx
100e2ed5:	5f                   	pop    edi
100e2ed6:	5e                   	pop    esi
100e2ed7:	8b e5                	mov    esp,ebp
100e2ed9:	5d                   	pop    ebp
100e2eda:	c3                   	ret
