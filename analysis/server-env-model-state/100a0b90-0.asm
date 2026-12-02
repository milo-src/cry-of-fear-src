
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a0b90 <.text+0x9fb90>:
100a0b90:	55                   	push   ebp
100a0b91:	8b ec                	mov    ebp,esp
100a0b93:	83 e4 f8             	and    esp,0xfffffff8
100a0b96:	83 ec 0c             	sub    esp,0xc
100a0b99:	53                   	push   ebx
100a0b9a:	56                   	push   esi
100a0b9b:	8b f1                	mov    esi,ecx
100a0b9d:	57                   	push   edi
100a0b9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0ba1:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a0ba8:	0f 84 6e 01 00 00    	je     0x100a0d1c
100a0bae:	68 30 21 1a 10       	push   0x101a2130
100a0bb3:	6a 00                	push   0x0
100a0bb5:	e8 a6 78 07 00       	call   0x10118460
100a0bba:	8b f8                	mov    edi,eax
100a0bbc:	83 c4 08             	add    esp,0x8
100a0bbf:	85 ff                	test   edi,edi
100a0bc1:	0f 84 39 01 00 00    	je     0x100a0d00
100a0bc7:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
100a0bce:	0f 85 35 01 00 00    	jne    0x100a0d09
100a0bd4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a0bd7:	83 c1 50             	add    ecx,0x50
100a0bda:	51                   	push   ecx
100a0bdb:	e8 40 87 07 00       	call   0x10119320
100a0be0:	8b 7f 04             	mov    edi,DWORD PTR [edi+0x4]
100a0be3:	83 c4 04             	add    esp,0x4
100a0be6:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
100a0be9:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
100a0bee:	f3 0f 5c 43 08       	subss  xmm0,DWORD PTR [ebx+0x8]
100a0bf3:	f3 0f 10 57 0c       	movss  xmm2,DWORD PTR [edi+0xc]
100a0bf8:	f3 0f 5c 53 0c       	subss  xmm2,DWORD PTR [ebx+0xc]
100a0bfd:	0f 28 c8             	movaps xmm1,xmm0
100a0c00:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100a0c06:	f3 0f 59 c8          	mulss  xmm1,xmm0
100a0c0a:	0f 28 c2             	movaps xmm0,xmm2
100a0c0d:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
100a0c13:	f3 0f 59 c2          	mulss  xmm0,xmm2
100a0c17:	f3 0f 58 c8          	addss  xmm1,xmm0
100a0c1b:	0f 5a c1             	cvtps2pd xmm0,xmm1
100a0c1e:	0f 57 c9             	xorps  xmm1,xmm1
100a0c21:	66 0f 2e c8          	ucomisd xmm1,xmm0
100a0c25:	77 06                	ja     0x100a0c2d
100a0c27:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100a0c2b:	eb 05                	jmp    0x100a0c32
100a0c2d:	e8 5e b2 0c 00       	call   0x1016be90
100a0c32:	f3 0f 10 6c 24 10    	movss  xmm5,DWORD PTR [esp+0x10]
100a0c38:	0f 57 c9             	xorps  xmm1,xmm1
100a0c3b:	f3 0f 10 74 24 14    	movss  xmm6,DWORD PTR [esp+0x14]
100a0c41:	0f 57 e4             	xorps  xmm4,xmm4
100a0c44:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100a0c48:	0f 2e cc             	ucomiss xmm1,xmm4
100a0c4b:	9f                   	lahf
100a0c4c:	f6 c4 44             	test   ah,0x44
100a0c4f:	7a 08                	jp     0x100a0c59
100a0c51:	0f 57 d2             	xorps  xmm2,xmm2
100a0c54:	0f 57 db             	xorps  xmm3,xmm3
100a0c57:	eb 1a                	jmp    0x100a0c73
100a0c59:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100a0c60:	10 
100a0c61:	0f 28 d5             	movaps xmm2,xmm5
100a0c64:	f3 0f 5e c1          	divss  xmm0,xmm1
100a0c68:	0f 28 de             	movaps xmm3,xmm6
100a0c6b:	f3 0f 59 d0          	mulss  xmm2,xmm0
100a0c6f:	f3 0f 59 d8          	mulss  xmm3,xmm0
100a0c73:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a0c78:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100a0c7d:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100a0c82:	f3 0f 59 cb          	mulss  xmm1,xmm3
100a0c86:	f3 0f 59 c2          	mulss  xmm0,xmm2
100a0c8a:	f3 0f 58 c8          	addss  xmm1,xmm0
100a0c8e:	0f 2f cc             	comiss xmm1,xmm4
100a0c91:	72 6d                	jb     0x100a0d00
100a0c93:	f3 0f 10 47 10       	movss  xmm0,DWORD PTR [edi+0x10]
100a0c98:	83 ec 0c             	sub    esp,0xc
100a0c9b:	f3 0f 5c 43 10       	subss  xmm0,DWORD PTR [ebx+0x10]
100a0ca0:	8b c4                	mov    eax,esp
100a0ca2:	8b ce                	mov    ecx,esi
100a0ca4:	f3 0f 11 28          	movss  DWORD PTR [eax],xmm5
100a0ca8:	f3 0f 11 70 04       	movss  DWORD PTR [eax+0x4],xmm6
100a0cad:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100a0cb2:	e8 d9 8f 00 00       	call   0x100a9c90
100a0cb7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0cba:	f3 0f 10 15 cc 13 1a 	movss  xmm2,DWORD PTR ds:0x101a13cc
100a0cc1:	10 
100a0cc2:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100a0cc6:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100a0ccc:	f3 0f 5c 48 54       	subss  xmm1,DWORD PTR [eax+0x54]
100a0cd1:	0f 2f 0d c4 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a13c4
100a0cd8:	76 04                	jbe    0x100a0cde
100a0cda:	f3 0f 5c ca          	subss  xmm1,xmm2
100a0cde:	f3 0f 10 05 d4 13 1a 	movss  xmm0,DWORD PTR ds:0x101a13d4
100a0ce5:	10 
100a0ce6:	0f 2f c1             	comiss xmm0,xmm1
100a0ce9:	76 04                	jbe    0x100a0cef
100a0ceb:	f3 0f 58 ca          	addss  xmm1,xmm2
100a0cef:	51                   	push   ecx
100a0cf0:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100a0cf5:	8b ce                	mov    ecx,esi
100a0cf7:	6a 00                	push   0x0
100a0cf9:	e8 72 de f6 ff       	call   0x1000eb70
100a0cfe:	dd d8                	fstp   st(0)
100a0d00:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
100a0d07:	74 13                	je     0x100a0d1c
100a0d09:	51                   	push   ecx
100a0d0a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0d11:	8b ce                	mov    ecx,esi
100a0d13:	6a 00                	push   0x0
100a0d15:	e8 56 de f6 ff       	call   0x1000eb70
100a0d1a:	dd d8                	fstp   st(0)
100a0d1c:	51                   	push   ecx
100a0d1d:	8b ce                	mov    ecx,esi
100a0d1f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0d26:	e8 75 e0 f6 ff       	call   0x1000eda0
100a0d2b:	83 be f8 00 00 00 00 	cmp    DWORD PTR [esi+0xf8],0x0
100a0d32:	dd d8                	fstp   st(0)
100a0d34:	74 46                	je     0x100a0d7c
100a0d36:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
100a0d3d:	75 3d                	jne    0x100a0d7c
100a0d3f:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100a0d42:	8b 8f a4 01 00 00    	mov    ecx,DWORD PTR [edi+0x1a4]
100a0d48:	8b d1                	mov    edx,ecx
100a0d4a:	83 e2 01             	and    edx,0x1
100a0d4d:	74 08                	je     0x100a0d57
100a0d4f:	8b 86 1c 01 00 00    	mov    eax,DWORD PTR [esi+0x11c]
100a0d55:	eb 06                	jmp    0x100a0d5d
100a0d57:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
100a0d5d:	83 e8 02             	sub    eax,0x2
100a0d60:	75 46                	jne    0x100a0da8
100a0d62:	8b c1                	mov    eax,ecx
100a0d64:	83 e1 fe             	and    ecx,0xfffffffe
100a0d67:	83 c8 01             	or     eax,0x1
100a0d6a:	85 d2                	test   edx,edx
100a0d6c:	0f 44 c8             	cmove  ecx,eax
100a0d6f:	89 8f a4 01 00 00    	mov    DWORD PTR [edi+0x1a4],ecx
100a0d75:	8b ce                	mov    ecx,esi
100a0d77:	e8 54 b1 ff ff       	call   0x1009bed0
100a0d7c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0d7f:	8b 16                	mov    edx,DWORD PTR [esi]
100a0d81:	51                   	push   ecx
100a0d82:	8b ce                	mov    ecx,esi
100a0d84:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a0d8b:	74 11                	je     0x100a0d9e
100a0d8d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0d94:	ff 52 08             	call   DWORD PTR [edx+0x8]
100a0d97:	5f                   	pop    edi
100a0d98:	5e                   	pop    esi
100a0d99:	5b                   	pop    ebx
100a0d9a:	8b e5                	mov    esp,ebp
100a0d9c:	5d                   	pop    ebp
100a0d9d:	c3                   	ret
100a0d9e:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a0da5:	ff 52 08             	call   DWORD PTR [edx+0x8]
100a0da8:	5f                   	pop    edi
100a0da9:	5e                   	pop    esi
100a0daa:	5b                   	pop    ebx
100a0dab:	8b e5                	mov    esp,ebp
100a0dad:	5d                   	pop    ebp
100a0dae:	c3                   	ret
