
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2d10 <.text+0xc1d10>:
100c2d10:	55                   	push   ebp
100c2d11:	8b ec                	mov    ebp,esp
100c2d13:	83 e4 f8             	and    esp,0xfffffff8
100c2d16:	83 ec 1c             	sub    esp,0x1c
100c2d19:	53                   	push   ebx
100c2d1a:	56                   	push   esi
100c2d1b:	57                   	push   edi
100c2d1c:	8b f9                	mov    edi,ecx
100c2d1e:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c2d21:	8b 01                	mov    eax,DWORD PTR [ecx]
100c2d23:	83 e8 02             	sub    eax,0x2
100c2d26:	74 11                	je     0x100c2d39
100c2d28:	51                   	push   ecx
100c2d29:	8b cf                	mov    ecx,edi
100c2d2b:	e8 e0 c5 ff ff       	call   0x100bf310
100c2d30:	5f                   	pop    edi
100c2d31:	5e                   	pop    esi
100c2d32:	5b                   	pop    ebx
100c2d33:	8b e5                	mov    esp,ebp
100c2d35:	5d                   	pop    ebp
100c2d36:	c2 04 00             	ret    0x4
100c2d39:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2d3c:	0f 57 c9             	xorps  xmm1,xmm1
100c2d3f:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100c2d46:	fd ff ff 
100c2d49:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2d4c:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
100c2d51:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
100c2d56:	f3 0f 58 d9          	addss  xmm3,xmm1
100c2d5a:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100c2d5f:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100c2d63:	f3 0f 58 15 90 13 1a 	addss  xmm2,DWORD PTR ds:0x101a1390
100c2d6a:	10 
100c2d6b:	f3 0f 58 c1          	addss  xmm0,xmm1
100c2d6f:	50                   	push   eax
100c2d70:	57                   	push   edi
100c2d71:	f3 0f 11 5c 24 28    	movss  DWORD PTR [esp+0x28],xmm3
100c2d77:	f3 0f 11 54 24 2c    	movss  DWORD PTR [esp+0x2c],xmm2
100c2d7d:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
100c2d83:	e8 58 72 05 00       	call   0x10119fe0
100c2d88:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2d8b:	83 c0 50             	add    eax,0x50
100c2d8e:	50                   	push   eax
100c2d8f:	e8 8c 65 05 00       	call   0x10119320
100c2d94:	83 c4 0c             	add    esp,0xc
100c2d97:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100c2d9d:	e8 de 49 f5 ff       	call   0x10017780
100c2da2:	85 c0                	test   eax,eax
100c2da4:	0f 84 92 01 00 00    	je     0x100c2f3c
100c2daa:	a1 d8 2e 22 10       	mov    eax,ds:0x10222ed8
100c2daf:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100c2db5:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100c2dbc:	10 
100c2dbd:	f3 0f 5f 40 0c       	maxss  xmm0,DWORD PTR [eax+0xc]
100c2dc2:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
100c2dc8:	e8 d3 49 f5 ff       	call   0x100177a0
100c2dcd:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100c2dd3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100c2dd6:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
100c2ddd:	00 
100c2dde:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100c2de4:	e8 b7 49 f5 ff       	call   0x100177a0
100c2de9:	f3 0f 10 0d e4 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee4
100c2df0:	10 
100c2df1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100c2df4:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100c2df9:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
100c2dff:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2e02:	f3 0f 5c 40 10       	subss  xmm0,DWORD PTR [eax+0x10]
100c2e07:	f3 0f 5f c8          	maxss  xmm1,xmm0
100c2e0b:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100c2e11:	f3 0f 58 c0          	addss  xmm0,xmm0
100c2e15:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c2e19:	0f 5a c1             	cvtps2pd xmm0,xmm1
100c2e1c:	0f 57 c9             	xorps  xmm1,xmm1
100c2e1f:	66 0f 2e c8          	ucomisd xmm1,xmm0
100c2e23:	77 06                	ja     0x100c2e2b
100c2e25:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100c2e29:	eb 05                	jmp    0x100c2e30
100c2e2b:	e8 60 90 0a 00       	call   0x1016be90
100c2e30:	0f 57 d2             	xorps  xmm2,xmm2
100c2e33:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100c2e39:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100c2e3d:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
100c2e43:	e8 58 49 f5 ff       	call   0x100177a0
100c2e48:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
100c2e4e:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100c2e51:	e8 4a 49 f5 ff       	call   0x100177a0
100c2e56:	f3 0f 10 64 24 10    	movss  xmm4,DWORD PTR [esp+0x10]
100c2e5c:	0f 28 c4             	movaps xmm0,xmm4
100c2e5f:	f2 0f 10 0d 78 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e78
100c2e66:	10 
100c2e67:	f3 0f 5e 44 24 18    	divss  xmm0,DWORD PTR [esp+0x18]
100c2e6d:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100c2e70:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2e73:	f3 0f 10 59 08       	movss  xmm3,DWORD PTR [ecx+0x8]
100c2e78:	0f 5a c0             	cvtps2pd xmm0,xmm0
100c2e7b:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
100c2e80:	f2 0f 5e c8          	divsd  xmm1,xmm0
100c2e84:	f3 0f 58 9e 78 01 00 	addss  xmm3,DWORD PTR [esi+0x178]
100c2e8b:	00 
100c2e8c:	f3 0f 58 96 7c 01 00 	addss  xmm2,DWORD PTR [esi+0x17c]
100c2e93:	00 
100c2e94:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100c2e98:	f3 0f 5c 58 08       	subss  xmm3,DWORD PTR [eax+0x8]
100c2e9d:	f3 0f 5c 50 0c       	subss  xmm2,DWORD PTR [eax+0xc]
100c2ea2:	f3 0f 59 d8          	mulss  xmm3,xmm0
100c2ea6:	f3 0f 59 d0          	mulss  xmm2,xmm0
100c2eaa:	0f 28 c3             	movaps xmm0,xmm3
100c2ead:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
100c2eb3:	f3 0f 59 c3          	mulss  xmm0,xmm3
100c2eb7:	0f 28 ca             	movaps xmm1,xmm2
100c2eba:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100c2ec0:	f3 0f 59 ca          	mulss  xmm1,xmm2
100c2ec4:	f3 0f 58 c8          	addss  xmm1,xmm0
100c2ec8:	0f 28 c4             	movaps xmm0,xmm4
100c2ecb:	f3 0f 59 c4          	mulss  xmm0,xmm4
100c2ecf:	f3 0f 58 c8          	addss  xmm1,xmm0
100c2ed3:	0f 5a c1             	cvtps2pd xmm0,xmm1
100c2ed6:	0f 57 c9             	xorps  xmm1,xmm1
100c2ed9:	66 0f 2e c8          	ucomisd xmm1,xmm0
100c2edd:	77 06                	ja     0x100c2ee5
100c2edf:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100c2ee3:	eb 05                	jmp    0x100c2eea
100c2ee5:	e8 a6 8f 0a 00       	call   0x1016be90
100c2eea:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100c2eee:	0f 2f 05 c0 58 1d 10 	comiss xmm0,DWORD PTR ds:0x101d58c0
100c2ef5:	76 7f                	jbe    0x100c2f76
100c2ef7:	f2 0f 10 0d b8 58 1d 	movsd  xmm1,QWORD PTR ds:0x101d58b8
100c2efe:	10 
100c2eff:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
100c2f03:	f2 0f 5e c8          	divsd  xmm1,xmm0
100c2f07:	66 0f 5a c9          	cvtpd2ps xmm1,xmm1
100c2f0b:	0f 28 c1             	movaps xmm0,xmm1
100c2f0e:	f3 0f 59 44 24 10    	mulss  xmm0,DWORD PTR [esp+0x10]
100c2f14:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100c2f1a:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100c2f20:	f3 0f 59 c1          	mulss  xmm0,xmm1
100c2f24:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
100c2f2a:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100c2f30:	f3 0f 59 c1          	mulss  xmm0,xmm1
100c2f34:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100c2f3a:	eb 3a                	jmp    0x100c2f76
100c2f3c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c2f41:	f3 0f 10 05 34 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f34
100c2f48:	10 
100c2f49:	f3 0f 10 48 3c       	movss  xmm1,DWORD PTR [eax+0x3c]
100c2f4e:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c2f52:	f3 0f 11 4c 24 10    	movss  DWORD PTR [esp+0x10],xmm1
100c2f58:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100c2f5d:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c2f61:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
100c2f67:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100c2f6c:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c2f70:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
100c2f76:	6a 02                	push   0x2
100c2f78:	6a 00                	push   0x0
100c2f7a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c2f80:	8b d8                	mov    ebx,eax
100c2f82:	83 c4 08             	add    esp,0x8
100c2f85:	85 db                	test   ebx,ebx
100c2f87:	74 40                	je     0x100c2fc9
100c2f89:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100c2f8c:	8b 07                	mov    eax,DWORD PTR [edi]
100c2f8e:	8b b1 0c 02 00 00    	mov    esi,DWORD PTR [ecx+0x20c]
100c2f94:	8b cf                	mov    ecx,edi
100c2f96:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c2f9c:	50                   	push   eax
100c2f9d:	8b 07                	mov    eax,DWORD PTR [edi]
100c2f9f:	6a 00                	push   0x0
100c2fa1:	51                   	push   ecx
100c2fa2:	8b cf                	mov    ecx,edi
100c2fa4:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c2fab:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c2fb1:	ff d0                	call   eax
100c2fb3:	51                   	push   ecx
100c2fb4:	d9 1c 24             	fstp   DWORD PTR [esp]
100c2fb7:	ff 34 9d 78 77 21 10 	push   DWORD PTR [ebx*4+0x10217778]
100c2fbe:	6a 02                	push   0x2
100c2fc0:	56                   	push   esi
100c2fc1:	e8 2a 9a 03 00       	call   0x100fc9f0
100c2fc6:	83 c4 1c             	add    esp,0x1c
100c2fc9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c2fcc:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100c2fd2:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
100c2fd8:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
100c2fdd:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100c2fe3:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
100c2fe8:	f3 0f 11 50 28       	movss  DWORD PTR [eax+0x28],xmm2
100c2fed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100c2ff2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100c2ff6:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
100c2ffd:	10 
100c2ffe:	f3 0f 11 87 08 03 00 	movss  DWORD PTR [edi+0x308],xmm0
100c3005:	00 
100c3006:	5f                   	pop    edi
100c3007:	5e                   	pop    esi
100c3008:	5b                   	pop    ebx
100c3009:	8b e5                	mov    esp,ebp
100c300b:	5d                   	pop    ebp
100c300c:	c2 04 00             	ret    0x4
