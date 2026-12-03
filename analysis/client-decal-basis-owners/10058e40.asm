
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10058e40 <.text+0x57e40>:
10058e40:	55                   	push   ebp
10058e41:	8b ec                	mov    ebp,esp
10058e43:	f3 0f 10 65 08       	movss  xmm4,DWORD PTR [ebp+0x8]
10058e48:	0f 57 db             	xorps  xmm3,xmm3
10058e4b:	f3 0f 10 7d 0c       	movss  xmm7,DWORD PTR [ebp+0xc]
10058e50:	0f 2e e3             	ucomiss xmm4,xmm3
10058e53:	56                   	push   esi
10058e54:	57                   	push   edi
10058e55:	8b 7d 14             	mov    edi,DWORD PTR [ebp+0x14]
10058e58:	c7 07 00 00 00 00    	mov    DWORD PTR [edi],0x0
10058e5e:	c7 47 04 00 00 00 00 	mov    DWORD PTR [edi+0x4],0x0
10058e65:	c7 47 08 00 00 00 00 	mov    DWORD PTR [edi+0x8],0x0
10058e6c:	9f                   	lahf
10058e6d:	f6 c4 44             	test   ah,0x44
10058e70:	7a 1c                	jp     0x10058e8e
10058e72:	0f 2e fb             	ucomiss xmm7,xmm3
10058e75:	9f                   	lahf
10058e76:	f6 c4 44             	test   ah,0x44
10058e79:	7a 13                	jp     0x10058e8e
10058e7b:	f3 0f 10 35 f0 cc 13 	movss  xmm6,DWORD PTR ds:0x1013ccf0
10058e82:	10 
10058e83:	0f 57 ed             	xorps  xmm5,xmm5
10058e86:	c7 07 00 00 80 3f    	mov    DWORD PTR [edi],0x3f800000
10058e8c:	eb 12                	jmp    0x10058ea0
10058e8e:	f3 0f 10 2d f0 cc 13 	movss  xmm5,DWORD PTR ds:0x1013ccf0
10058e95:	10 
10058e96:	0f 57 f6             	xorps  xmm6,xmm6
10058e99:	c7 47 08 00 00 80 3f 	mov    DWORD PTR [edi+0x8],0x3f800000
10058ea0:	f3 0f 10 4d 10       	movss  xmm1,DWORD PTR [ebp+0x10]
10058ea5:	0f 28 d6             	movaps xmm2,xmm6
10058ea8:	8b 75 18             	mov    esi,DWORD PTR [ebp+0x18]
10058eab:	0f 28 c5             	movaps xmm0,xmm5
10058eae:	f3 0f 59 d1          	mulss  xmm2,xmm1
10058eb2:	56                   	push   esi
10058eb3:	f3 0f 59 c4          	mulss  xmm0,xmm4
10058eb7:	f3 0f 59 ef          	mulss  xmm5,xmm7
10058ebb:	f3 0f 59 cb          	mulss  xmm1,xmm3
10058ebf:	f3 0f 5c d0          	subss  xmm2,xmm0
10058ec3:	f3 0f 59 e3          	mulss  xmm4,xmm3
10058ec7:	f3 0f 59 f7          	mulss  xmm6,xmm7
10058ecb:	f3 0f 5c e9          	subss  xmm5,xmm1
10058ecf:	f3 0f 5c e6          	subss  xmm4,xmm6
10058ed3:	f3 0f 11 2e          	movss  DWORD PTR [esi],xmm5
10058ed7:	f3 0f 11 56 04       	movss  DWORD PTR [esi+0x4],xmm2
10058edc:	f3 0f 11 66 08       	movss  DWORD PTR [esi+0x8],xmm4
10058ee1:	e8 da b8 03 00       	call   0x100947c0
10058ee6:	f3 0f 10 7e 08       	movss  xmm7,DWORD PTR [esi+0x8]
10058eeb:	dd d8                	fstp   st(0)
10058eed:	f3 0f 10 76 04       	movss  xmm6,DWORD PTR [esi+0x4]
10058ef2:	0f 28 c7             	movaps xmm0,xmm7
10058ef5:	f3 0f 10 16          	movss  xmm2,DWORD PTR [esi]
10058ef9:	0f 28 de             	movaps xmm3,xmm6
10058efc:	f3 0f 59 7d 0c       	mulss  xmm7,DWORD PTR [ebp+0xc]
10058f01:	0f 28 ea             	movaps xmm5,xmm2
10058f04:	57                   	push   edi
10058f05:	f3 0f 59 75 10       	mulss  xmm6,DWORD PTR [ebp+0x10]
10058f0a:	f3 0f 59 6d 10       	mulss  xmm5,DWORD PTR [ebp+0x10]
10058f0f:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
10058f14:	f3 0f 5c fe          	subss  xmm7,xmm6
10058f18:	f3 0f 59 5d 08       	mulss  xmm3,DWORD PTR [ebp+0x8]
10058f1d:	f3 0f 59 55 0c       	mulss  xmm2,DWORD PTR [ebp+0xc]
10058f22:	f3 0f 5c e8          	subss  xmm5,xmm0
10058f26:	f3 0f 11 3f          	movss  DWORD PTR [edi],xmm7
10058f2a:	f3 0f 5c da          	subss  xmm3,xmm2
10058f2e:	f3 0f 11 6f 04       	movss  DWORD PTR [edi+0x4],xmm5
10058f33:	f3 0f 11 5f 08       	movss  DWORD PTR [edi+0x8],xmm3
10058f38:	e8 83 b8 03 00       	call   0x100947c0
10058f3d:	83 c4 08             	add    esp,0x8
10058f40:	dd d8                	fstp   st(0)
10058f42:	5f                   	pop    edi
10058f43:	5e                   	pop    esi
10058f44:	5d                   	pop    ebp
10058f45:	c3                   	ret
