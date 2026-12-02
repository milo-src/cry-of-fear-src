
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022e60 <.text+0x21e60>:
10022e60:	55                   	push   ebp
10022e61:	8b ec                	mov    ebp,esp
10022e63:	83 e4 f8             	and    esp,0xfffffff8
10022e66:	83 ec 10             	sub    esp,0x10
10022e69:	56                   	push   esi
10022e6a:	8b f1                	mov    esi,ecx
10022e6c:	57                   	push   edi
10022e6d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022e70:	83 b8 48 02 00 00 02 	cmp    DWORD PTR [eax+0x248],0x2
10022e77:	0f 84 56 01 00 00    	je     0x10022fd3
10022e7d:	83 c0 50             	add    eax,0x50
10022e80:	50                   	push   eax
10022e81:	e8 9a 64 0f 00       	call   0x10119320
10022e86:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022e8b:	83 c4 04             	add    esp,0x4
10022e8e:	f3 0f 10 0d 7c a9 1a 	movss  xmm1,DWORD PTR ds:0x101aa97c
10022e95:	10 
10022e96:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10022e99:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10022e9e:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
10022ea3:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10022ea8:	f3 0f 59 c1          	mulss  xmm0,xmm1
10022eac:	f3 0f 59 d9          	mulss  xmm3,xmm1
10022eb0:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
10022eb5:	f3 0f 59 d1          	mulss  xmm2,xmm1
10022eb9:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
10022ebe:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
10022ec3:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
10022ec9:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10022ecd:	0f 14 da             	unpcklps xmm3,xmm2
10022ed0:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
10022ed5:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10022ed8:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10022edb:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
10022ee0:	f3 0f 10 47 24       	movss  xmm0,DWORD PTR [edi+0x24]
10022ee5:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022ee9:	f3 0f 59 c9          	mulss  xmm1,xmm1
10022eed:	f3 0f 58 c8          	addss  xmm1,xmm0
10022ef1:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
10022ef6:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022efa:	f3 0f 58 c8          	addss  xmm1,xmm0
10022efe:	0f 5a c1             	cvtps2pd xmm0,xmm1
10022f01:	0f 57 c9             	xorps  xmm1,xmm1
10022f04:	66 0f 2e c8          	ucomisd xmm1,xmm0
10022f08:	77 06                	ja     0x10022f10
10022f0a:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10022f0e:	eb 05                	jmp    0x10022f15
10022f10:	e8 7b 8f 14 00       	call   0x1016be90
10022f15:	f3 0f 10 25 18 47 1a 	movss  xmm4,DWORD PTR ds:0x101a4718
10022f1c:	10 
10022f1d:	0f 57 d2             	xorps  xmm2,xmm2
10022f20:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10022f24:	8b cf                	mov    ecx,edi
10022f26:	0f 2f d4             	comiss xmm2,xmm4
10022f29:	76 66                	jbe    0x10022f91
10022f2b:	0f 57 c9             	xorps  xmm1,xmm1
10022f2e:	0f 2e d1             	ucomiss xmm2,xmm1
10022f31:	9f                   	lahf
10022f32:	f6 c4 44             	test   ah,0x44
10022f35:	7a 0d                	jp     0x10022f44
10022f37:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
10022f3e:	10 
10022f3f:	0f 57 db             	xorps  xmm3,xmm3
10022f42:	eb 27                	jmp    0x10022f6b
10022f44:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10022f4b:	10 
10022f4c:	f3 0f 5e c2          	divss  xmm0,xmm2
10022f50:	f3 0f 10 4f 20       	movss  xmm1,DWORD PTR [edi+0x20]
10022f55:	f3 0f 10 5f 24       	movss  xmm3,DWORD PTR [edi+0x24]
10022f5a:	f3 0f 10 57 28       	movss  xmm2,DWORD PTR [edi+0x28]
10022f5f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10022f63:	f3 0f 59 d8          	mulss  xmm3,xmm0
10022f67:	f3 0f 59 d0          	mulss  xmm2,xmm0
10022f6b:	f3 0f 59 cc          	mulss  xmm1,xmm4
10022f6f:	f3 0f 59 dc          	mulss  xmm3,xmm4
10022f73:	f3 0f 59 d4          	mulss  xmm2,xmm4
10022f77:	0f 14 cb             	unpcklps xmm1,xmm3
10022f7a:	66 0f d6 4f 20       	movq   QWORD PTR [edi+0x20],xmm1
10022f7f:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10022f85:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10022f89:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10022f8c:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10022f8f:	8b cf                	mov    ecx,edi
10022f91:	83 bf 48 02 00 00 01 	cmp    DWORD PTR [edi+0x248],0x1
10022f98:	74 0f                	je     0x10022fa9
10022f9a:	68 18 a6 1a 10       	push   0x101aa618
10022f9f:	8b ce                	mov    ecx,esi
10022fa1:	e8 8a 01 00 00       	call   0x10023130
10022fa6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10022fa9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022fae:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10022fb2:	0f 5a c0             	cvtps2pd xmm0,xmm0
10022fb5:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10022fbc:	10 
10022fbd:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10022fc1:	f3 0f 11 86 08 01 00 	movss  DWORD PTR [esi+0x108],xmm0
10022fc8:	00 
10022fc9:	c7 81 48 02 00 00 01 	mov    DWORD PTR [ecx+0x248],0x1
10022fd0:	00 00 00 
10022fd3:	5f                   	pop    edi
10022fd4:	5e                   	pop    esi
10022fd5:	8b e5                	mov    esp,ebp
10022fd7:	5d                   	pop    ebp
10022fd8:	c3                   	ret
