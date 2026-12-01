
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e59f0 <.text+0xe49f0>:
100e59f0:	55                   	push   ebp
100e59f1:	8b ec                	mov    ebp,esp
100e59f3:	83 ec 0c             	sub    esp,0xc
100e59f6:	57                   	push   edi
100e59f7:	8b f9                	mov    edi,ecx
100e59f9:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e59ff:	85 c9                	test   ecx,ecx
100e5a01:	74 20                	je     0x100e5a23
100e5a03:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5a05:	ff 50 20             	call   DWORD PTR [eax+0x20]
100e5a08:	85 c0                	test   eax,eax
100e5a0a:	74 17                	je     0x100e5a23
100e5a0c:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100e5a0f:	8b 07                	mov    eax,DWORD PTR [edi]
100e5a11:	8b cf                	mov    ecx,edi
100e5a13:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100e5a16:	ff 90 54 02 00 00    	call   DWORD PTR [eax+0x254]
100e5a1c:	5f                   	pop    edi
100e5a1d:	8b e5                	mov    esp,ebp
100e5a1f:	5d                   	pop    ebp
100e5a20:	c2 08 00             	ret    0x8
100e5a23:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5a26:	6a 64                	push   0x64
100e5a28:	6a 00                	push   0x0
100e5a2a:	83 ec 08             	sub    esp,0x8
100e5a2d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e5a34:	3f 
100e5a35:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e5a3c:	68 68 40 1a 10       	push   0x101a4068
100e5a41:	6a 01                	push   0x1
100e5a43:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5a49:	e8 a2 6f 01 00       	call   0x100fc9f0
100e5a4e:	8b 8f 2c 25 00 00    	mov    ecx,DWORD PTR [edi+0x252c]
100e5a54:	83 c4 1c             	add    esp,0x1c
100e5a57:	85 c9                	test   ecx,ecx
100e5a59:	74 12                	je     0x100e5a6d
100e5a5b:	e8 70 20 f3 ff       	call   0x10017ad0
100e5a60:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
100e5a66:	c7 40 78 00 00 00 00 	mov    DWORD PTR [eax+0x78],0x0
100e5a6d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5a70:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x1000
100e5a77:	10 00 00 
100e5a7a:	74 0c                	je     0x100e5a88
100e5a7c:	6a 01                	push   0x1
100e5a7e:	8b cf                	mov    ecx,edi
100e5a80:	e8 6b 95 ff ff       	call   0x100deff0
100e5a85:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5a88:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100e5a8f:	7c 07                	jl     0x100e5a98
100e5a91:	83 8f b4 05 00 00 27 	or     DWORD PTR [edi+0x5b4],0x27
100e5a98:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e5a9e:	85 c9                	test   ecx,ecx
100e5aa0:	74 10                	je     0x100e5ab2
100e5aa2:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5aa4:	ff 50 20             	call   DWORD PTR [eax+0x20]
100e5aa7:	85 c0                	test   eax,eax
100e5aa9:	74 07                	je     0x100e5ab2
100e5aab:	83 8f b4 05 00 00 06 	or     DWORD PTR [edi+0x5b4],0x6
100e5ab2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e5ab5:	c6 87 a4 1e 00 00 00 	mov    BYTE PTR [edi+0x1ea4],0x0
100e5abc:	c7 87 d0 05 00 00 00 	mov    DWORD PTR [edi+0x5d0],0x0
100e5ac3:	00 00 00 
100e5ac6:	f3 0f 10 81 74 02 00 	movss  xmm0,DWORD PTR [ecx+0x274]
100e5acd:	00 
100e5ace:	0f 2e 05 c0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13c0
100e5ad5:	9f                   	lahf
100e5ad6:	f6 c4 44             	test   ah,0x44
100e5ad9:	7b 4c                	jnp    0x100e5b27
100e5adb:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e5ae1:	6a 00                	push   0x0
100e5ae3:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
100e5ae9:	6a 01                	push   0x1
100e5aeb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5af1:	83 c4 0c             	add    esp,0xc
100e5af4:	c7 04 24 00 00 16 43 	mov    DWORD PTR [esp],0x43160000
100e5afb:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100e5b01:	6a 00                	push   0x0
100e5b03:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5b09:	6a 01                	push   0x1
100e5b0b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5b11:	83 c4 0c             	add    esp,0xc
100e5b14:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5b1a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5b1d:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
100e5b24:	00 b4 42 
100e5b27:	8b 8f 2c 25 00 00    	mov    ecx,DWORD PTR [edi+0x252c]
100e5b2d:	85 c9                	test   ecx,ecx
100e5b2f:	74 08                	je     0x100e5b39
100e5b31:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5b33:	ff 90 4c 01 00 00    	call   DWORD PTR [eax+0x14c]
100e5b39:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e5b3f:	56                   	push   esi
100e5b40:	ff 35 fc 66 22 10    	push   DWORD PTR ds:0x102266fc
100e5b46:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100e5b49:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5b4b:	57                   	push   edi
100e5b4c:	ff 50 74             	call   DWORD PTR [eax+0x74]
100e5b4f:	8d 8f dc 24 00 00    	lea    ecx,[edi+0x24dc]
100e5b55:	e8 26 1c f3 ff       	call   0x10017780
100e5b5a:	85 c0                	test   eax,eax
100e5b5c:	74 2e                	je     0x100e5b8c
100e5b5e:	8d 8f dc 24 00 00    	lea    ecx,[edi+0x24dc]
100e5b64:	e8 37 1c f3 ff       	call   0x100177a0
100e5b69:	51                   	push   ecx
100e5b6a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100e5b71:	8b c8                	mov    ecx,eax
100e5b73:	6a 00                	push   0x0
100e5b75:	8b 10                	mov    edx,DWORD PTR [eax]
100e5b77:	57                   	push   edi
100e5b78:	57                   	push   edi
100e5b79:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
100e5b7f:	6a 00                	push   0x0
100e5b81:	8d 8f dc 24 00 00    	lea    ecx,[edi+0x24dc]
100e5b87:	e8 b4 1b f3 ff       	call   0x10017740
100e5b8c:	8b 8f 0c 23 00 00    	mov    ecx,DWORD PTR [edi+0x230c]
100e5b92:	85 c9                	test   ecx,ecx
100e5b94:	74 1e                	je     0x100e5bb4
100e5b96:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5b98:	51                   	push   ecx
100e5b99:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100e5ba0:	6a 00                	push   0x0
100e5ba2:	57                   	push   edi
100e5ba3:	57                   	push   edi
100e5ba4:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100e5baa:	c7 87 0c 23 00 00 00 	mov    DWORD PTR [edi+0x230c],0x0
100e5bb1:	00 00 00 
100e5bb4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5bb7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5bbd:	e8 fe a9 01 00       	call   0x101005c0
100e5bc2:	50                   	push   eax
100e5bc3:	e8 48 ad 01 00       	call   0x10100910
100e5bc8:	83 c4 08             	add    esp,0x8
100e5bcb:	85 c0                	test   eax,eax
100e5bcd:	74 07                	je     0x100e5bd6
100e5bcf:	8b c8                	mov    ecx,eax
100e5bd1:	e8 0a ad 01 00       	call   0x101008e0
100e5bd6:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e5bd9:	f3 0f 10 05 e0 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1ee0
100e5be0:	10 
100e5be1:	c7 87 54 26 00 00 00 	mov    DWORD PTR [edi+0x2654],0x0
100e5be8:	00 00 00 
100e5beb:	a1 f8 2e 22 10       	mov    eax,ds:0x10222ef8
100e5bf0:	89 81 b4 00 00 00    	mov    DWORD PTR [ecx+0xb4],eax
100e5bf6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5bf9:	c7 80 74 01 00 00 01 	mov    DWORD PTR [eax+0x174],0x1
100e5c00:	00 00 00 
100e5c03:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5c06:	c7 80 08 01 00 00 06 	mov    DWORD PTR [eax+0x108],0x6
100e5c0d:	00 00 00 
100e5c10:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5c13:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100e5c1a:	fd ff ff 
100e5c1d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5c20:	0f 2f 40 28          	comiss xmm0,DWORD PTR [eax+0x28]
100e5c24:	76 23                	jbe    0x100e5c49
100e5c26:	83 ec 08             	sub    esp,0x8
100e5c29:	8b f0                	mov    esi,eax
100e5c2b:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
100e5c32:	43 
100e5c33:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100e5c3a:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100e5c40:	d8 46 28             	fadd   DWORD PTR [esi+0x28]
100e5c43:	83 c4 08             	add    esp,0x8
100e5c46:	d9 5e 28             	fstp   DWORD PTR [esi+0x28]
100e5c49:	6a 00                	push   0x0
100e5c4b:	6a 00                	push   0x0
100e5c4d:	6a 00                	push   0x0
100e5c4f:	8b cf                	mov    ecx,edi
100e5c51:	e8 ea dd 00 00       	call   0x100f3a40
100e5c56:	6a 00                	push   0x0
100e5c58:	8b cf                	mov    ecx,edi
100e5c5a:	e8 b1 d1 00 00       	call   0x100f2e10
100e5c5f:	c7 87 dc 05 00 00 fe 	mov    DWORD PTR [edi+0x5dc],0xfffffffe
100e5c66:	ff ff ff 
100e5c69:	be 01 00 00 00       	mov    esi,0x1
100e5c6e:	c7 87 e0 05 00 00 fe 	mov    DWORD PTR [edi+0x5e0],0xfffffffe
100e5c75:	ff ff ff 
100e5c78:	c7 87 f8 24 00 00 00 	mov    DWORD PTR [edi+0x24f8],0x0
100e5c7f:	00 00 00 
100e5c82:	c7 87 28 04 00 00 00 	mov    DWORD PTR [edi+0x428],0x0
100e5c89:	00 00 00 
100e5c8c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5c91:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
100e5c97:	0f 8c 80 00 00 00    	jl     0x100e5d1d
100e5c9d:	0f 1f 00             	nop    DWORD PTR [eax]
100e5ca0:	56                   	push   esi
100e5ca1:	e8 da 39 03 00       	call   0x10119680
100e5ca6:	83 c4 04             	add    esp,0x4
100e5ca9:	85 c0                	test   eax,eax
100e5cab:	74 62                	je     0x100e5d0f
100e5cad:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100e5cb0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5cb6:	6a 00                	push   0x0
100e5cb8:	ff 35 d0 64 22 10    	push   DWORD PTR ds:0x102264d0
100e5cbe:	6a 01                	push   0x1
100e5cc0:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5cc6:	ff b7 f8 24 00 00    	push   DWORD PTR [edi+0x24f8]
100e5ccc:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5cd2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5cd5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5cdb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100e5ce1:	50                   	push   eax
100e5ce2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5ce8:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e5cee:	83 c4 1c             	add    esp,0x1c
100e5cf1:	8b 01                	mov    eax,DWORD PTR [ecx]
100e5cf3:	ff 50 20             	call   DWORD PTR [eax+0x20]
100e5cf6:	85 c0                	test   eax,eax
100e5cf8:	74 04                	je     0x100e5cfe
100e5cfa:	6a 01                	push   0x1
100e5cfc:	eb 02                	jmp    0x100e5d00
100e5cfe:	6a 00                	push   0x0
100e5d00:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5d06:	83 c4 04             	add    esp,0x4
100e5d09:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5d0f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5d14:	46                   	inc    esi
100e5d15:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100e5d1b:	7e 83                	jle    0x100e5ca0
100e5d1d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5d20:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5d26:	6a 00                	push   0x0
100e5d28:	ff 35 cc 64 22 10    	push   DWORD PTR ds:0x102264cc
100e5d2e:	6a 01                	push   0x1
100e5d30:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5d36:	6a 00                	push   0x0
100e5d38:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5d3e:	68 ff 00 00 00       	push   0xff
100e5d43:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5d49:	68 ff 00 00 00       	push   0xff
100e5d4e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5d54:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5d5a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5d5d:	c7 87 0c 25 00 00 00 	mov    DWORD PTR [edi+0x250c],0x0
100e5d64:	00 00 00 
100e5d67:	c7 87 08 25 00 00 00 	mov    DWORD PTR [edi+0x2508],0x0
100e5d6e:	00 00 00 
100e5d71:	c7 80 18 02 00 00 00 	mov    DWORD PTR [eax+0x218],0x0
100e5d78:	00 00 00 
100e5d7b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5d7e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5d84:	6a 00                	push   0x0
100e5d86:	ff 35 20 65 22 10    	push   DWORD PTR ds:0x10226520
100e5d8c:	6a 01                	push   0x1
100e5d8e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5d94:	6a 00                	push   0x0
100e5d96:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5d9c:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5da2:	83 c4 2c             	add    esp,0x2c
100e5da5:	8b cf                	mov    ecx,edi
100e5da7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e5dae:	e8 4d 48 00 00       	call   0x100ea600
100e5db3:	80 bf 2a 1f 00 00 00 	cmp    BYTE PTR [edi+0x1f2a],0x0
100e5dba:	5e                   	pop    esi
100e5dbb:	75 41                	jne    0x100e5dfe
100e5dbd:	f6 87 b4 05 00 00 08 	test   BYTE PTR [edi+0x5b4],0x8
100e5dc4:	75 38                	jne    0x100e5dfe
100e5dc6:	6a 05                	push   0x5
100e5dc8:	6a 40                	push   0x40
100e5dca:	83 ec 08             	sub    esp,0x8
100e5dcd:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
100e5dd4:	8d 45 f4             	lea    eax,[ebp-0xc]
100e5dd7:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100e5dde:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100e5de5:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100e5dec:	3f 
100e5ded:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e5df4:	50                   	push   eax
100e5df5:	57                   	push   edi
100e5df6:	e8 05 3e 03 00       	call   0x10119c00
100e5dfb:	83 c4 18             	add    esp,0x18
100e5dfe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5e03:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
100e5e06:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100e5e0a:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
100e5e11:	10 
100e5e12:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5e15:	c6 87 28 1f 00 00 00 	mov    BYTE PTR [edi+0x1f28],0x0
100e5e1c:	f3 0f 11 87 24 1f 00 	movss  DWORD PTR [edi+0x1f24],xmm0
100e5e23:	00 
100e5e24:	f3 0f 10 05 f4 da 1d 	movss  xmm0,DWORD PTR ds:0x101ddaf4
100e5e2b:	10 
100e5e2c:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
100e5e33:	76 05                	jbe    0x100e5e3a
100e5e35:	83 f9 01             	cmp    ecx,0x1
100e5e38:	75 05                	jne    0x100e5e3f
100e5e3a:	83 f9 02             	cmp    ecx,0x2
100e5e3d:	75 28                	jne    0x100e5e67
100e5e3f:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100e5e46:	00 00 00 
100e5e49:	8b cf                	mov    ecx,edi
100e5e4b:	8b 07                	mov    eax,DWORD PTR [edi]
100e5e4d:	ff 90 10 02 00 00    	call   DWORD PTR [eax+0x210]
100e5e53:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5e56:	5f                   	pop    edi
100e5e57:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100e5e5e:	00 00 00 
100e5e61:	8b e5                	mov    esp,ebp
100e5e63:	5d                   	pop    ebp
100e5e64:	c2 08 00             	ret    0x8
100e5e67:	8a 97 29 1f 00 00    	mov    dl,BYTE PTR [edi+0x1f29]
100e5e6d:	84 d2                	test   dl,dl
100e5e6f:	75 1c                	jne    0x100e5e8d
100e5e71:	f6 87 b4 05 00 00 01 	test   BYTE PTR [edi+0x5b4],0x1
100e5e78:	75 13                	jne    0x100e5e8d
100e5e7a:	8b 07                	mov    eax,DWORD PTR [edi]
100e5e7c:	8b cf                	mov    ecx,edi
100e5e7e:	ff 90 2c 02 00 00    	call   DWORD PTR [eax+0x22c]
100e5e84:	8a 97 29 1f 00 00    	mov    dl,BYTE PTR [edi+0x1f29]
100e5e8a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5e8d:	8b c8                	mov    ecx,eax
100e5e8f:	84 d2                	test   dl,dl
100e5e91:	75 4e                	jne    0x100e5ee1
100e5e93:	f6 87 b4 05 00 00 02 	test   BYTE PTR [edi+0x5b4],0x2
100e5e9a:	75 45                	jne    0x100e5ee1
100e5e9c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5ea2:	6a 00                	push   0x0
100e5ea4:	ff 35 f4 65 22 10    	push   DWORD PTR ds:0x102265f4
100e5eaa:	6a 01                	push   0x1
100e5eac:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5eb2:	6a 01                	push   0x1
100e5eb4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5eba:	6a 02                	push   0x2
100e5ebc:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5ec2:	68 96 24 1a 10       	push   0x101a2496
100e5ec7:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100e5ecd:	6a 00                	push   0x0
100e5ecf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5ed5:	83 c4 20             	add    esp,0x20
100e5ed8:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5ede:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e5ee1:	80 bf d0 1e 00 00 00 	cmp    BYTE PTR [edi+0x1ed0],0x0
100e5ee8:	8b c1                	mov    eax,ecx
100e5eea:	0f 85 9f 00 00 00    	jne    0x100e5f8f
100e5ef0:	f6 87 b4 05 00 00 20 	test   BYTE PTR [edi+0x5b4],0x20
100e5ef7:	0f 85 92 00 00 00    	jne    0x100e5f8f
100e5efd:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
100e5f02:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100e5f09:	10 
100e5f0a:	f3 0f 59 c1          	mulss  xmm0,xmm1
100e5f0e:	f3 0f 11 41 20       	movss  DWORD PTR [ecx+0x20],xmm0
100e5f13:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f16:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
100e5f1b:	f3 0f 59 c1          	mulss  xmm0,xmm1
100e5f1f:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
100e5f24:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f27:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100e5f2c:	f3 0f 59 c1          	mulss  xmm0,xmm1
100e5f30:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
100e5f35:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5f3a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100e5f3e:	f3 0f 58 05 e0 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ee0
100e5f45:	10 
100e5f46:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f49:	c6 87 d0 1e 00 00 01 	mov    BYTE PTR [edi+0x1ed0],0x1
100e5f50:	f3 0f 11 87 cc 1e 00 	movss  DWORD PTR [edi+0x1ecc],xmm0
100e5f57:	00 
100e5f58:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x3f800000
100e5f5f:	00 80 3f 
100e5f62:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f65:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5f6b:	6a 00                	push   0x0
100e5f6d:	ff 35 b4 65 22 10    	push   DWORD PTR ds:0x102265b4
100e5f73:	6a 01                	push   0x1
100e5f75:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5f7b:	6a 01                	push   0x1
100e5f7d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5f83:	83 c4 14             	add    esp,0x14
100e5f86:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5f8c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f8f:	c7 40 50 00 00 00 00 	mov    DWORD PTR [eax+0x50],0x0
100e5f96:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e5f99:	51                   	push   ecx
100e5f9a:	8b cf                	mov    ecx,edi
100e5f9c:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100e5fa3:	c7 40 58 00 00 00 00 	mov    DWORD PTR [eax+0x58],0x0
100e5faa:	8b 07                	mov    eax,DWORD PTR [edi]
100e5fac:	c7 47 78 10 a3 0e 10 	mov    DWORD PTR [edi+0x78],0x100ea310
100e5fb3:	ff 50 08             	call   DWORD PTR [eax+0x8]
100e5fb6:	5f                   	pop    edi
100e5fb7:	8b e5                	mov    esp,ebp
100e5fb9:	5d                   	pop    ebp
100e5fba:	c2 08 00             	ret    0x8
