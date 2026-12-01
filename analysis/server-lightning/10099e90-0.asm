
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099e90 <.text+0x98e90>:
10099e90:	55                   	push   ebp
10099e91:	8b ec                	mov    ebp,esp
10099e93:	83 e4 f8             	and    esp,0xfffffff8
10099e96:	83 ec 5c             	sub    esp,0x5c
10099e99:	53                   	push   ebx
10099e9a:	56                   	push   esi
10099e9b:	57                   	push   edi
10099e9c:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10099e9f:	8b d9                	mov    ebx,ecx
10099ea1:	33 f6                	xor    esi,esi
10099ea3:	83 ec 08             	sub    esp,0x8
10099ea6:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099ead:	3f 
10099eae:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099eb5:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099ebb:	d9 5c 24 20          	fstp   DWORD PTR [esp+0x20]
10099ebf:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099ec6:	3f 
10099ec7:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099ece:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099ed4:	d9 5c 24 24          	fstp   DWORD PTR [esp+0x24]
10099ed8:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099edf:	3f 
10099ee0:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099ee7:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099eed:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
10099ef3:	83 c4 08             	add    esp,0x8
10099ef6:	0f 28 c8             	movaps xmm1,xmm0
10099ef9:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10099eff:	f3 0f 59 c8          	mulss  xmm1,xmm0
10099f03:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
10099f09:	f3 0f 59 c0          	mulss  xmm0,xmm0
10099f0d:	d9 5c 24 20          	fstp   DWORD PTR [esp+0x20]
10099f11:	f3 0f 10 54 24 20    	movss  xmm2,DWORD PTR [esp+0x20]
10099f17:	f3 0f 58 c8          	addss  xmm1,xmm0
10099f1b:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10099f21:	0f 28 c2             	movaps xmm0,xmm2
10099f24:	f3 0f 59 c2          	mulss  xmm0,xmm2
10099f28:	f3 0f 58 c8          	addss  xmm1,xmm0
10099f2c:	0f 5a c1             	cvtps2pd xmm0,xmm1
10099f2f:	0f 57 c9             	xorps  xmm1,xmm1
10099f32:	66 0f 2e c8          	ucomisd xmm1,xmm0
10099f36:	77 06                	ja     0x10099f3e
10099f38:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10099f3c:	eb 05                	jmp    0x10099f43
10099f3e:	e8 4d 1f 0d 00       	call   0x1016be90
10099f43:	0f 57 c9             	xorps  xmm1,xmm1
10099f46:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10099f4a:	0f 57 c0             	xorps  xmm0,xmm0
10099f4d:	0f 2e c8             	ucomiss xmm1,xmm0
10099f50:	9f                   	lahf
10099f51:	f6 c4 44             	test   ah,0x44
10099f54:	7a 10                	jp     0x10099f66
10099f56:	f3 0f 10 1d 90 13 1a 	movss  xmm3,DWORD PTR ds:0x101a1390
10099f5d:	10 
10099f5e:	0f 57 d2             	xorps  xmm2,xmm2
10099f61:	0f 57 c9             	xorps  xmm1,xmm1
10099f64:	eb 29                	jmp    0x10099f8f
10099f66:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10099f6d:	10 
10099f6e:	f3 0f 5e c1          	divss  xmm0,xmm1
10099f72:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
10099f78:	f3 0f 10 5c 24 14    	movss  xmm3,DWORD PTR [esp+0x14]
10099f7e:	0f 28 c8             	movaps xmm1,xmm0
10099f81:	f3 0f 59 4c 24 1c    	mulss  xmm1,DWORD PTR [esp+0x1c]
10099f87:	f3 0f 59 d0          	mulss  xmm2,xmm0
10099f8b:	f3 0f 59 d8          	mulss  xmm3,xmm0
10099f8f:	f3 0f 10 83 0c 01 00 	movss  xmm0,DWORD PTR [ebx+0x10c]
10099f96:	00 
10099f97:	8d 44 24 30          	lea    eax,[esp+0x30]
10099f9b:	f3 0f 59 d0          	mulss  xmm2,xmm0
10099f9f:	50                   	push   eax
10099fa0:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10099fa3:	f3 0f 59 c8          	mulss  xmm1,xmm0
10099fa7:	f3 0f 58 17          	addss  xmm2,DWORD PTR [edi]
10099fab:	f3 0f 59 d8          	mulss  xmm3,xmm0
10099faf:	f3 0f 58 4f 04       	addss  xmm1,DWORD PTR [edi+0x4]
10099fb4:	f3 0f 58 5f 08       	addss  xmm3,DWORD PTR [edi+0x8]
10099fb9:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
10099fbf:	f3 0f 11 4c 24 2c    	movss  DWORD PTR [esp+0x2c],xmm1
10099fc5:	f3 0f 11 5c 24 30    	movss  DWORD PTR [esp+0x30],xmm3
10099fcb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10099fd1:	8d 44 24 2c          	lea    eax,[esp+0x2c]
10099fd5:	6a 01                	push   0x1
10099fd7:	50                   	push   eax
10099fd8:	57                   	push   edi
10099fd9:	e8 22 08 08 00       	call   0x1011a800
10099fde:	f3 0f 10 4c 24 58    	movss  xmm1,DWORD PTR [esp+0x58]
10099fe4:	83 c4 14             	add    esp,0x14
10099fe7:	f3 0f 10 54 24 48    	movss  xmm2,DWORD PTR [esp+0x48]
10099fed:	f3 0f 5c 57 04       	subss  xmm2,DWORD PTR [edi+0x4]
10099ff2:	f3 0f 5c 0f          	subss  xmm1,DWORD PTR [edi]
10099ff6:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
10099ffc:	f3 0f 5c 47 08       	subss  xmm0,DWORD PTR [edi+0x8]
1009a001:	f3 0f 59 d2          	mulss  xmm2,xmm2
1009a005:	f3 0f 59 c9          	mulss  xmm1,xmm1
1009a009:	f3 0f 59 c0          	mulss  xmm0,xmm0
1009a00d:	f3 0f 58 d1          	addss  xmm2,xmm1
1009a011:	0f 57 c9             	xorps  xmm1,xmm1
1009a014:	f3 0f 58 d0          	addss  xmm2,xmm0
1009a018:	0f 5a c2             	cvtps2pd xmm0,xmm2
1009a01b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1009a01f:	77 06                	ja     0x1009a027
1009a021:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1009a025:	eb 05                	jmp    0x1009a02c
1009a027:	e8 64 1e 0d 00       	call   0x1016be90
1009a02c:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1009a030:	0f 57 c9             	xorps  xmm1,xmm1
1009a033:	f3 0f 5a c8          	cvtss2sd xmm1,xmm0
1009a037:	f3 0f 10 83 0c 01 00 	movss  xmm0,DWORD PTR [ebx+0x10c]
1009a03e:	00 
1009a03f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009a042:	f2 0f 59 05 f8 1d 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1df8
1009a049:	10 
1009a04a:	66 0f 2f c1          	comisd xmm0,xmm1
1009a04e:	77 13                	ja     0x1009a063
1009a050:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
1009a056:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1009a05d:	9f                   	lahf
1009a05e:	f6 c4 44             	test   ah,0x44
1009a061:	7a 13                	jp     0x1009a076
1009a063:	46                   	inc    esi
1009a064:	83 fe 0a             	cmp    esi,0xa
1009a067:	0f 8c 36 fe ff ff    	jl     0x10099ea3
1009a06d:	5f                   	pop    edi
1009a06e:	5e                   	pop    esi
1009a06f:	5b                   	pop    ebx
1009a070:	8b e5                	mov    esp,ebp
1009a072:	5d                   	pop    ebp
1009a073:	c2 04 00             	ret    0x4
1009a076:	8d 44 24 44          	lea    eax,[esp+0x44]
1009a07a:	8b cb                	mov    ecx,ebx
1009a07c:	50                   	push   eax
1009a07d:	57                   	push   edi
1009a07e:	e8 fd fe 00 00       	call   0x100a9f80
1009a083:	5f                   	pop    edi
1009a084:	5e                   	pop    esi
1009a085:	5b                   	pop    ebx
1009a086:	8b e5                	mov    esp,ebp
1009a088:	5d                   	pop    ebp
1009a089:	c2 04 00             	ret    0x4
