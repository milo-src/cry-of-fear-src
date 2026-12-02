
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070c30 <.text+0x6fc30>:
10070c30:	55                   	push   ebp
10070c31:	8b ec                	mov    ebp,esp
10070c33:	83 e4 f0             	and    esp,0xfffffff0
10070c36:	83 ec 28             	sub    esp,0x28
10070c39:	56                   	push   esi
10070c3a:	8b f1                	mov    esi,ecx
10070c3c:	57                   	push   edi
10070c3d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070c40:	f6 81 18 01 00 00 80 	test   BYTE PTR [ecx+0x118],0x80
10070c47:	0f 85 94 02 00 00    	jne    0x10070ee1
10070c4d:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
10070c54:	00 
10070c55:	0f 57 c9             	xorps  xmm1,xmm1
10070c58:	0f 2e c1             	ucomiss xmm0,xmm1
10070c5b:	9f                   	lahf
10070c5c:	f6 c4 44             	test   ah,0x44
10070c5f:	7b 0d                	jnp    0x10070c6e
10070c61:	83 be 80 03 00 00 03 	cmp    DWORD PTR [esi+0x380],0x3
10070c68:	0f 84 73 02 00 00    	je     0x10070ee1
10070c6e:	8b 7d 14             	mov    edi,DWORD PTR [ebp+0x14]
10070c71:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10070c78:	10 
10070c79:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
10070c7f:	83 ff 02             	cmp    edi,0x2
10070c82:	0f 85 80 01 00 00    	jne    0x10070e08
10070c88:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10070c8b:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
10070c92:	10 
10070c93:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
10070c98:	f3 0f 10 59 0c       	movss  xmm3,DWORD PTR [ecx+0xc]
10070c9d:	f3 0f 10 80 d0 00 00 	movss  xmm0,DWORD PTR [eax+0xd0]
10070ca4:	00 
10070ca5:	f3 0f 58 80 c4 00 00 	addss  xmm0,DWORD PTR [eax+0xc4]
10070cac:	00 
10070cad:	f3 0f 10 61 10       	movss  xmm4,DWORD PTR [ecx+0x10]
10070cb2:	f3 0f 59 c1          	mulss  xmm0,xmm1
10070cb6:	f3 0f 5c d0          	subss  xmm2,xmm0
10070cba:	f3 0f 10 80 d4 00 00 	movss  xmm0,DWORD PTR [eax+0xd4]
10070cc1:	00 
10070cc2:	f3 0f 58 80 c8 00 00 	addss  xmm0,DWORD PTR [eax+0xc8]
10070cc9:	00 
10070cca:	0f 29 54 24 20       	movaps XMMWORD PTR [esp+0x20],xmm2
10070ccf:	f3 0f 59 c1          	mulss  xmm0,xmm1
10070cd3:	f3 0f 5c d8          	subss  xmm3,xmm0
10070cd7:	f3 0f 10 80 d8 00 00 	movss  xmm0,DWORD PTR [eax+0xd8]
10070cde:	00 
10070cdf:	f3 0f 58 80 cc 00 00 	addss  xmm0,DWORD PTR [eax+0xcc]
10070ce6:	00 
10070ce7:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
10070ced:	f3 0f 59 c1          	mulss  xmm0,xmm1
10070cf1:	0f 28 cb             	movaps xmm1,xmm3
10070cf4:	f3 0f 59 cb          	mulss  xmm1,xmm3
10070cf8:	f3 0f 5c e0          	subss  xmm4,xmm0
10070cfc:	0f 28 c2             	movaps xmm0,xmm2
10070cff:	f3 0f 59 c2          	mulss  xmm0,xmm2
10070d03:	f3 0f 58 c8          	addss  xmm1,xmm0
10070d07:	f3 0f 11 64 24 1c    	movss  DWORD PTR [esp+0x1c],xmm4
10070d0d:	0f 28 c4             	movaps xmm0,xmm4
10070d10:	f3 0f 59 c4          	mulss  xmm0,xmm4
10070d14:	f3 0f 58 c8          	addss  xmm1,xmm0
10070d18:	0f 5a c1             	cvtps2pd xmm0,xmm1
10070d1b:	0f 57 c9             	xorps  xmm1,xmm1
10070d1e:	66 0f 2e c8          	ucomisd xmm1,xmm0
10070d22:	77 06                	ja     0x10070d2a
10070d24:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10070d28:	eb 05                	jmp    0x10070d2f
10070d2a:	e8 61 b1 0f 00       	call   0x1016be90
10070d2f:	0f 57 c9             	xorps  xmm1,xmm1
10070d32:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10070d36:	0f 57 c0             	xorps  xmm0,xmm0
10070d39:	0f 2e c8             	ucomiss xmm1,xmm0
10070d3c:	9f                   	lahf
10070d3d:	f6 c4 44             	test   ah,0x44
10070d40:	7a 10                	jp     0x10070d52
10070d42:	0f 57 c9             	xorps  xmm1,xmm1
10070d45:	0f 29 4c 24 20       	movaps XMMWORD PTR [esp+0x20],xmm1
10070d4a:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
10070d50:	eb 3a                	jmp    0x10070d8c
10070d52:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10070d59:	10 
10070d5a:	f3 0f 5e c1          	divss  xmm0,xmm1
10070d5e:	0f 28 4c 24 20       	movaps xmm1,XMMWORD PTR [esp+0x20]
10070d63:	f3 0f 59 c8          	mulss  xmm1,xmm0
10070d67:	0f 29 4c 24 20       	movaps XMMWORD PTR [esp+0x20],xmm1
10070d6c:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10070d72:	f3 0f 59 c8          	mulss  xmm1,xmm0
10070d76:	f3 0f 11 4c 24 14    	movss  DWORD PTR [esp+0x14],xmm1
10070d7c:	f3 0f 10 4c 24 1c    	movss  xmm1,DWORD PTR [esp+0x1c]
10070d82:	f3 0f 59 c8          	mulss  xmm1,xmm0
10070d86:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
10070d8c:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10070d91:	51                   	push   ecx
10070d92:	8b ce                	mov    ecx,esi
10070d94:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10070d99:	e8 02 70 01 00       	call   0x10087da0
10070d9e:	0f 28 54 24 20       	movaps xmm2,XMMWORD PTR [esp+0x20]
10070da3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070da6:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
10070dac:	f3 0f 10 5c 24 14    	movss  xmm3,DWORD PTR [esp+0x14]
10070db2:	d9 5c 24 1c          	fstp   DWORD PTR [esp+0x1c]
10070db6:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
10070dbc:	f3 0f 59 d0          	mulss  xmm2,xmm0
10070dc0:	f3 0f 59 c8          	mulss  xmm1,xmm0
10070dc4:	f3 0f 58 51 20       	addss  xmm2,DWORD PTR [ecx+0x20]
10070dc9:	f3 0f 59 d8          	mulss  xmm3,xmm0
10070dcd:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10070dd2:	f3 0f 58 49 28       	addss  xmm1,DWORD PTR [ecx+0x28]
10070dd7:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
10070ddc:	0f 5a c0             	cvtps2pd xmm0,xmm0
10070ddf:	f3 0f 11 4c 24 28    	movss  DWORD PTR [esp+0x28],xmm1
10070de5:	0f 57 c9             	xorps  xmm1,xmm1
10070de8:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
10070def:	10 
10070df0:	8b 44 24 28          	mov    eax,DWORD PTR [esp+0x28]
10070df4:	0f 14 d3             	unpcklps xmm2,xmm3
10070df7:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
10070dfc:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10070dff:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070e02:	66 0f 5a d0          	cvtpd2ps xmm2,xmm0
10070e06:	eb 05                	jmp    0x10070e0d
10070e08:	f3 0f 10 55 10       	movss  xmm2,DWORD PTR [ebp+0x10]
10070e0d:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
10070e14:	00 
10070e15:	0f 2e c1             	ucomiss xmm0,xmm1
10070e18:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10070e1e:	9f                   	lahf
10070e1f:	f6 c4 44             	test   ah,0x44
10070e22:	0f 8b 9d 00 00 00    	jnp    0x10070ec5
10070e28:	8b 86 68 03 00 00    	mov    eax,DWORD PTR [esi+0x368]
10070e2e:	3b 86 6c 03 00 00    	cmp    eax,DWORD PTR [esi+0x36c]
10070e34:	0f 8d a7 00 00 00    	jge    0x10070ee1
10070e3a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070e3f:	8b 89 d8 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d8]
10070e45:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10070e4b:	51                   	push   ecx
10070e4c:	6a 00                	push   0x0
10070e4e:	e8 3d 77 0a 00       	call   0x10118590
10070e53:	83 c4 08             	add    esp,0x8
10070e56:	85 c0                	test   eax,eax
10070e58:	74 1a                	je     0x10070e74
10070e5a:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
10070e60:	8b 10                	mov    edx,DWORD PTR [eax]
10070e62:	57                   	push   edi
10070e63:	51                   	push   ecx
10070e64:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10070e69:	8b c8                	mov    ecx,eax
10070e6b:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10070e6e:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10070e71:	ff 52 64             	call   DWORD PTR [edx+0x64]
10070e74:	66 0f 6e 86 68 03 00 	movd   xmm0,DWORD PTR [esi+0x368]
10070e7b:	00 
10070e7c:	0f 57 c9             	xorps  xmm1,xmm1
10070e7f:	8b 86 6c 03 00 00    	mov    eax,DWORD PTR [esi+0x36c]
10070e85:	0f 57 d2             	xorps  xmm2,xmm2
10070e88:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070e8b:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
10070e91:	f3 0f 2c c8          	cvttss2si ecx,xmm0
10070e95:	2b c1                	sub    eax,ecx
10070e97:	89 8e 68 03 00 00    	mov    DWORD PTR [esi+0x368],ecx
10070e9d:	66 0f 6e c0          	movd   xmm0,eax
10070ea1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070ea4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070ea7:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
10070eae:	00 
10070eaf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070eb2:	0f 2f 88 64 01 00 00 	comiss xmm1,DWORD PTR [eax+0x164]
10070eb9:	72 0a                	jb     0x10070ec5
10070ebb:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x3f800000
10070ec2:	00 80 3f 
10070ec5:	57                   	push   edi
10070ec6:	51                   	push   ecx
10070ec7:	f3 0f 11 14 24       	movss  DWORD PTR [esp],xmm2
10070ecc:	8b ce                	mov    ecx,esi
10070ece:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10070ed1:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10070ed4:	e8 77 ad 01 00       	call   0x1008bc50
10070ed9:	5f                   	pop    edi
10070eda:	5e                   	pop    esi
10070edb:	8b e5                	mov    esp,ebp
10070edd:	5d                   	pop    ebp
10070ede:	c2 10 00             	ret    0x10
10070ee1:	5f                   	pop    edi
10070ee2:	33 c0                	xor    eax,eax
10070ee4:	5e                   	pop    esi
10070ee5:	8b e5                	mov    esp,ebp
10070ee7:	5d                   	pop    ebp
10070ee8:	c2 10 00             	ret    0x10
