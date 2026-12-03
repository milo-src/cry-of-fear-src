
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e270 <.text+0x8d270>:
1008e270:	55                   	push   ebp
1008e271:	8b ec                	mov    ebp,esp
1008e273:	83 ec 14             	sub    esp,0x14
1008e276:	0f 57 c9             	xorps  xmm1,xmm1
1008e279:	56                   	push   esi
1008e27a:	8b f1                	mov    esi,ecx
1008e27c:	f2 0f 10 46 08       	movsd  xmm0,QWORD PTR [esi+0x8]
1008e281:	f2 0f 5c 46 10       	subsd  xmm0,QWORD PTR [esi+0x10]
1008e286:	66 0f 5a d0          	cvtpd2ps xmm2,xmm0
1008e28a:	0f 2f ca             	comiss xmm1,xmm2
1008e28d:	0f 87 09 02 00 00    	ja     0x1008e49c
1008e293:	f3 0f 10 05 f0 cc 13 	movss  xmm0,DWORD PTR ds:0x1013ccf0
1008e29a:	10 
1008e29b:	f3 0f 5d c2          	minss  xmm0,xmm2
1008e29f:	0f 2e c1             	ucomiss xmm0,xmm1
1008e2a2:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008e2a7:	9f                   	lahf
1008e2a8:	f6 c4 44             	test   ah,0x44
1008e2ab:	0f 8b eb 01 00 00    	jnp    0x1008e49c
1008e2b1:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e2b4:	8b 81 78 01 00 00    	mov    eax,DWORD PTR [ecx+0x178]
1008e2ba:	3b 46 20             	cmp    eax,DWORD PTR [esi+0x20]
1008e2bd:	0f 84 d9 01 00 00    	je     0x1008e49c
1008e2c3:	83 7e 1c 00          	cmp    DWORD PTR [esi+0x1c],0x0
1008e2c7:	0f 84 c0 00 00 00    	je     0x1008e38d
1008e2cd:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008e2d0:	f3 0f 10 80 48 0b 00 	movss  xmm0,DWORD PTR [eax+0xb48]
1008e2d7:	00 
1008e2d8:	f3 0f 5c 81 88 01 00 	subss  xmm0,DWORD PTR [ecx+0x188]
1008e2df:	00 
1008e2e0:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
1008e2e5:	f3 0f 10 80 4c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb4c]
1008e2ec:	00 
1008e2ed:	f3 0f 5c 81 8c 01 00 	subss  xmm0,DWORD PTR [ecx+0x18c]
1008e2f4:	00 
1008e2f5:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1008e2fa:	f3 0f 10 80 50 0b 00 	movss  xmm0,DWORD PTR [eax+0xb50]
1008e301:	00 
1008e302:	f3 0f 5c 81 90 01 00 	subss  xmm0,DWORD PTR [ecx+0x190]
1008e309:	00 
1008e30a:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1008e30f:	8b 80 48 0b 00 00    	mov    eax,DWORD PTR [eax+0xb48]
1008e315:	89 81 88 01 00 00    	mov    DWORD PTR [ecx+0x188],eax
1008e31b:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008e31e:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e321:	8b 80 4c 0b 00 00    	mov    eax,DWORD PTR [eax+0xb4c]
1008e327:	89 81 8c 01 00 00    	mov    DWORD PTR [ecx+0x18c],eax
1008e32d:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008e330:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e333:	8b 80 50 0b 00 00    	mov    eax,DWORD PTR [eax+0xb50]
1008e339:	89 81 90 01 00 00    	mov    DWORD PTR [ecx+0x190],eax
1008e33f:	8d 45 ec             	lea    eax,[ebp-0x14]
1008e342:	50                   	push   eax
1008e343:	e8 c8 61 00 00       	call   0x10094510
1008e348:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1008e34d:	0f 57 c0             	xorps  xmm0,xmm0
1008e350:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1008e353:	f3 0f 10 55 08       	movss  xmm2,DWORD PTR [ebp+0x8]
1008e358:	83 c4 04             	add    esp,0x4
1008e35b:	0f 2f c1             	comiss xmm0,xmm1
1008e35e:	f3 0f 11 56 40       	movss  DWORD PTR [esi+0x40],xmm2
1008e363:	73 11                	jae    0x1008e376
1008e365:	f3 0f 5e d1          	divss  xmm2,xmm1
1008e369:	f3 0f 10 05 30 f5 13 	movss  xmm0,DWORD PTR ds:0x1013f530
1008e370:	10 
1008e371:	0f 2f c2             	comiss xmm0,xmm2
1008e374:	76 4f                	jbe    0x1008e3c5
1008e376:	c7 46 40 00 00 00 00 	mov    DWORD PTR [esi+0x40],0x0
1008e37d:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1008e384:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1008e38b:	eb 5f                	jmp    0x1008e3ec
1008e38d:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008e390:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
1008e395:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
1008e39a:	f3 0f 10 40 74       	movss  xmm0,DWORD PTR [eax+0x74]
1008e39f:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1008e3a4:	f3 0f 10 40 78       	movss  xmm0,DWORD PTR [eax+0x78]
1008e3a9:	8d 45 ec             	lea    eax,[ebp-0x14]
1008e3ac:	50                   	push   eax
1008e3ad:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1008e3b2:	e8 59 61 00 00       	call   0x10094510
1008e3b7:	d8 4d fc             	fmul   DWORD PTR [ebp-0x4]
1008e3ba:	83 c4 04             	add    esp,0x4
1008e3bd:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1008e3c2:	d9 5e 40             	fstp   DWORD PTR [esi+0x40]
1008e3c5:	f3 0f 10 5d f0       	movss  xmm3,DWORD PTR [ebp-0x10]
1008e3ca:	0f 57 c0             	xorps  xmm0,xmm0
1008e3cd:	f3 0f 10 55 ec       	movss  xmm2,DWORD PTR [ebp-0x14]
1008e3d2:	0f 2e d8             	ucomiss xmm3,xmm0
1008e3d5:	9f                   	lahf
1008e3d6:	f6 c4 44             	test   ah,0x44
1008e3d9:	0f 8a cb 00 00 00    	jp     0x1008e4aa
1008e3df:	0f 2e d0             	ucomiss xmm2,xmm0
1008e3e2:	9f                   	lahf
1008e3e3:	f6 c4 44             	test   ah,0x44
1008e3e6:	0f 8a be 00 00 00    	jp     0x1008e4aa
1008e3ec:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008e3ef:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e3f2:	f3 0f 10 1d 24 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e424
1008e3f9:	10 
1008e3fa:	f3 0f 10 90 58 0b 00 	movss  xmm2,DWORD PTR [eax+0xb58]
1008e401:	00 
1008e402:	f3 0f 10 a1 84 01 00 	movss  xmm4,DWORD PTR [ecx+0x184]
1008e409:	00 
1008e40a:	f3 0f 5c d4          	subss  xmm2,xmm4
1008e40e:	0f 28 c2             	movaps xmm0,xmm2
1008e411:	f3 0f 5e c3          	divss  xmm0,xmm3
1008e415:	f3 0f 2c c0          	cvttss2si eax,xmm0
1008e419:	69 c0 68 01 00 00    	imul   eax,eax,0x168
1008e41f:	66 0f 6e c0          	movd   xmm0,eax
1008e423:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008e426:	f3 0f 5c d0          	subss  xmm2,xmm0
1008e42a:	0f 2f 15 1c e4 13 10 	comiss xmm2,DWORD PTR ds:0x1013e41c
1008e431:	76 04                	jbe    0x1008e437
1008e433:	f3 0f 5c d3          	subss  xmm2,xmm3
1008e437:	f3 0f 10 05 2c e4 13 	movss  xmm0,DWORD PTR ds:0x1013e42c
1008e43e:	10 
1008e43f:	0f 2f c2             	comiss xmm0,xmm2
1008e442:	76 04                	jbe    0x1008e448
1008e444:	f3 0f 58 d3          	addss  xmm2,xmm3
1008e448:	f3 0f 10 05 e0 a2 14 	movss  xmm0,DWORD PTR ds:0x1014a2e0
1008e44f:	10 
1008e450:	0f 2f c1             	comiss xmm0,xmm1
1008e453:	76 08                	jbe    0x1008e45d
1008e455:	f3 0f 59 0d 00 ef 13 	mulss  xmm1,DWORD PTR ds:0x1013ef00
1008e45c:	10 
1008e45d:	f3 0f 59 ca          	mulss  xmm1,xmm2
1008e461:	f3 0f 58 cc          	addss  xmm1,xmm4
1008e465:	f3 0f 11 89 84 01 00 	movss  DWORD PTR [ecx+0x184],xmm1
1008e46c:	00 
1008e46d:	8b 4e 38             	mov    ecx,DWORD PTR [esi+0x38]
1008e470:	f3 0f 10 89 84 01 00 	movss  xmm1,DWORD PTR [ecx+0x184]
1008e477:	00 
1008e478:	0f 28 c1             	movaps xmm0,xmm1
1008e47b:	f3 0f 5e c3          	divss  xmm0,xmm3
1008e47f:	f3 0f 2c c0          	cvttss2si eax,xmm0
1008e483:	69 c0 68 01 00 00    	imul   eax,eax,0x168
1008e489:	66 0f 6e c0          	movd   xmm0,eax
1008e48d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008e490:	f3 0f 5c c8          	subss  xmm1,xmm0
1008e494:	f3 0f 11 89 84 01 00 	movss  DWORD PTR [ecx+0x184],xmm1
1008e49b:	00 
1008e49c:	c7 46 40 00 00 00 00 	mov    DWORD PTR [esi+0x40],0x0
1008e4a3:	5e                   	pop    esi
1008e4a4:	8b e5                	mov    esp,ebp
1008e4a6:	5d                   	pop    ebp
1008e4a7:	c2 04 00             	ret    0x4
1008e4aa:	0f 5a c3             	cvtps2pd xmm0,xmm3
1008e4ad:	f2 0f 11 45 f8       	movsd  QWORD PTR [ebp-0x8],xmm0
1008e4b2:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
1008e4b5:	0f 5a c2             	cvtps2pd xmm0,xmm2
1008e4b8:	f2 0f 11 45 f8       	movsd  QWORD PTR [ebp-0x8],xmm0
1008e4bd:	dd 45 f8             	fld    QWORD PTR [ebp-0x8]
1008e4c0:	e8 6b 97 06 00       	call   0x100f7c30
1008e4c5:	dd 5d f8             	fstp   QWORD PTR [ebp-0x8]
1008e4c8:	f2 0f 10 45 f8       	movsd  xmm0,QWORD PTR [ebp-0x8]
1008e4cd:	f2 0f 59 05 00 e4 13 	mulsd  xmm0,QWORD PTR ds:0x1013e400
1008e4d4:	10 
1008e4d5:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008e4d8:	f2 0f 5e 05 f8 e3 13 	divsd  xmm0,QWORD PTR ds:0x1013e3f8
1008e4df:	10 
1008e4e0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008e4e4:	f3 0f 11 80 84 01 00 	movss  DWORD PTR [eax+0x184],xmm0
1008e4eb:	00 
1008e4ec:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008e4ef:	f3 0f 10 80 84 01 00 	movss  xmm0,DWORD PTR [eax+0x184]
1008e4f6:	00 
1008e4f7:	0f 2f 05 1c e4 13 10 	comiss xmm0,DWORD PTR ds:0x1013e41c
1008e4fe:	76 0d                	jbe    0x1008e50d
1008e500:	c7 80 84 01 00 00 00 	mov    DWORD PTR [eax+0x184],0x43340000
1008e507:	00 34 43 
1008e50a:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
1008e50d:	f3 0f 10 05 2c e4 13 	movss  xmm0,DWORD PTR ds:0x1013e42c
1008e514:	10 
1008e515:	0f 2f 80 84 01 00 00 	comiss xmm0,DWORD PTR [eax+0x184]
1008e51c:	76 85                	jbe    0x1008e4a3
1008e51e:	c7 80 84 01 00 00 00 	mov    DWORD PTR [eax+0x184],0xc3340000
1008e525:	00 34 c3 
1008e528:	5e                   	pop    esi
1008e529:	8b e5                	mov    esp,ebp
1008e52b:	5d                   	pop    ebp
1008e52c:	c2 04 00             	ret    0x4
