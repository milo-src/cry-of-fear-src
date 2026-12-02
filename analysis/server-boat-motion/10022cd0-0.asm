
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022cd0 <.text+0x21cd0>:
10022cd0:	55                   	push   ebp
10022cd1:	8b ec                	mov    ebp,esp
10022cd3:	83 e4 f8             	and    esp,0xfffffff8
10022cd6:	83 ec 10             	sub    esp,0x10
10022cd9:	56                   	push   esi
10022cda:	8b f1                	mov    esi,ecx
10022cdc:	57                   	push   edi
10022cdd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022ce0:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10022ce7:	0f 84 62 01 00 00    	je     0x10022e4f
10022ced:	83 c0 50             	add    eax,0x50
10022cf0:	50                   	push   eax
10022cf1:	e8 2a 66 0f 00       	call   0x10119320
10022cf6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022cfb:	83 c4 04             	add    esp,0x4
10022cfe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10022d01:	f3 0f 10 1d 7c a9 1a 	movss  xmm3,DWORD PTR ds:0x101aa97c
10022d08:	10 
10022d09:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10022d0e:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
10022d13:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
10022d18:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
10022d1d:	f3 0f 59 c3          	mulss  xmm0,xmm3
10022d21:	f3 0f 59 cb          	mulss  xmm1,xmm3
10022d25:	f3 0f 5c e0          	subss  xmm4,xmm0
10022d29:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
10022d2e:	f3 0f 59 c3          	mulss  xmm0,xmm3
10022d32:	f3 0f 5c d0          	subss  xmm2,xmm0
10022d36:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
10022d3b:	f3 0f 5c c1          	subss  xmm0,xmm1
10022d3f:	0f 14 e2             	unpcklps xmm4,xmm2
10022d42:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
10022d48:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10022d4c:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
10022d51:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10022d54:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10022d57:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
10022d5c:	f3 0f 10 47 24       	movss  xmm0,DWORD PTR [edi+0x24]
10022d61:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022d65:	f3 0f 59 c9          	mulss  xmm1,xmm1
10022d69:	f3 0f 58 c8          	addss  xmm1,xmm0
10022d6d:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
10022d72:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022d76:	f3 0f 58 c8          	addss  xmm1,xmm0
10022d7a:	0f 5a c1             	cvtps2pd xmm0,xmm1
10022d7d:	0f 57 c9             	xorps  xmm1,xmm1
10022d80:	66 0f 2e c8          	ucomisd xmm1,xmm0
10022d84:	77 06                	ja     0x10022d8c
10022d86:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10022d8a:	eb 05                	jmp    0x10022d91
10022d8c:	e8 ff 90 14 00       	call   0x1016be90
10022d91:	f3 0f 10 25 18 47 1a 	movss  xmm4,DWORD PTR ds:0x101a4718
10022d98:	10 
10022d99:	0f 57 d2             	xorps  xmm2,xmm2
10022d9c:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10022da0:	8b cf                	mov    ecx,edi
10022da2:	0f 2f d4             	comiss xmm2,xmm4
10022da5:	76 66                	jbe    0x10022e0d
10022da7:	0f 57 c9             	xorps  xmm1,xmm1
10022daa:	0f 2e d1             	ucomiss xmm2,xmm1
10022dad:	9f                   	lahf
10022dae:	f6 c4 44             	test   ah,0x44
10022db1:	7a 0d                	jp     0x10022dc0
10022db3:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
10022dba:	10 
10022dbb:	0f 57 db             	xorps  xmm3,xmm3
10022dbe:	eb 27                	jmp    0x10022de7
10022dc0:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10022dc7:	10 
10022dc8:	f3 0f 5e c2          	divss  xmm0,xmm2
10022dcc:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
10022dd1:	f3 0f 10 5f 24       	movss  xmm3,DWORD PTR [edi+0x24]
10022dd6:	f3 0f 10 57 28       	movss  xmm2,DWORD PTR [edi+0x28]
10022ddb:	f3 0f 59 c8          	mulss  xmm1,xmm0
10022ddf:	f3 0f 59 d8          	mulss  xmm3,xmm0
10022de3:	f3 0f 59 d0          	mulss  xmm2,xmm0
10022de7:	f3 0f 59 cc          	mulss  xmm1,xmm4
10022deb:	f3 0f 59 dc          	mulss  xmm3,xmm4
10022def:	f3 0f 59 d4          	mulss  xmm2,xmm4
10022df3:	0f 14 cb             	unpcklps xmm1,xmm3
10022df6:	66 0f d6 4f 20       	movq   QWORD PTR [edi+0x20],xmm1
10022dfb:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10022e01:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10022e05:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10022e08:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10022e0b:	8b cf                	mov    ecx,edi
10022e0d:	83 bf 48 02 00 00 02 	cmp    DWORD PTR [edi+0x248],0x2
10022e14:	74 0f                	je     0x10022e25
10022e16:	68 24 a6 1a 10       	push   0x101aa624
10022e1b:	8b ce                	mov    ecx,esi
10022e1d:	e8 0e 03 00 00       	call   0x10023130
10022e22:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10022e25:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022e2a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10022e2e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10022e31:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10022e38:	10 
10022e39:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10022e3d:	f3 0f 11 86 08 01 00 	movss  DWORD PTR [esi+0x108],xmm0
10022e44:	00 
10022e45:	c7 81 48 02 00 00 02 	mov    DWORD PTR [ecx+0x248],0x2
10022e4c:	00 00 00 
10022e4f:	5f                   	pop    edi
10022e50:	5e                   	pop    esi
10022e51:	8b e5                	mov    esp,ebp
10022e53:	5d                   	pop    ebp
10022e54:	c3                   	ret
