
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113b60 <.text+0x112b60>:
10113b60:	53                   	push   ebx
10113b61:	8b dc                	mov    ebx,esp
10113b63:	83 ec 08             	sub    esp,0x8
10113b66:	83 e4 f0             	and    esp,0xfffffff0
10113b69:	83 c4 04             	add    esp,0x4
10113b6c:	55                   	push   ebp
10113b6d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10113b70:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10113b74:	8b ec                	mov    ebp,esp
10113b76:	83 ec 38             	sub    esp,0x38
10113b79:	56                   	push   esi
10113b7a:	8b f1                	mov    esi,ecx
10113b7c:	57                   	push   edi
10113b7d:	ff b6 24 01 00 00    	push   DWORD PTR [esi+0x124]
10113b83:	ff 73 10             	push   DWORD PTR [ebx+0x10]
10113b86:	e8 15 48 f0 ff       	call   0x100183a0
10113b8b:	85 c0                	test   eax,eax
10113b8d:	0f 84 a9 09 00 00    	je     0x1011453c
10113b93:	f3 0f 10 43 14       	movss  xmm0,DWORD PTR [ebx+0x14]
10113b98:	0f 2e 05 34 97 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a9734
10113b9f:	9f                   	lahf
10113ba0:	f6 c4 44             	test   ah,0x44
10113ba3:	0f 8a 7c 01 00 00    	jp     0x10113d25
10113ba9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113bac:	b9 01 00 00 00       	mov    ecx,0x1
10113bb1:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
10113bb4:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10113bbb:	00 00 00 
10113bbe:	c7 86 24 01 00 00 00 	mov    DWORD PTR [esi+0x124],0x0
10113bc5:	00 00 00 
10113bc8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113bcd:	39 88 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ecx
10113bd3:	0f 8c 63 09 00 00    	jl     0x1011453c
10113bd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10113be0:	51                   	push   ecx
10113be1:	e8 9a 5a 00 00       	call   0x10119680
10113be6:	8b f8                	mov    edi,eax
10113be8:	83 c4 04             	add    esp,0x4
10113beb:	85 ff                	test   edi,edi
10113bed:	0f 84 0f 01 00 00    	je     0x10113d02
10113bf3:	8b 17                	mov    edx,DWORD PTR [edi]
10113bf5:	8b cf                	mov    ecx,edi
10113bf7:	8b 92 bc 00 00 00    	mov    edx,DWORD PTR [edx+0xbc]
10113bfd:	ff d2                	call   edx
10113bff:	85 c0                	test   eax,eax
10113c01:	74 50                	je     0x10113c53
10113c03:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113c06:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10113c0c:	50                   	push   eax
10113c0d:	50                   	push   eax
10113c0e:	e8 6d 35 00 00       	call   0x10117180
10113c13:	83 c4 08             	add    esp,0x8
10113c16:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
10113c1c:	6a 00                	push   0x0
10113c1e:	e8 1d 3b f0 ff       	call   0x10017740
10113c23:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113c26:	8b cf                	mov    ecx,edi
10113c28:	6a 01                	push   0x1
10113c2a:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10113c31:	00 00 00 
10113c34:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113c37:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
10113c3e:	ff ff ff 
10113c41:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113c44:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x40000000
10113c4b:	00 00 40 
10113c4e:	e8 9d b3 fc ff       	call   0x100deff0
10113c53:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113c56:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
10113c5d:	74 13                	je     0x10113c72
10113c5f:	83 be 30 01 00 00 00 	cmp    DWORD PTR [esi+0x130],0x0
10113c66:	75 0a                	jne    0x10113c72
10113c68:	83 a7 00 25 00 00 f7 	and    DWORD PTR [edi+0x2500],0xfffffff7
10113c6f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113c72:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
10113c79:	74 16                	je     0x10113c91
10113c7b:	83 be 2c 01 00 00 00 	cmp    DWORD PTR [esi+0x12c],0x0
10113c82:	75 0d                	jne    0x10113c91
10113c84:	c7 87 b4 1e 00 00 00 	mov    DWORD PTR [edi+0x1eb4],0x0
10113c8b:	00 00 00 
10113c8e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113c91:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
10113c98:	74 0a                	je     0x10113ca4
10113c9a:	83 a7 00 25 00 00 ef 	and    DWORD PTR [edi+0x2500],0xffffffef
10113ca1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113ca4:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x100
10113cab:	01 00 00 
10113cae:	74 45                	je     0x10113cf5
10113cb0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113cb3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10113cb9:	6a 00                	push   0x0
10113cbb:	ff 35 f4 65 22 10    	push   DWORD PTR ds:0x102265f4
10113cc1:	6a 01                	push   0x1
10113cc3:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10113cc9:	6a 00                	push   0x0
10113ccb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113cd1:	6a 00                	push   0x0
10113cd3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113cd9:	68 96 24 1a 10       	push   0x101a2496
10113cde:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10113ce4:	6a 00                	push   0x0
10113ce6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113cec:	83 c4 20             	add    esp,0x20
10113cef:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10113cf5:	6a 00                	push   0x0
10113cf7:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
10113cfd:	e8 3e 3a f0 ff       	call   0x10017740
10113d02:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10113d05:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113d0a:	41                   	inc    ecx
10113d0b:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
10113d0e:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
10113d14:	0f 8e c6 fe ff ff    	jle    0x10113be0
10113d1a:	5f                   	pop    edi
10113d1b:	5e                   	pop    esi
10113d1c:	8b e5                	mov    esp,ebp
10113d1e:	5d                   	pop    ebp
10113d1f:	8b e3                	mov    esp,ebx
10113d21:	5b                   	pop    ebx
10113d22:	c2 10 00             	ret    0x10
10113d25:	8b 8e 24 01 00 00    	mov    ecx,DWORD PTR [esi+0x124]
10113d2b:	33 c0                	xor    eax,eax
10113d2d:	85 c9                	test   ecx,ecx
10113d2f:	0f 94 c0             	sete   al
10113d32:	89 86 24 01 00 00    	mov    DWORD PTR [esi+0x124],eax
10113d38:	85 c9                	test   ecx,ecx
10113d3a:	74 18                	je     0x10113d54
10113d3c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113d41:	8b 00                	mov    eax,DWORD PTR [eax]
10113d43:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
10113d49:	5f                   	pop    edi
10113d4a:	5e                   	pop    esi
10113d4b:	8b e5                	mov    esp,ebp
10113d4d:	5d                   	pop    ebp
10113d4e:	8b e3                	mov    esp,ebx
10113d50:	5b                   	pop    ebx
10113d51:	c2 10 00             	ret    0x10
10113d54:	8b 7b 08             	mov    edi,DWORD PTR [ebx+0x8]
10113d57:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
10113d5a:	85 ff                	test   edi,edi
10113d5c:	74 10                	je     0x10113d6e
10113d5e:	8b 07                	mov    eax,DWORD PTR [edi]
10113d60:	8b cf                	mov    ecx,edi
10113d62:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
10113d68:	ff d0                	call   eax
10113d6a:	85 c0                	test   eax,eax
10113d6c:	75 27                	jne    0x10113d95
10113d6e:	6a 01                	push   0x1
10113d70:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10113d76:	83 c4 04             	add    esp,0x4
10113d79:	85 c0                	test   eax,eax
10113d7b:	75 12                	jne    0x10113d8f
10113d7d:	50                   	push   eax
10113d7e:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10113d84:	83 c4 04             	add    esp,0x4
10113d87:	85 c0                	test   eax,eax
10113d89:	75 04                	jne    0x10113d8f
10113d8b:	33 ff                	xor    edi,edi
10113d8d:	eb 03                	jmp    0x10113d92
10113d8f:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
10113d92:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
10113d95:	8d 8e ec 00 00 00    	lea    ecx,[esi+0xec]
10113d9b:	57                   	push   edi
10113d9c:	e8 9f 39 f0 ff       	call   0x10017740
10113da1:	85 ff                	test   edi,edi
10113da3:	74 17                	je     0x10113dbc
10113da5:	8b 07                	mov    eax,DWORD PTR [edi]
10113da7:	8b cf                	mov    ecx,edi
10113da9:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
10113daf:	ff d0                	call   eax
10113db1:	85 c0                	test   eax,eax
10113db3:	74 07                	je     0x10113dbc
10113db5:	8b cf                	mov    ecx,edi
10113db7:	e8 94 1f fe ff       	call   0x100f5d50
10113dbc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113dc1:	f3 0f 10 86 04 01 00 	movss  xmm0,DWORD PTR [esi+0x104]
10113dc8:	00 
10113dc9:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113dcc:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10113dd0:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
10113dd6:	f3 0f 11 86 08 01 00 	movss  DWORD PTR [esi+0x108],xmm0
10113ddd:	00 
10113dde:	0f 57 c0             	xorps  xmm0,xmm0
10113de1:	89 81 fc 01 00 00    	mov    DWORD PTR [ecx+0x1fc],eax
10113de7:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
10113ded:	89 86 14 01 00 00    	mov    DWORD PTR [esi+0x114],eax
10113df3:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
10113df9:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
10113dfd:	85 c0                	test   eax,eax
10113dff:	0f 84 b5 00 00 00    	je     0x10113eba
10113e05:	80 b8 78 01 00 00 00 	cmp    BYTE PTR [eax+0x178],0x0
10113e0c:	0f 84 a8 00 00 00    	je     0x10113eba
10113e12:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113e15:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10113e1b:	6a 00                	push   0x0
10113e1d:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
10113e23:	6a 01                	push   0x1
10113e25:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10113e2b:	83 c4 0c             	add    esp,0xc
10113e2e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10113e35:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10113e3b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10113e42:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10113e48:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10113e4f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10113e55:	6a 00                	push   0x0
10113e57:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113e5d:	6a 01                	push   0x1
10113e5f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113e65:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10113e6b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113e6e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10113e74:	6a 00                	push   0x0
10113e76:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
10113e7c:	6a 01                	push   0x1
10113e7e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10113e84:	83 c4 18             	add    esp,0x18
10113e87:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
10113e8e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10113e94:	6a 00                	push   0x0
10113e96:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113e9c:	6a 00                	push   0x0
10113e9e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10113ea4:	83 c4 0c             	add    esp,0xc
10113ea7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10113ead:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113eb0:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
10113eb7:	00 b4 42 
10113eba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113ebd:	8d 8e f4 00 00 00    	lea    ecx,[esi+0xf4]
10113ec3:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10113eca:	74 13                	je     0x10113edf
10113ecc:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
10113ed2:	89 01                	mov    DWORD PTR [ecx],eax
10113ed4:	8b 86 f0 00 00 00    	mov    eax,DWORD PTR [esi+0xf0]
10113eda:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10113edd:	eb 1e                	jmp    0x10113efd
10113edf:	8b 06                	mov    eax,DWORD PTR [esi]
10113ee1:	8b ce                	mov    ecx,esi
10113ee3:	8b 80 dc 00 00 00    	mov    eax,DWORD PTR [eax+0xdc]
10113ee9:	ff d0                	call   eax
10113eeb:	50                   	push   eax
10113eec:	8d 8e f4 00 00 00    	lea    ecx,[esi+0xf4]
10113ef2:	e8 49 38 f0 ff       	call   0x10017740
10113ef7:	8d 8e f4 00 00 00    	lea    ecx,[esi+0xf4]
10113efd:	e8 7e 38 f0 ff       	call   0x10017780
10113f02:	85 c0                	test   eax,eax
10113f04:	75 1c                	jne    0x10113f22
10113f06:	50                   	push   eax
10113f07:	6a 05                	push   0x5
10113f09:	68 00 43 1e 10       	push   0x101e4300
10113f0e:	57                   	push   edi
10113f0f:	e8 fc 58 00 00       	call   0x10119810
10113f14:	83 c4 10             	add    esp,0x10
10113f17:	5f                   	pop    edi
10113f18:	5e                   	pop    esi
10113f19:	8b e5                	mov    esp,ebp
10113f1b:	5d                   	pop    ebp
10113f1c:	8b e3                	mov    esp,ebx
10113f1e:	5b                   	pop    ebx
10113f1f:	c2 10 00             	ret    0x10
10113f22:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113f25:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x200
10113f2c:	02 00 00 
10113f2f:	74 0f                	je     0x10113f40
10113f31:	68 a6 00 00 00       	push   0xa6
10113f36:	8b cf                	mov    ecx,edi
10113f38:	e8 13 01 fe ff       	call   0x100f4050
10113f3d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113f40:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10113f47:	74 09                	je     0x10113f52
10113f49:	6a 00                	push   0x0
10113f4b:	8b cf                	mov    ecx,edi
10113f4d:	e8 9e b0 fc ff       	call   0x100deff0
10113f52:	8b 8e 00 01 00 00    	mov    ecx,DWORD PTR [esi+0x100]
10113f58:	85 c9                	test   ecx,ecx
10113f5a:	74 1a                	je     0x10113f76
10113f5c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113f61:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10113f67:	03 c1                	add    eax,ecx
10113f69:	50                   	push   eax
10113f6a:	6a 00                	push   0x0
10113f6c:	e8 1f 46 00 00       	call   0x10118590
10113f71:	83 c4 08             	add    esp,0x8
10113f74:	eb 02                	jmp    0x10113f78
10113f76:	33 c0                	xor    eax,eax
10113f78:	89 86 fc 00 00 00    	mov    DWORD PTR [esi+0xfc],eax
10113f7e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113f83:	8b 8e fc 00 00 00    	mov    ecx,DWORD PTR [esi+0xfc]
10113f89:	8b 00                	mov    eax,DWORD PTR [eax]
10113f8b:	89 86 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],eax
10113f91:	85 c9                	test   ecx,ecx
10113f93:	74 3f                	je     0x10113fd4
10113f95:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10113f98:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
10113f9f:	00 
10113fa0:	0f 2e 45 d0          	ucomiss xmm0,DWORD PTR [ebp-0x30]
10113fa4:	9f                   	lahf
10113fa5:	f6 c4 44             	test   ah,0x44
10113fa8:	7b 08                	jnp    0x10113fb2
10113faa:	f3 0f 11 86 14 01 00 	movss  DWORD PTR [esi+0x114],xmm0
10113fb1:	00 
10113fb2:	8b 01                	mov    eax,DWORD PTR [ecx]
10113fb4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10113fba:	ff d0                	call   eax
10113fbc:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10113fbf:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10113fc4:	f3 0f 58 86 0c 01 00 	addss  xmm0,DWORD PTR [esi+0x10c]
10113fcb:	00 
10113fcc:	f3 0f 11 86 0c 01 00 	movss  DWORD PTR [esi+0x10c],xmm0
10113fd3:	00 
10113fd4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113fd7:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
10113fde:	0f 84 9d 00 00 00    	je     0x10114081
10113fe4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113fe7:	f3 0f 10 90 7c 01 00 	movss  xmm2,DWORD PTR [eax+0x17c]
10113fee:	00 
10113fef:	f3 0f 10 88 80 01 00 	movss  xmm1,DWORD PTR [eax+0x180]
10113ff6:	00 
10113ff7:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
10113ffe:	00 
10113fff:	f3 0f 58 50 0c       	addss  xmm2,DWORD PTR [eax+0xc]
10114004:	f3 0f 58 48 10       	addss  xmm1,DWORD PTR [eax+0x10]
10114009:	f3 0f 58 40 08       	addss  xmm0,DWORD PTR [eax+0x8]
1011400e:	8d 45 e8             	lea    eax,[ebp-0x18]
10114011:	50                   	push   eax
10114012:	56                   	push   esi
10114013:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
10114018:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1011401d:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
10114022:	e8 b9 5f 00 00       	call   0x10119fe0
10114027:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011402a:	83 c4 08             	add    esp,0x8
1011402d:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10114032:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114035:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1011403c:	f3 0f 11 40 50       	movss  DWORD PTR [eax+0x50],xmm0
10114041:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114044:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114047:	8b 40 54             	mov    eax,DWORD PTR [eax+0x54]
1011404a:	89 41 54             	mov    DWORD PTR [ecx+0x54],eax
1011404d:	8b 86 44 01 00 00    	mov    eax,DWORD PTR [esi+0x144]
10114053:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114056:	85 c0                	test   eax,eax
10114058:	74 09                	je     0x10114063
1011405a:	66 0f 6e c0          	movd   xmm0,eax
1011405e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10114061:	eb 04                	jmp    0x10114067
10114063:	0f 28 45 d0          	movaps xmm0,XMMWORD PTR [ebp-0x30]
10114067:	f3 0f 11 41 58       	movss  DWORD PTR [ecx+0x58],xmm0
1011406c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011406f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114072:	f3 0f 7e 40 20       	movq   xmm0,QWORD PTR [eax+0x20]
10114077:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
1011407c:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1011407f:	eb 16                	jmp    0x10114097
10114081:	0f 28 45 d0          	movaps xmm0,XMMWORD PTR [ebp-0x30]
10114085:	0f 14 c0             	unpcklps xmm0,xmm0
10114088:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1011408f:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
10114092:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10114097:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1011409a:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
101140a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101140a5:	85 c9                	test   ecx,ecx
101140a7:	0f 84 50 01 00 00    	je     0x101141fd
101140ad:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101140b3:	03 c1                	add    eax,ecx
101140b5:	50                   	push   eax
101140b6:	6a 00                	push   0x0
101140b8:	e8 d3 44 00 00       	call   0x10118590
101140bd:	83 c4 08             	add    esp,0x8
101140c0:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
101140c3:	85 c0                	test   eax,eax
101140c5:	0f 84 59 03 00 00    	je     0x10114424
101140cb:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
101140d1:	ba 01 00 00 00       	mov    edx,0x1
101140d6:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
101140d9:	39 91 90 00 00 00    	cmp    DWORD PTR [ecx+0x90],edx
101140df:	0f 8c 3f 03 00 00    	jl     0x10114424
101140e5:	52                   	push   edx
101140e6:	e8 95 55 00 00       	call   0x10119680
101140eb:	8b f8                	mov    edi,eax
101140ed:	83 c4 04             	add    esp,0x4
101140f0:	85 ff                	test   edi,edi
101140f2:	0f 84 e8 00 00 00    	je     0x101141e0
101140f8:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
101140fb:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
101140fe:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10114104:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10114107:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1011410d:	e8 6e 30 00 00       	call   0x10117180
10114112:	83 c4 08             	add    esp,0x8
10114115:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
1011411b:	56                   	push   esi
1011411c:	e8 1f 36 f0 ff       	call   0x10017740
10114121:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114124:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1011412b:	00 00 00 
1011412e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114131:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
10114138:	00 00 00 
1011413b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011413e:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x0
10114145:	00 00 00 
10114148:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011414b:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10114152:	74 0c                	je     0x10114160
10114154:	6a 00                	push   0x0
10114156:	8b cf                	mov    ecx,edi
10114158:	e8 93 ae fc ff       	call   0x100deff0
1011415d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114160:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
10114167:	74 0a                	je     0x10114173
10114169:	83 8f 00 25 00 00 08 	or     DWORD PTR [edi+0x2500],0x8
10114170:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114173:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x100
1011417a:	01 00 00 
1011417d:	74 45                	je     0x101141c4
1011417f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114182:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10114188:	6a 00                	push   0x0
1011418a:	ff 35 f4 65 22 10    	push   DWORD PTR ds:0x102265f4
10114190:	6a 01                	push   0x1
10114192:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10114198:	6a 01                	push   0x1
1011419a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101141a0:	6a 01                	push   0x1
101141a2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101141a8:	68 96 24 1a 10       	push   0x101a2496
101141ad:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
101141b3:	6a 00                	push   0x0
101141b5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101141bb:	83 c4 20             	add    esp,0x20
101141be:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
101141c4:	56                   	push   esi
101141c5:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
101141cb:	e8 70 35 f0 ff       	call   0x10017740
101141d0:	80 bf 78 22 00 00 00 	cmp    BYTE PTR [edi+0x2278],0x0
101141d7:	74 07                	je     0x101141e0
101141d9:	8b cf                	mov    ecx,edi
101141db:	e8 b0 1a fe ff       	call   0x100f5c90
101141e0:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
101141e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101141e8:	42                   	inc    edx
101141e9:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
101141ec:	3b 90 90 00 00 00    	cmp    edx,DWORD PTR [eax+0x90]
101141f2:	0f 8e ed fe ff ff    	jle    0x101140e5
101141f8:	e9 24 02 00 00       	jmp    0x10114421
101141fd:	b9 01 00 00 00       	mov    ecx,0x1
10114202:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
10114205:	39 88 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ecx
1011420b:	0f 8c 13 02 00 00    	jl     0x10114424
10114211:	51                   	push   ecx
10114212:	e8 69 54 00 00       	call   0x10119680
10114217:	8b f8                	mov    edi,eax
10114219:	83 c4 04             	add    esp,0x4
1011421c:	85 ff                	test   edi,edi
1011421e:	0f 84 e5 01 00 00    	je     0x10114409
10114224:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114227:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1011422d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10114230:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10114236:	e8 45 2f 00 00       	call   0x10117180
1011423b:	83 c4 08             	add    esp,0x8
1011423e:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
10114244:	56                   	push   esi
10114245:	e8 f6 34 f0 ff       	call   0x10017740
1011424a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011424d:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10114254:	00 00 00 
10114257:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011425a:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
10114261:	00 00 00 
10114264:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114267:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x0
1011426e:	00 00 00 
10114271:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114274:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1011427b:	74 0c                	je     0x10114289
1011427d:	6a 00                	push   0x0
1011427f:	8b cf                	mov    ecx,edi
10114281:	e8 6a ad fc ff       	call   0x100deff0
10114286:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114289:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x800
10114290:	08 00 00 
10114293:	0f 84 c4 00 00 00    	je     0x1011435d
10114299:	83 bf ac 05 00 00 00 	cmp    DWORD PTR [edi+0x5ac],0x0
101142a0:	0f 84 b7 00 00 00    	je     0x1011435d
101142a6:	8b 07                	mov    eax,DWORD PTR [edi]
101142a8:	8b cf                	mov    ecx,edi
101142aa:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
101142b0:	ff d0                	call   eax
101142b2:	85 c0                	test   eax,eax
101142b4:	0f 84 a3 00 00 00    	je     0x1011435d
101142ba:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
101142c0:	e8 3b 56 00 00       	call   0x10119900
101142c5:	83 c4 04             	add    esp,0x4
101142c8:	c7 87 ac 05 00 00 00 	mov    DWORD PTR [edi+0x5ac],0x0
101142cf:	00 00 00 
101142d2:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
101142d8:	6a 00                	push   0x0
101142da:	e8 61 34 f0 ff       	call   0x10017740
101142df:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101142e2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
101142e8:	6a 00                	push   0x0
101142ea:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
101142f0:	6a 01                	push   0x1
101142f2:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
101142f8:	6a 00                	push   0x0
101142fa:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10114300:	6a 00                	push   0x0
10114302:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10114308:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1011430e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114311:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10114317:	6a 00                	push   0x0
10114319:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1011431f:	6a 01                	push   0x1
10114321:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10114327:	83 c4 24             	add    esp,0x24
1011432a:	c7 04 24 00 00 48 42 	mov    DWORD PTR [esp],0x42480000
10114331:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10114337:	6a 00                	push   0x0
10114339:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1011433f:	6a 00                	push   0x0
10114341:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10114347:	83 c4 0c             	add    esp,0xc
1011434a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10114350:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114353:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1011435a:	00 b4 42 
1011435d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114360:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
10114367:	74 0a                	je     0x10114373
10114369:	83 8f 00 25 00 00 08 	or     DWORD PTR [edi+0x2500],0x8
10114370:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114373:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
1011437a:	74 0d                	je     0x10114389
1011437c:	c7 87 b4 1e 00 00 01 	mov    DWORD PTR [edi+0x1eb4],0x1
10114383:	00 00 00 
10114386:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114389:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
10114390:	74 07                	je     0x10114399
10114392:	83 8f 00 25 00 00 10 	or     DWORD PTR [edi+0x2500],0x10
10114399:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011439c:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x100
101143a3:	01 00 00 
101143a6:	74 45                	je     0x101143ed
101143a8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101143ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
101143b1:	6a 00                	push   0x0
101143b3:	ff 35 f4 65 22 10    	push   DWORD PTR ds:0x102265f4
101143b9:	6a 01                	push   0x1
101143bb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
101143c1:	6a 01                	push   0x1
101143c3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101143c9:	6a 01                	push   0x1
101143cb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101143d1:	68 96 24 1a 10       	push   0x101a2496
101143d6:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
101143dc:	6a 00                	push   0x0
101143de:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101143e4:	83 c4 20             	add    esp,0x20
101143e7:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
101143ed:	56                   	push   esi
101143ee:	8d 8f 48 23 00 00    	lea    ecx,[edi+0x2348]
101143f4:	e8 47 33 f0 ff       	call   0x10017740
101143f9:	80 bf 78 22 00 00 00 	cmp    BYTE PTR [edi+0x2278],0x0
10114400:	74 07                	je     0x10114409
10114402:	8b cf                	mov    ecx,edi
10114404:	e8 87 18 fe ff       	call   0x100f5c90
10114409:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
1011440c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114411:	41                   	inc    ecx
10114412:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
10114415:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
1011441b:	0f 8e f0 fd ff ff    	jle    0x10114211
10114421:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
10114424:	8b 8e 4c 01 00 00    	mov    ecx,DWORD PTR [esi+0x14c]
1011442a:	85 c9                	test   ecx,ecx
1011442c:	0f 84 8c 00 00 00    	je     0x101144be
10114432:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114437:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011443d:	03 c1                	add    eax,ecx
1011443f:	50                   	push   eax
10114440:	6a 00                	push   0x0
10114442:	e8 49 41 00 00       	call   0x10118590
10114447:	83 c4 08             	add    esp,0x8
1011444a:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
1011444d:	85 c0                	test   eax,eax
1011444f:	74 6d                	je     0x101144be
10114451:	8d 8e ec 00 00 00    	lea    ecx,[esi+0xec]
10114457:	e8 44 33 f0 ff       	call   0x100177a0
1011445c:	8b c8                	mov    ecx,eax
1011445e:	8b 10                	mov    edx,DWORD PTR [eax]
10114460:	8b 92 d0 00 00 00    	mov    edx,DWORD PTR [edx+0xd0]
10114466:	ff d2                	call   edx
10114468:	85 c0                	test   eax,eax
1011446a:	74 52                	je     0x101144be
1011446c:	8d 8e ec 00 00 00    	lea    ecx,[esi+0xec]
10114472:	e8 29 33 f0 ff       	call   0x100177a0
10114477:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011447a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10114480:	6a 00                	push   0x0
10114482:	ff 35 18 66 22 10    	push   DWORD PTR ds:0x10226618
10114488:	6a 01                	push   0x1
1011448a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10114490:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
10114493:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10114496:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1011449c:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
101144a2:	50                   	push   eax
101144a3:	ff 15 14 30 22 10    	call   DWORD PTR ds:0x10223014
101144a9:	ff b6 50 01 00 00    	push   DWORD PTR [esi+0x150]
101144af:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
101144b5:	83 c4 1c             	add    esp,0x1c
101144b8:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
101144be:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101144c1:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
101144c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101144cc:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
101144d2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101144d5:	51                   	push   ecx
101144d6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
101144dc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
101144e2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101144e5:	83 c4 04             	add    esp,0x4
101144e8:	8b ce                	mov    ecx,esi
101144ea:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
101144f1:	00 00 00 
101144f4:	8b 06                	mov    eax,DWORD PTR [esi]
101144f6:	c7 46 78 30 af 10 10 	mov    DWORD PTR [esi+0x78],0x1010af30
101144fd:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10114504:	ff 50 08             	call   DWORD PTR [eax+0x8]
10114507:	8d 8e ec 00 00 00    	lea    ecx,[esi+0xec]
1011450d:	e8 8e 32 f0 ff       	call   0x100177a0
10114512:	8b ce                	mov    ecx,esi
10114514:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10114517:	f3 0f 7e 40 74       	movq   xmm0,QWORD PTR [eax+0x74]
1011451c:	66 0f d6 86 38 01 00 	movq   QWORD PTR [esi+0x138],xmm0
10114523:	00 
10114524:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
10114527:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
1011452d:	c7 86 10 01 00 00 00 	mov    DWORD PTR [esi+0x110],0x0
10114534:	00 00 00 
10114537:	e8 34 a0 ff ff       	call   0x1010e570
1011453c:	5f                   	pop    edi
1011453d:	5e                   	pop    esi
1011453e:	8b e5                	mov    esp,ebp
10114540:	5d                   	pop    ebp
10114541:	8b e3                	mov    esp,ebx
10114543:	5b                   	pop    ebx
10114544:	c2 10 00             	ret    0x10
