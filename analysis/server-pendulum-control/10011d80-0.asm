
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011d80 <.text+0x10d80>:
10011d80:	55                   	push   ebp
10011d81:	8b ec                	mov    ebp,esp
10011d83:	51                   	push   ecx
10011d84:	56                   	push   esi
10011d85:	8b f1                	mov    esi,ecx
10011d87:	57                   	push   edi
10011d88:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10011d8b:	8d be f4 00 00 00    	lea    edi,[esi+0xf4]
10011d91:	57                   	push   edi
10011d92:	8d 42 50             	lea    eax,[edx+0x50]
10011d95:	50                   	push   eax
10011d96:	ff b2 a4 01 00 00    	push   DWORD PTR [edx+0x1a4]
10011d9c:	e8 1f 00 0f 00       	call   0x10101dc0
10011da1:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10011da4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10011da9:	0f 57 d2             	xorps  xmm2,xmm2
10011dac:	83 c4 0c             	add    esp,0xc
10011daf:	0f 2f c2             	comiss xmm0,xmm2
10011db2:	76 26                	jbe    0x10011dda
10011db4:	f3 0f 10 8e dc 00 00 	movss  xmm1,DWORD PTR [esi+0xdc]
10011dbb:	00 
10011dbc:	0f 2f ca             	comiss xmm1,xmm2
10011dbf:	76 19                	jbe    0x10011dda
10011dc1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011dc4:	f3 0f 59 0d cc 1d 1a 	mulss  xmm1,DWORD PTR ds:0x101a1dcc
10011dcb:	10 
10011dcc:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
10011dd3:	00 
10011dd4:	f3 0f 5c c1          	subss  xmm0,xmm1
10011dd8:	eb 1b                	jmp    0x10011df5
10011dda:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
10011de1:	00 
10011de2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011de5:	f3 0f 59 05 cc 1d 1a 	mulss  xmm0,DWORD PTR ds:0x101a1dcc
10011dec:	10 
10011ded:	f3 0f 58 80 fc 01 00 	addss  xmm0,DWORD PTR [eax+0x1fc]
10011df4:	00 
10011df5:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
10011dfc:	00 
10011dfd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011e00:	f3 0f 10 86 ec 00 00 	movss  xmm0,DWORD PTR [esi+0xec]
10011e07:	00 
10011e08:	f3 0f 10 88 fc 01 00 	movss  xmm1,DWORD PTR [eax+0x1fc]
10011e0f:	00 
10011e10:	0f 2f c8             	comiss xmm1,xmm0
10011e13:	77 0c                	ja     0x10011e21
10011e15:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
10011e1c:	0f 2f c1             	comiss xmm0,xmm1
10011e1f:	76 08                	jbe    0x10011e29
10011e21:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
10011e28:	00 
10011e29:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011e2c:	83 ec 0c             	sub    esp,0xc
10011e2f:	8b cc                	mov    ecx,esp
10011e31:	f3 0f 10 98 fc 01 00 	movss  xmm3,DWORD PTR [eax+0x1fc]
10011e38:	00 
10011e39:	f3 0f 10 50 48       	movss  xmm2,DWORD PTR [eax+0x48]
10011e3e:	f3 0f 10 48 4c       	movss  xmm1,DWORD PTR [eax+0x4c]
10011e43:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
10011e48:	f3 0f 59 d3          	mulss  xmm2,xmm3
10011e4c:	56                   	push   esi
10011e4d:	f3 0f 59 cb          	mulss  xmm1,xmm3
10011e51:	f3 0f 59 c3          	mulss  xmm0,xmm3
10011e55:	f3 0f 11 51 04       	movss  DWORD PTR [ecx+0x4],xmm2
10011e5a:	f3 0f 11 49 08       	movss  DWORD PTR [ecx+0x8],xmm1
10011e5f:	f3 0f 11 01          	movss  DWORD PTR [ecx],xmm0
10011e63:	e8 28 2d 0b 00       	call   0x100c4b90
10011e68:	8b 06                	mov    eax,DWORD PTR [esi]
10011e6a:	83 c4 0c             	add    esp,0xc
10011e6d:	8b ce                	mov    ecx,esi
10011e6f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10011e76:	ff 50 08             	call   DWORD PTR [eax+0x8]
10011e79:	f3 0f 10 8e e8 00 00 	movss  xmm1,DWORD PTR [esi+0xe8]
10011e80:	00 
10011e81:	0f 57 c0             	xorps  xmm0,xmm0
10011e84:	0f 2e c8             	ucomiss xmm1,xmm0
10011e87:	c7 46 78 80 1d 01 10 	mov    DWORD PTR [esi+0x78],0x10011d80
10011e8e:	9f                   	lahf
10011e8f:	f6 c4 44             	test   ah,0x44
10011e92:	0f 8b d1 00 00 00    	jnp    0x10011f69
10011e98:	f3 0f 10 96 f0 00 00 	movss  xmm2,DWORD PTR [esi+0xf0]
10011e9f:	00 
10011ea0:	0f 28 c2             	movaps xmm0,xmm2
10011ea3:	f3 0f 59 c1          	mulss  xmm0,xmm1
10011ea7:	f3 0f 59 05 cc 1d 1a 	mulss  xmm0,DWORD PTR ds:0x101a1dcc
10011eae:	10 
10011eaf:	f3 0f 5c d0          	subss  xmm2,xmm0
10011eb3:	f2 0f 10 05 08 47 1a 	movsd  xmm0,QWORD PTR ds:0x101a4708
10011eba:	10 
10011ebb:	0f 5a ca             	cvtps2pd xmm1,xmm2
10011ebe:	f3 0f 11 96 f0 00 00 	movss  DWORD PTR [esi+0xf0],xmm2
10011ec5:	00 
10011ec6:	66 0f 2f c1          	comisd xmm0,xmm1
10011eca:	76 79                	jbe    0x10011f45
10011ecc:	8b 07                	mov    eax,DWORD PTR [edi]
10011ece:	83 ec 0c             	sub    esp,0xc
10011ed1:	8b cc                	mov    ecx,esp
10011ed3:	56                   	push   esi
10011ed4:	89 01                	mov    DWORD PTR [ecx],eax
10011ed6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10011ed9:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10011edc:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
10011edf:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10011ee2:	e8 f9 29 0b 00       	call   0x100c48e0
10011ee7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011eea:	68 b8 41 1a 10       	push   0x101a41b8
10011eef:	6a 01                	push   0x1
10011ef1:	c7 80 fc 01 00 00 00 	mov    DWORD PTR [eax+0x1fc],0x0
10011ef8:	00 00 00 
10011efb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10011f01:	83 c4 18             	add    esp,0x18
10011f04:	8b ce                	mov    ecx,esi
10011f06:	e8 c5 5b 00 00       	call   0x10017ad0
10011f0b:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
10011f12:	10 
10011f13:	83 ec 0c             	sub    esp,0xc
10011f16:	8b c4                	mov    eax,esp
10011f18:	56                   	push   esi
10011f19:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10011f1d:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
10011f24:	10 
10011f25:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10011f2a:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
10011f31:	10 
10011f32:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10011f37:	e8 54 2c 0b 00       	call   0x100c4b90
10011f3c:	83 c4 10             	add    esp,0x10
10011f3f:	5f                   	pop    edi
10011f40:	5e                   	pop    esi
10011f41:	8b e5                	mov    esp,ebp
10011f43:	5d                   	pop    ebp
10011f44:	c3                   	ret
10011f45:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011f48:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
10011f4f:	00 
10011f50:	0f 2f c2             	comiss xmm0,xmm2
10011f53:	77 0c                	ja     0x10011f61
10011f55:	0f 57 15 e0 13 1a 10 	xorps  xmm2,XMMWORD PTR ds:0x101a13e0
10011f5c:	0f 2f d0             	comiss xmm2,xmm0
10011f5f:	76 08                	jbe    0x10011f69
10011f61:	f3 0f 11 90 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm2
10011f68:	00 
10011f69:	5f                   	pop    edi
10011f6a:	5e                   	pop    esi
10011f6b:	8b e5                	mov    esp,ebp
10011f6d:	5d                   	pop    ebp
10011f6e:	c3                   	ret
