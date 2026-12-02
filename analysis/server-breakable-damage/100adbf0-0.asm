
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100adbf0 <.text+0xacbf0>:
100adbf0:	55                   	push   ebp
100adbf1:	8b ec                	mov    ebp,esp
100adbf3:	83 e4 f8             	and    esp,0xfffffff8
100adbf6:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
100adbf9:	83 ec 20             	sub    esp,0x20
100adbfc:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100adc03:	10 
100adc04:	53                   	push   ebx
100adc05:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
100adc08:	56                   	push   esi
100adc09:	8b f1                	mov    esi,ecx
100adc0b:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100adc0e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adc11:	3b d1                	cmp    edx,ecx
100adc13:	0f 85 90 00 00 00    	jne    0x100adca9
100adc19:	f6 82 a8 01 00 00 08 	test   BYTE PTR [edx+0x1a8],0x8
100adc20:	f3 0f 10 80 f4 00 00 	movss  xmm0,DWORD PTR [eax+0xf4]
100adc27:	00 
100adc28:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
100adc2d:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adc31:	f3 0f 58 80 c4 00 00 	addss  xmm0,DWORD PTR [eax+0xc4]
100adc38:	00 
100adc39:	f3 0f 5c d0          	subss  xmm2,xmm0
100adc3d:	f3 0f 10 80 f8 00 00 	movss  xmm0,DWORD PTR [eax+0xf8]
100adc44:	00 
100adc45:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adc49:	f3 0f 58 80 c8 00 00 	addss  xmm0,DWORD PTR [eax+0xc8]
100adc50:	00 
100adc51:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
100adc57:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
100adc5c:	f3 0f 5c d0          	subss  xmm2,xmm0
100adc60:	f3 0f 10 80 fc 00 00 	movss  xmm0,DWORD PTR [eax+0xfc]
100adc67:	00 
100adc68:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adc6c:	f3 0f 10 49 10       	movss  xmm1,DWORD PTR [ecx+0x10]
100adc71:	f3 0f 58 80 cc 00 00 	addss  xmm0,DWORD PTR [eax+0xcc]
100adc78:	00 
100adc79:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
100adc7f:	f3 0f 5c c8          	subss  xmm1,xmm0
100adc83:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
100adc89:	0f 84 83 00 00 00    	je     0x100add12
100adc8f:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x100
100adc96:	01 00 00 
100adc99:	74 77                	je     0x100add12
100adc9b:	84 db                	test   bl,bl
100adc9d:	79 73                	jns    0x100add12
100adc9f:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
100adca6:	00 
100adca7:	eb 6e                	jmp    0x100add17
100adca9:	f3 0f 10 80 f8 00 00 	movss  xmm0,DWORD PTR [eax+0xf8]
100adcb0:	00 
100adcb1:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
100adcb6:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adcba:	f3 0f 58 80 c8 00 00 	addss  xmm0,DWORD PTR [eax+0xc8]
100adcc1:	00 
100adcc2:	f3 0f 5c d0          	subss  xmm2,xmm0
100adcc6:	f3 0f 10 80 fc 00 00 	movss  xmm0,DWORD PTR [eax+0xfc]
100adccd:	00 
100adcce:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adcd2:	f3 0f 58 80 cc 00 00 	addss  xmm0,DWORD PTR [eax+0xcc]
100adcd9:	00 
100adcda:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
100adce0:	f3 0f 10 51 10       	movss  xmm2,DWORD PTR [ecx+0x10]
100adce5:	f3 0f 5c d0          	subss  xmm2,xmm0
100adce9:	f3 0f 10 80 f4 00 00 	movss  xmm0,DWORD PTR [eax+0xf4]
100adcf0:	00 
100adcf1:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adcf5:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
100adcfa:	f3 0f 58 80 c4 00 00 	addss  xmm0,DWORD PTR [eax+0xc4]
100add01:	00 
100add02:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
100add08:	f3 0f 5c c8          	subss  xmm1,xmm0
100add0c:	f3 0f 11 4c 24 10    	movss  DWORD PTR [esp+0x10],xmm1
100add12:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100add17:	8b ce                	mov    ecx,esi
100add19:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100add1f:	e8 5c ee ff ff       	call   0x100acb80
100add24:	85 c0                	test   eax,eax
100add26:	0f 84 16 01 00 00    	je     0x100ade42
100add2c:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100add32:	84 db                	test   bl,bl
100add34:	79 0a                	jns    0x100add40
100add36:	f3 0f 58 c0          	addss  xmm0,xmm0
100add3a:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100add40:	f7 c3 00 00 02 00    	test   ebx,0x20000
100add46:	74 15                	je     0x100add5d
100add48:	0f 5a c0             	cvtps2pd xmm0,xmm0
100add4b:	f2 0f 59 05 f8 1d 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1df8
100add52:	10 
100add53:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100add57:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100add5d:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100add63:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
100add69:	f3 0f 59 c0          	mulss  xmm0,xmm0
100add6d:	f3 0f 59 c9          	mulss  xmm1,xmm1
100add71:	f3 0f 58 c8          	addss  xmm1,xmm0
100add75:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100add7b:	f3 0f 59 c0          	mulss  xmm0,xmm0
100add7f:	f3 0f 58 c8          	addss  xmm1,xmm0
100add83:	0f 5a c1             	cvtps2pd xmm0,xmm1
100add86:	0f 57 c9             	xorps  xmm1,xmm1
100add89:	66 0f 2e c8          	ucomisd xmm1,xmm0
100add8d:	77 06                	ja     0x100add95
100add8f:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100add93:	eb 05                	jmp    0x100add9a
100add95:	e8 f6 e0 0b 00       	call   0x1016be90
100add9a:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100add9e:	0f 57 d2             	xorps  xmm2,xmm2
100adda1:	0f 2e c2             	ucomiss xmm0,xmm2
100adda4:	9f                   	lahf
100adda5:	f6 c4 44             	test   ah,0x44
100adda8:	7a 1a                	jp     0x100addc4
100addaa:	c7 44 24 1c 00 00 00 	mov    DWORD PTR [esp+0x1c],0x0
100addb1:	00 
100addb2:	c7 44 24 20 00 00 00 	mov    DWORD PTR [esp+0x20],0x0
100addb9:	00 
100addba:	c7 44 24 24 00 00 80 	mov    DWORD PTR [esp+0x24],0x3f800000
100addc1:	3f 
100addc2:	eb 3b                	jmp    0x100addff
100addc4:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100addcb:	10 
100addcc:	f3 0f 5e c8          	divss  xmm1,xmm0
100addd0:	0f 28 c1             	movaps xmm0,xmm1
100addd3:	f3 0f 59 44 24 10    	mulss  xmm0,DWORD PTR [esp+0x10]
100addd9:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100adddf:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100adde5:	f3 0f 59 c1          	mulss  xmm0,xmm1
100adde9:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100addef:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100addf5:	f3 0f 59 c1          	mulss  xmm0,xmm1
100addf9:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
100addff:	f3 0f 7e 44 24 1c    	movq   xmm0,QWORD PTR [esp+0x1c]
100ade05:	8b ce                	mov    ecx,esi
100ade07:	8b 44 24 24          	mov    eax,DWORD PTR [esp+0x24]
100ade0b:	66 0f d6 05 28 2f 22 	movq   QWORD PTR ds:0x10222f28,xmm0
100ade12:	10 
100ade13:	a3 30 2f 22 10       	mov    ds:0x10222f30,eax
100ade18:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ade1b:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
100ade22:	00 
100ade23:	f3 0f 5c 44 24 0c    	subss  xmm0,DWORD PTR [esp+0xc]
100ade29:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
100ade30:	00 
100ade31:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ade34:	0f 2f 90 64 01 00 00 	comiss xmm2,DWORD PTR [eax+0x164]
100ade3b:	72 0f                	jb     0x100ade4c
100ade3d:	e8 fe e5 ff ff       	call   0x100ac440
100ade42:	33 c0                	xor    eax,eax
100ade44:	5e                   	pop    esi
100ade45:	5b                   	pop    ebx
100ade46:	8b e5                	mov    esp,ebp
100ade48:	5d                   	pop    ebp
100ade49:	c2 10 00             	ret    0x10
100ade4c:	e8 3f e4 ff ff       	call   0x100ac290
100ade51:	5e                   	pop    esi
100ade52:	b8 01 00 00 00       	mov    eax,0x1
100ade57:	5b                   	pop    ebx
100ade58:	8b e5                	mov    esp,ebp
100ade5a:	5d                   	pop    ebp
100ade5b:	c2 10 00             	ret    0x10
