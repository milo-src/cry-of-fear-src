
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026db0 <.text+0x25db0>:
10026db0:	55                   	push   ebp
10026db1:	8b ec                	mov    ebp,esp
10026db3:	83 e4 f8             	and    esp,0xfffffff8
10026db6:	83 ec 0c             	sub    esp,0xc
10026db9:	53                   	push   ebx
10026dba:	56                   	push   esi
10026dbb:	8b f1                	mov    esi,ecx
10026dbd:	57                   	push   edi
10026dbe:	8b be 28 01 00 00    	mov    edi,DWORD PTR [esi+0x128]
10026dc4:	83 ff 02             	cmp    edi,0x2
10026dc7:	75 15                	jne    0x10026dde
10026dc9:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10026dd0:	75 0c                	jne    0x10026dde
10026dd2:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10026dd9:	00 00 00 
10026ddc:	33 ff                	xor    edi,edi
10026dde:	8b 9e 60 01 00 00    	mov    ebx,DWORD PTR [esi+0x160]
10026de4:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10026de7:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10026dec:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10026df1:	f3 0f 59 c0          	mulss  xmm0,xmm0
10026df5:	f3 0f 59 c9          	mulss  xmm1,xmm1
10026df9:	f3 0f 58 c1          	addss  xmm0,xmm1
10026dfd:	0f 57 c9             	xorps  xmm1,xmm1
10026e00:	0f 5a c0             	cvtps2pd xmm0,xmm0
10026e03:	66 0f 2e c8          	ucomisd xmm1,xmm0
10026e07:	77 06                	ja     0x10026e0f
10026e09:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10026e0d:	eb 05                	jmp    0x10026e14
10026e0f:	e8 7c 50 14 00       	call   0x1016be90
10026e14:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10026e1b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10026e1f:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
10026e25:	0f 85 e3 03 00 00    	jne    0x1002720e
10026e2b:	83 ff 02             	cmp    edi,0x2
10026e2e:	0f 84 da 03 00 00    	je     0x1002720e
10026e34:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026e39:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10026e3d:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10026e44:	0f 86 c4 03 00 00    	jbe    0x1002720e
10026e4a:	8b cb                	mov    ecx,ebx
10026e4c:	e8 4f ef 0c 00       	call   0x100f5da0
10026e51:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10026e57:	85 c0                	test   eax,eax
10026e59:	0f 84 91 00 00 00    	je     0x10026ef0
10026e5f:	85 c9                	test   ecx,ecx
10026e61:	0f 85 1a 01 00 00    	jne    0x10026f81
10026e67:	8b 06                	mov    eax,DWORD PTR [esi]
10026e69:	51                   	push   ecx
10026e6a:	6a 01                	push   0x1
10026e6c:	6a 05                	push   0x5
10026e6e:	8b ce                	mov    ecx,esi
10026e70:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10026e77:	00 00 00 
10026e7a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026e80:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026e86:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026e89:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026e8f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026e92:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026e98:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026e9e:	83 c4 04             	add    esp,0x4
10026ea1:	50                   	push   eax
10026ea2:	e8 e9 84 fe ff       	call   0x1000f390
10026ea7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026eac:	83 c4 08             	add    esp,0x8
10026eaf:	d8 00                	fadd   DWORD PTR [eax]
10026eb1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026eb7:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10026ebd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026ec0:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026ec6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026ec9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026ecf:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026ed5:	83 c4 04             	add    esp,0x4
10026ed8:	50                   	push   eax
10026ed9:	e8 b2 84 fe ff       	call   0x1000f390
10026ede:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026ee3:	d8 00                	fadd   DWORD PTR [eax]
10026ee5:	d9 9e 2c 01 00 00    	fstp   DWORD PTR [esi+0x12c]
10026eeb:	e9 8e 00 00 00       	jmp    0x10026f7e
10026ef0:	83 f9 05             	cmp    ecx,0x5
10026ef3:	0f 85 88 00 00 00    	jne    0x10026f81
10026ef9:	8b 06                	mov    eax,DWORD PTR [esi]
10026efb:	8b ce                	mov    ecx,esi
10026efd:	6a 00                	push   0x0
10026eff:	6a 01                	push   0x1
10026f01:	6a 06                	push   0x6
10026f03:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026f09:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026f0f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026f12:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026f18:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026f1b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026f21:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026f27:	83 c4 04             	add    esp,0x4
10026f2a:	50                   	push   eax
10026f2b:	e8 60 84 fe ff       	call   0x1000f390
10026f30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026f35:	83 c4 08             	add    esp,0x8
10026f38:	d8 00                	fadd   DWORD PTR [eax]
10026f3a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026f40:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10026f46:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026f49:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026f4f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026f52:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026f58:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026f5e:	83 c4 04             	add    esp,0x4
10026f61:	50                   	push   eax
10026f62:	e8 29 84 fe ff       	call   0x1000f390
10026f67:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026f6c:	d8 00                	fadd   DWORD PTR [eax]
10026f6e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10026f75:	00 00 00 
10026f78:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10026f7e:	83 c4 08             	add    esp,0x8
10026f81:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10026f87:	0f 57 c0             	xorps  xmm0,xmm0
10026f8a:	0f 2f c8             	comiss xmm1,xmm0
10026f8d:	0f 86 c0 00 00 00    	jbe    0x10027053
10026f93:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026f99:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026f9c:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10026fa3:	00 04 00 
10026fa6:	0f 84 a7 00 00 00    	je     0x10027053
10026fac:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10026fb2:	83 f8 05             	cmp    eax,0x5
10026fb5:	0f 84 98 00 00 00    	je     0x10027053
10026fbb:	83 f8 01             	cmp    eax,0x1
10026fbe:	0f 84 8f 00 00 00    	je     0x10027053
10026fc4:	8b 06                	mov    eax,DWORD PTR [esi]
10026fc6:	8b ce                	mov    ecx,esi
10026fc8:	6a 00                	push   0x0
10026fca:	6a 01                	push   0x1
10026fcc:	6a 0a                	push   0xa
10026fce:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10026fd5:	00 00 00 
10026fd8:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026fde:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026fe4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026fe7:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026fed:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026ff0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026ff6:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026ffc:	83 c4 04             	add    esp,0x4
10026fff:	50                   	push   eax
10027000:	e8 8b 83 fe ff       	call   0x1000f390
10027005:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002700a:	83 c4 08             	add    esp,0x8
1002700d:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10027011:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
10027017:	0f 5a ca             	cvtps2pd xmm1,xmm2
1002701a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002701e:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10027025:	10 
10027026:	0f 5a c0             	cvtps2pd xmm0,xmm0
10027029:	f2 0f 58 c8          	addsd  xmm1,xmm0
1002702d:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10027031:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10027037:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1002703e:	00 
1002703f:	0f 57 c0             	xorps  xmm0,xmm0
10027042:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027047:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1002704b:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10027052:	00 
10027053:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10027059:	8b f9                	mov    edi,ecx
1002705b:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1002705e:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10027065:	00 04 00 
10027068:	0f 84 cf 00 00 00    	je     0x1002713d
1002706e:	0f 2f c8             	comiss xmm1,xmm0
10027071:	0f 86 c6 00 00 00    	jbe    0x1002713d
10027077:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1002707d:	83 f8 05             	cmp    eax,0x5
10027080:	0f 84 b7 00 00 00    	je     0x1002713d
10027086:	83 f8 01             	cmp    eax,0x1
10027089:	0f 85 ae 00 00 00    	jne    0x1002713d
1002708f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027094:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10027098:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1002709f:	0f 86 98 00 00 00    	jbe    0x1002713d
100270a5:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
100270aa:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
100270af:	f3 0f 59 c0          	mulss  xmm0,xmm0
100270b3:	f3 0f 59 c9          	mulss  xmm1,xmm1
100270b7:	f3 0f 58 c1          	addss  xmm0,xmm1
100270bb:	0f 57 c9             	xorps  xmm1,xmm1
100270be:	0f 5a c0             	cvtps2pd xmm0,xmm0
100270c1:	66 0f 2e c8          	ucomisd xmm1,xmm0
100270c5:	77 06                	ja     0x100270cd
100270c7:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100270cb:	eb 05                	jmp    0x100270d2
100270cd:	e8 be 4d 14 00       	call   0x1016be90
100270d2:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100270d6:	0f 57 c9             	xorps  xmm1,xmm1
100270d9:	0f 2e c1             	ucomiss xmm0,xmm1
100270dc:	9f                   	lahf
100270dd:	f6 c4 44             	test   ah,0x44
100270e0:	7b 5e                	jnp    0x10027140
100270e2:	8b 06                	mov    eax,DWORD PTR [esi]
100270e4:	8b ce                	mov    ecx,esi
100270e6:	6a 00                	push   0x0
100270e8:	6a 01                	push   0x1
100270ea:	6a 0b                	push   0xb
100270ec:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100270f2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100270f8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100270fb:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10027101:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027104:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002710a:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10027110:	83 c4 04             	add    esp,0x4
10027113:	50                   	push   eax
10027114:	e8 77 82 fe ff       	call   0x1000f390
10027119:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002711e:	83 c4 08             	add    esp,0x8
10027121:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10027127:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1002712b:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
10027131:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10027135:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1002713c:	00 
1002713d:	0f 57 c9             	xorps  xmm1,xmm1
10027140:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10027143:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1002714a:	00 04 00 
1002714d:	74 0b                	je     0x1002715a
1002714f:	0f 2f 4c 24 14       	comiss xmm1,DWORD PTR [esp+0x14]
10027154:	0f 82 b4 00 00 00    	jb     0x1002720e
1002715a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002715f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10027163:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1002716a:	0f 86 9e 00 00 00    	jbe    0x1002720e
10027170:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10027176:	83 f8 05             	cmp    eax,0x5
10027179:	0f 84 8f 00 00 00    	je     0x1002720e
1002717f:	83 f8 01             	cmp    eax,0x1
10027182:	0f 85 86 00 00 00    	jne    0x1002720e
10027188:	8b 06                	mov    eax,DWORD PTR [esi]
1002718a:	8b ce                	mov    ecx,esi
1002718c:	6a 00                	push   0x0
1002718e:	6a 01                	push   0x1
10027190:	6a 0c                	push   0xc
10027192:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10027198:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002719e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100271a1:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100271a7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100271aa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100271b0:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100271b6:	83 c4 04             	add    esp,0x4
100271b9:	50                   	push   eax
100271ba:	e8 d1 81 fe ff       	call   0x1000f390
100271bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100271c4:	dd d8                	fstp   st(0)
100271c6:	83 c4 08             	add    esp,0x8
100271c9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100271cd:	0f 5a c0             	cvtps2pd xmm0,xmm0
100271d0:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100271d7:	10 
100271d8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100271dc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100271e3:	00 
100271e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100271e9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100271ed:	0f 5a c0             	cvtps2pd xmm0,xmm0
100271f0:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100271f7:	00 00 00 
100271fa:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
10027201:	10 
10027202:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10027206:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1002720d:	00 
1002720e:	8b ce                	mov    ecx,esi
10027210:	e8 4b 63 0f 00       	call   0x1011d560
10027215:	5f                   	pop    edi
10027216:	5e                   	pop    esi
10027217:	5b                   	pop    ebx
10027218:	8b e5                	mov    esp,ebp
1002721a:	5d                   	pop    ebp
1002721b:	c3                   	ret
