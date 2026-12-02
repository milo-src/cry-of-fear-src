
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e160 <.text+0x8d160>:
1008e160:	55                   	push   ebp
1008e161:	8b ec                	mov    ebp,esp
1008e163:	83 ec 08             	sub    esp,0x8
1008e166:	8b c1                	mov    eax,ecx
1008e168:	0f 57 d2             	xorps  xmm2,xmm2
1008e16b:	83 78 18 00          	cmp    DWORD PTR [eax+0x18],0x0
1008e16f:	56                   	push   esi
1008e170:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008e173:	74 3a                	je     0x1008e1af
1008e175:	8b 48 30             	mov    ecx,DWORD PTR [eax+0x30]
1008e178:	f2 0f 10 58 08       	movsd  xmm3,QWORD PTR [eax+0x8]
1008e17d:	f3 0f 10 81 0c 03 00 	movss  xmm0,DWORD PTR [ecx+0x30c]
1008e184:	00 
1008e185:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008e188:	66 0f 2f c3          	comisd xmm0,xmm3
1008e18c:	77 21                	ja     0x1008e1af
1008e18e:	f2 0f 5c d8          	subsd  xmm3,xmm0
1008e192:	f3 0f 10 81 10 03 00 	movss  xmm0,DWORD PTR [ecx+0x310]
1008e199:	00 
1008e19a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008e19d:	f2 0f 59 d8          	mulsd  xmm3,xmm0
1008e1a1:	f3 0f 10 46 20       	movss  xmm0,DWORD PTR [esi+0x20]
1008e1a6:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008e1a9:	f2 0f 59 d8          	mulsd  xmm3,xmm0
1008e1ad:	eb 03                	jmp    0x1008e1b2
1008e1af:	0f 57 db             	xorps  xmm3,xmm3
1008e1b2:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e1b5:	8d 51 ff             	lea    edx,[ecx-0x1]
1008e1b8:	83 f9 01             	cmp    ecx,0x1
1008e1bb:	7f 05                	jg     0x1008e1c2
1008e1bd:	0f 57 c9             	xorps  xmm1,xmm1
1008e1c0:	eb 1d                	jmp    0x1008e1df
1008e1c2:	8b 40 30             	mov    eax,DWORD PTR [eax+0x30]
1008e1c5:	66 0f 6e c2          	movd   xmm0,edx
1008e1c9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008e1cc:	f3 0f 59 80 e0 02 00 	mulss  xmm0,DWORD PTR [eax+0x2e0]
1008e1d3:	00 
1008e1d4:	0f 5a c8             	cvtps2pd xmm1,xmm0
1008e1d7:	f2 0f 59 0d b0 17 15 	mulsd  xmm1,QWORD PTR ds:0x101517b0
1008e1de:	10 
1008e1df:	f6 46 24 01          	test   BYTE PTR [esi+0x24],0x1
1008e1e3:	f2 0f 58 cb          	addsd  xmm1,xmm3
1008e1e7:	5e                   	pop    esi
1008e1e8:	f2 0f 11 4d f8       	movsd  QWORD PTR [ebp-0x8],xmm1
1008e1ed:	74 4a                	je     0x1008e239
1008e1ef:	66 0f 6e da          	movd   xmm3,edx
1008e1f3:	f3 0f e6 db          	cvtdq2pd xmm3,xmm3
1008e1f7:	83 f9 01             	cmp    ecx,0x1
1008e1fa:	7e 1f                	jle    0x1008e21b
1008e1fc:	0f 28 c1             	movaps xmm0,xmm1
1008e1ff:	f2 0f 5e c3          	divsd  xmm0,xmm3
1008e203:	f2 0f 2c c0          	cvttsd2si eax,xmm0
1008e207:	0f af c2             	imul   eax,edx
1008e20a:	66 0f 6e c0          	movd   xmm0,eax
1008e20e:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008e212:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008e216:	f2 0f 11 4d f8       	movsd  QWORD PTR [ebp-0x8],xmm1
1008e21b:	66 0f 2f d1          	comisd xmm2,xmm1
1008e21f:	76 35                	jbe    0x1008e256
1008e221:	f2 0f 58 d9          	addsd  xmm3,xmm1
1008e225:	f2 0f 11 5d f8       	movsd  QWORD PTR [ebp-0x8],xmm3
1008e22a:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
1008e22d:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1008e230:	d9 45 08             	fld    DWORD PTR [ebp+0x8]
1008e233:	8b e5                	mov    esp,ebp
1008e235:	5d                   	pop    ebp
1008e236:	c2 04 00             	ret    0x4
1008e239:	66 0f 6e c1          	movd   xmm0,ecx
1008e23d:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008e241:	f2 0f 5c 05 c0 17 15 	subsd  xmm0,QWORD PTR ds:0x101517c0
1008e248:	10 
1008e249:	f2 0f 5d c1          	minsd  xmm0,xmm1
1008e24d:	f2 0f 5f d0          	maxsd  xmm2,xmm0
1008e251:	f2 0f 11 55 f8       	movsd  QWORD PTR [ebp-0x8],xmm2
1008e256:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
1008e259:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1008e25c:	d9 45 08             	fld    DWORD PTR [ebp+0x8]
1008e25f:	8b e5                	mov    esp,ebp
1008e261:	5d                   	pop    ebp
1008e262:	c2 04 00             	ret    0x4
