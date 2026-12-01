
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10117df0 <.text+0x116df0>:
10117df0:	55                   	push   ebp
10117df1:	8b ec                	mov    ebp,esp
10117df3:	83 e4 f8             	and    esp,0xfffffff8
10117df6:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10117df9:	83 ec 10             	sub    esp,0x10
10117dfc:	f3 0f 10 35 e0 13 1a 	movss  xmm6,DWORD PTR ds:0x101a13e0
10117e03:	10 
10117e04:	f3 0f 10 18          	movss  xmm3,DWORD PTR [eax]
10117e08:	f3 0f 10 60 04       	movss  xmm4,DWORD PTR [eax+0x4]
10117e0d:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
10117e12:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10117e15:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10117e19:	0f 2f d9             	comiss xmm3,xmm1
10117e1c:	76 06                	jbe    0x10117e24
10117e1e:	f3 0f 5c d9          	subss  xmm3,xmm1
10117e22:	eb 1d                	jmp    0x10117e41
10117e24:	0f 28 c1             	movaps xmm0,xmm1
10117e27:	0f 57 c6             	xorps  xmm0,xmm6
10117e2a:	0f 2f c3             	comiss xmm0,xmm3
10117e2d:	76 0f                	jbe    0x10117e3e
10117e2f:	f3 0f 58 cb          	addss  xmm1,xmm3
10117e33:	0f 28 d9             	movaps xmm3,xmm1
10117e36:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
10117e3c:	eb 09                	jmp    0x10117e47
10117e3e:	0f 57 db             	xorps  xmm3,xmm3
10117e41:	f3 0f 11 5c 24 0c    	movss  DWORD PTR [esp+0xc],xmm3
10117e47:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10117e4c:	0f 2f e1             	comiss xmm4,xmm1
10117e4f:	76 06                	jbe    0x10117e57
10117e51:	f3 0f 5c e1          	subss  xmm4,xmm1
10117e55:	eb 1d                	jmp    0x10117e74
10117e57:	0f 28 c1             	movaps xmm0,xmm1
10117e5a:	0f 57 c6             	xorps  xmm0,xmm6
10117e5d:	0f 2f c4             	comiss xmm0,xmm4
10117e60:	76 0f                	jbe    0x10117e71
10117e62:	f3 0f 58 cc          	addss  xmm1,xmm4
10117e66:	0f 28 e1             	movaps xmm4,xmm1
10117e69:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
10117e6f:	eb 09                	jmp    0x10117e7a
10117e71:	0f 57 e4             	xorps  xmm4,xmm4
10117e74:	f3 0f 11 64 24 08    	movss  DWORD PTR [esp+0x8],xmm4
10117e7a:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
10117e7f:	0f 2f d1             	comiss xmm2,xmm1
10117e82:	76 06                	jbe    0x10117e8a
10117e84:	f3 0f 5c d1          	subss  xmm2,xmm1
10117e88:	eb 1d                	jmp    0x10117ea7
10117e8a:	0f 28 c1             	movaps xmm0,xmm1
10117e8d:	0f 57 c6             	xorps  xmm0,xmm6
10117e90:	0f 2f c2             	comiss xmm0,xmm2
10117e93:	76 0f                	jbe    0x10117ea4
10117e95:	f3 0f 58 ca          	addss  xmm1,xmm2
10117e99:	0f 28 d1             	movaps xmm2,xmm1
10117e9c:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10117ea2:	eb 09                	jmp    0x10117ead
10117ea4:	0f 57 d2             	xorps  xmm2,xmm2
10117ea7:	f3 0f 11 54 24 04    	movss  DWORD PTR [esp+0x4],xmm2
10117ead:	0f 28 cc             	movaps xmm1,xmm4
10117eb0:	0f 28 c3             	movaps xmm0,xmm3
10117eb3:	f3 0f 59 c3          	mulss  xmm0,xmm3
10117eb7:	f3 0f 59 cc          	mulss  xmm1,xmm4
10117ebb:	f3 0f 58 c8          	addss  xmm1,xmm0
10117ebf:	0f 28 c2             	movaps xmm0,xmm2
10117ec2:	f3 0f 59 c2          	mulss  xmm0,xmm2
10117ec6:	f3 0f 58 c8          	addss  xmm1,xmm0
10117eca:	0f 5a c1             	cvtps2pd xmm0,xmm1
10117ecd:	0f 57 c9             	xorps  xmm1,xmm1
10117ed0:	66 0f 2e c8          	ucomisd xmm1,xmm0
10117ed4:	77 06                	ja     0x10117edc
10117ed6:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10117eda:	eb 05                	jmp    0x10117ee1
10117edc:	e8 af 3f 05 00       	call   0x1016be90
10117ee1:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10117ee4:	0f 57 c9             	xorps  xmm1,xmm1
10117ee7:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10117eeb:	0f 57 db             	xorps  xmm3,xmm3
10117eee:	0f 2e cb             	ucomiss xmm1,xmm3
10117ef1:	9f                   	lahf
10117ef2:	f6 c4 44             	test   ah,0x44
10117ef5:	7a 1f                	jp     0x10117f16
10117ef7:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10117efe:	10 
10117eff:	0f 57 d2             	xorps  xmm2,xmm2
10117f02:	f3 0f 11 11          	movss  DWORD PTR [ecx],xmm2
10117f06:	8b c1                	mov    eax,ecx
10117f08:	f3 0f 11 59 04       	movss  DWORD PTR [ecx+0x4],xmm3
10117f0d:	f3 0f 11 49 08       	movss  DWORD PTR [ecx+0x8],xmm1
10117f12:	8b e5                	mov    esp,ebp
10117f14:	5d                   	pop    ebp
10117f15:	c3                   	ret
10117f16:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10117f1d:	10 
10117f1e:	8b c1                	mov    eax,ecx
10117f20:	f3 0f 5e c1          	divss  xmm0,xmm1
10117f24:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
10117f2a:	f3 0f 10 5c 24 08    	movss  xmm3,DWORD PTR [esp+0x8]
10117f30:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
10117f36:	f3 0f 59 d0          	mulss  xmm2,xmm0
10117f3a:	f3 0f 59 d8          	mulss  xmm3,xmm0
10117f3e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10117f42:	f3 0f 11 11          	movss  DWORD PTR [ecx],xmm2
10117f46:	f3 0f 11 59 04       	movss  DWORD PTR [ecx+0x4],xmm3
10117f4b:	f3 0f 11 49 08       	movss  DWORD PTR [ecx+0x8],xmm1
10117f50:	8b e5                	mov    esp,ebp
10117f52:	5d                   	pop    ebp
10117f53:	c3                   	ret
