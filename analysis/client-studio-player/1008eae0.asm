
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008eae0 <.text+0x8dae0>:
1008eae0:	55                   	push   ebp
1008eae1:	8b ec                	mov    ebp,esp
1008eae3:	83 ec 08             	sub    esp,0x8
1008eae6:	56                   	push   esi
1008eae7:	8b f1                	mov    esi,ecx
1008eae9:	57                   	push   edi
1008eaea:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eaed:	8b 7e 44             	mov    edi,DWORD PTR [esi+0x44]
1008eaf0:	8b 81 dc 02 00 00    	mov    eax,DWORD PTR [ecx+0x2dc]
1008eaf6:	3b 87 a4 00 00 00    	cmp    eax,DWORD PTR [edi+0xa4]
1008eafc:	7c 10                	jl     0x1008eb0e
1008eafe:	c7 81 dc 02 00 00 00 	mov    DWORD PTR [ecx+0x2dc],0x0
1008eb05:	00 00 00 
1008eb08:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eb0b:	8b 7e 44             	mov    edi,DWORD PTR [esi+0x44]
1008eb0e:	8b 16                	mov    edx,DWORD PTR [esi]
1008eb10:	8d 81 54 0b 00 00    	lea    eax,[ecx+0xb54]
1008eb16:	50                   	push   eax
1008eb17:	8d 45 f8             	lea    eax,[ebp-0x8]
1008eb1a:	50                   	push   eax
1008eb1b:	69 81 dc 02 00 00 b0 	imul   eax,DWORD PTR [ecx+0x2dc],0xb0
1008eb22:	00 00 00 
1008eb25:	8b ce                	mov    ecx,esi
1008eb27:	03 87 a8 00 00 00    	add    eax,DWORD PTR [edi+0xa8]
1008eb2d:	03 c7                	add    eax,edi
1008eb2f:	50                   	push   eax
1008eb30:	ff 52 58             	call   DWORD PTR [edx+0x58]
1008eb33:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eb36:	8b 81 54 0b 00 00    	mov    eax,DWORD PTR [ecx+0xb54]
1008eb3c:	89 81 28 0b 00 00    	mov    DWORD PTR [ecx+0xb28],eax
1008eb42:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eb45:	0f b6 45 f8          	movzx  eax,BYTE PTR [ebp-0x8]
1008eb49:	88 81 1c 03 00 00    	mov    BYTE PTR [ecx+0x31c],al
1008eb4f:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eb52:	0f b6 81 1c 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31c]
1008eb59:	88 81 40 0b 00 00    	mov    BYTE PTR [ecx+0xb40],al
1008eb5f:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eb62:	0f b6 81 1c 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31c]
1008eb69:	88 81 18 0b 00 00    	mov    BYTE PTR [ecx+0xb18],al
1008eb6f:	f2 0f 10 46 08       	movsd  xmm0,QWORD PTR [esi+0x8]
1008eb74:	f2 0f 5c 46 10       	subsd  xmm0,QWORD PTR [esi+0x10]
1008eb79:	66 0f 5a c8          	cvtpd2ps xmm1,xmm0
1008eb7d:	0f 57 c0             	xorps  xmm0,xmm0
1008eb80:	0f 2f c1             	comiss xmm0,xmm1
1008eb83:	77 0c                	ja     0x1008eb91
1008eb85:	f3 0f 10 05 f0 cc 13 	movss  xmm0,DWORD PTR ds:0x1013ccf0
1008eb8c:	10 
1008eb8d:	f3 0f 5d c1          	minss  xmm0,xmm1
1008eb91:	8b 06                	mov    eax,DWORD PTR [esi]
1008eb93:	8b ce                	mov    ecx,esi
1008eb95:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1008eb98:	57                   	push   edi
1008eb99:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008eb9e:	ff 50 5c             	call   DWORD PTR [eax+0x5c]
1008eba1:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008eba4:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008eba7:	f3 0f 10 25 24 e4 13 	movss  xmm4,DWORD PTR ds:0x1013e424
1008ebae:	10 
1008ebaf:	f3 0f 10 88 58 0b 00 	movss  xmm1,DWORD PTR [eax+0xb58]
1008ebb6:	00 
1008ebb7:	f3 0f 10 91 84 01 00 	movss  xmm2,DWORD PTR [ecx+0x184]
1008ebbe:	00 
1008ebbf:	f3 0f 5c ca          	subss  xmm1,xmm2
1008ebc3:	0f 28 c1             	movaps xmm0,xmm1
1008ebc6:	f3 0f 5e c4          	divss  xmm0,xmm4
1008ebca:	f3 0f 2c c0          	cvttss2si eax,xmm0
1008ebce:	69 c0 68 01 00 00    	imul   eax,eax,0x168
1008ebd4:	66 0f 6e c0          	movd   xmm0,eax
1008ebd8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008ebdb:	f3 0f 5c c8          	subss  xmm1,xmm0
1008ebdf:	f3 0f 10 05 2c e4 13 	movss  xmm0,DWORD PTR ds:0x1013e42c
1008ebe6:	10 
1008ebe7:	0f 2f c1             	comiss xmm0,xmm1
1008ebea:	76 04                	jbe    0x1008ebf0
1008ebec:	f3 0f 58 cc          	addss  xmm1,xmm4
1008ebf0:	f3 0f 10 1d 1c e4 13 	movss  xmm3,DWORD PTR ds:0x1013e41c
1008ebf7:	10 
1008ebf8:	0f 2f cb             	comiss xmm1,xmm3
1008ebfb:	76 04                	jbe    0x1008ec01
1008ebfd:	f3 0f 5c cc          	subss  xmm1,xmm4
1008ec01:	0f 2f 0d 64 ef 13 10 	comiss xmm1,DWORD PTR ds:0x1013ef64
1008ec08:	76 0a                	jbe    0x1008ec14
1008ec0a:	f3 0f 5c d3          	subss  xmm2,xmm3
1008ec0e:	f3 0f 5c cb          	subss  xmm1,xmm3
1008ec12:	eb 15                	jmp    0x1008ec29
1008ec14:	f3 0f 10 05 d8 17 15 	movss  xmm0,DWORD PTR ds:0x101517d8
1008ec1b:	10 
1008ec1c:	0f 2f c1             	comiss xmm0,xmm1
1008ec1f:	76 21                	jbe    0x1008ec42
1008ec21:	f3 0f 58 d3          	addss  xmm2,xmm3
1008ec25:	f3 0f 58 cb          	addss  xmm1,xmm3
1008ec29:	f3 0f 11 91 84 01 00 	movss  DWORD PTR [ecx+0x184],xmm2
1008ec30:	00 
1008ec31:	f3 0f 10 46 40       	movss  xmm0,DWORD PTR [esi+0x40]
1008ec36:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
1008ec3d:	f3 0f 11 46 40       	movss  DWORD PTR [esi+0x40],xmm0
1008ec42:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008ec45:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008ec48:	0f 57 db             	xorps  xmm3,xmm3
1008ec4b:	f2 0f 59 05 68 ee 13 	mulsd  xmm0,QWORD PTR ds:0x1013ee68
1008ec52:	10 
1008ec53:	f2 0f 58 05 68 98 14 	addsd  xmm0,QWORD PTR ds:0x10149868
1008ec5a:	10 
1008ec5b:	f2 0f 5e 05 b8 17 15 	divsd  xmm0,QWORD PTR ds:0x101517b8
1008ec62:	10 
1008ec63:	f2 0f 2c c8          	cvttsd2si ecx,xmm0
1008ec67:	88 88 18 03 00 00    	mov    BYTE PTR [eax+0x318],cl
1008ec6d:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008ec70:	88 88 19 03 00 00    	mov    BYTE PTR [eax+0x319],cl
1008ec76:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008ec79:	88 88 1a 03 00 00    	mov    BYTE PTR [eax+0x31a],cl
1008ec7f:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008ec82:	0f b6 81 18 03 00 00 	movzx  eax,BYTE PTR [ecx+0x318]
1008ec89:	88 81 3c 0b 00 00    	mov    BYTE PTR [ecx+0xb3c],al
1008ec8f:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008ec92:	0f b6 81 19 03 00 00 	movzx  eax,BYTE PTR [ecx+0x319]
1008ec99:	88 81 3d 0b 00 00    	mov    BYTE PTR [ecx+0xb3d],al
1008ec9f:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008eca2:	0f b6 81 1a 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31a]
1008eca9:	88 81 3e 0b 00 00    	mov    BYTE PTR [ecx+0xb3e],al
1008ecaf:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008ecb2:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008ecb5:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
1008ecbb:	89 81 58 0b 00 00    	mov    DWORD PTR [ecx+0xb58],eax
1008ecc1:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008ecc4:	f3 0f 10 81 58 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb58]
1008eccb:	00 
1008eccc:	0f 2f d8             	comiss xmm3,xmm0
1008eccf:	76 0f                	jbe    0x1008ece0
1008ecd1:	f3 0f 58 c4          	addss  xmm0,xmm4
1008ecd5:	f3 0f 11 81 58 0b 00 	movss  DWORD PTR [ecx+0xb58],xmm0
1008ecdc:	00 
1008ecdd:	8b 4e 30             	mov    ecx,DWORD PTR [esi+0x30]
1008ece0:	8b 81 58 0b 00 00    	mov    eax,DWORD PTR [ecx+0xb58]
1008ece6:	89 81 2c 0b 00 00    	mov    DWORD PTR [ecx+0xb2c],eax
1008ecec:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008ecef:	8b 87 b8 00 00 00    	mov    eax,DWORD PTR [edi+0xb8]
1008ecf5:	3b 81 a4 00 00 00    	cmp    eax,DWORD PTR [ecx+0xa4]
1008ecfb:	7c 0f                	jl     0x1008ed0c
1008ecfd:	c7 87 b8 00 00 00 00 	mov    DWORD PTR [edi+0xb8],0x0
1008ed04:	00 00 00 
1008ed07:	33 c0                	xor    eax,eax
1008ed09:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008ed0c:	8b b9 a8 00 00 00    	mov    edi,DWORD PTR [ecx+0xa8]
1008ed12:	69 c0 b0 00 00 00    	imul   eax,eax,0xb0
1008ed18:	03 f8                	add    edi,eax
1008ed1a:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008ed1d:	03 f9                	add    edi,ecx
1008ed1f:	f3 0f 10 47 4c       	movss  xmm0,DWORD PTR [edi+0x4c]
1008ed24:	0f 2f c3             	comiss xmm0,xmm3
1008ed27:	76 27                	jbe    0x1008ed50
1008ed29:	f3 0f 10 4e 40       	movss  xmm1,DWORD PTR [esi+0x40]
1008ed2e:	f3 0f 5e c8          	divss  xmm1,xmm0
1008ed32:	66 0f 6e 47 38       	movd   xmm0,DWORD PTR [edi+0x38]
1008ed37:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008ed3a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1008ed3e:	f3 0f 58 88 80 01 00 	addss  xmm1,DWORD PTR [eax+0x180]
1008ed45:	00 
1008ed46:	f3 0f 11 88 80 01 00 	movss  DWORD PTR [eax+0x180],xmm1
1008ed4d:	00 
1008ed4e:	eb 1a                	jmp    0x1008ed6a
1008ed50:	f3 0f 10 47 20       	movss  xmm0,DWORD PTR [edi+0x20]
1008ed55:	f3 0f 59 45 fc       	mulss  xmm0,DWORD PTR [ebp-0x4]
1008ed5a:	f3 0f 58 80 80 01 00 	addss  xmm0,DWORD PTR [eax+0x180]
1008ed61:	00 
1008ed62:	f3 0f 11 80 80 01 00 	movss  DWORD PTR [eax+0x180],xmm0
1008ed69:	00 
1008ed6a:	8b 4f 38             	mov    ecx,DWORD PTR [edi+0x38]
1008ed6d:	8b 56 38             	mov    edx,DWORD PTR [esi+0x38]
1008ed70:	66 0f 6e c1          	movd   xmm0,ecx
1008ed74:	f3 0f 10 92 80 01 00 	movss  xmm2,DWORD PTR [edx+0x180]
1008ed7b:	00 
1008ed7c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008ed7f:	0f 28 ca             	movaps xmm1,xmm2
1008ed82:	f3 0f 5e c8          	divss  xmm1,xmm0
1008ed86:	f3 0f 2c c1          	cvttss2si eax,xmm1
1008ed8a:	0f af c1             	imul   eax,ecx
1008ed8d:	66 0f 6e c0          	movd   xmm0,eax
1008ed91:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008ed94:	f3 0f 5c d0          	subss  xmm2,xmm0
1008ed98:	f3 0f 11 92 80 01 00 	movss  DWORD PTR [edx+0x180],xmm2
1008ed9f:	00 
1008eda0:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008eda3:	f3 0f 10 88 80 01 00 	movss  xmm1,DWORD PTR [eax+0x180]
1008edaa:	00 
1008edab:	0f 2f d9             	comiss xmm3,xmm1
1008edae:	76 14                	jbe    0x1008edc4
1008edb0:	66 0f 6e 47 38       	movd   xmm0,DWORD PTR [edi+0x38]
1008edb5:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008edb8:	f3 0f 58 c1          	addss  xmm0,xmm1
1008edbc:	f3 0f 11 80 80 01 00 	movss  DWORD PTR [eax+0x180],xmm0
1008edc3:	00 
1008edc4:	5f                   	pop    edi
1008edc5:	5e                   	pop    esi
1008edc6:	8b e5                	mov    esp,ebp
1008edc8:	5d                   	pop    ebp
1008edc9:	c2 04 00             	ret    0x4
