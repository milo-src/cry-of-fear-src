
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10071240 <.text+0x70240>:
10071240:	55                   	push   ebp
10071241:	8b ec                	mov    ebp,esp
10071243:	83 e4 f8             	and    esp,0xfffffff8
10071246:	83 ec 08             	sub    esp,0x8
10071249:	56                   	push   esi
1007124a:	8b f1                	mov    esi,ecx
1007124c:	57                   	push   edi
1007124d:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10071253:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10071256:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1007125b:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10071260:	f3 0f 59 c0          	mulss  xmm0,xmm0
10071264:	f3 0f 59 c9          	mulss  xmm1,xmm1
10071268:	f3 0f 58 c1          	addss  xmm0,xmm1
1007126c:	0f 57 c9             	xorps  xmm1,xmm1
1007126f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10071272:	66 0f 2e c8          	ucomisd xmm1,xmm0
10071276:	77 06                	ja     0x1007127e
10071278:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1007127c:	eb 05                	jmp    0x10071283
1007127e:	e8 0d ac 0f 00       	call   0x1016be90
10071283:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1007128a:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1007128e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10071294:	0f 85 96 03 00 00    	jne    0x10071630
1007129a:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
100712a1:	0f 84 89 03 00 00    	je     0x10071630
100712a7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100712ac:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100712b0:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
100712b7:	0f 86 73 03 00 00    	jbe    0x10071630
100712bd:	8b cf                	mov    ecx,edi
100712bf:	e8 dc 4a 08 00       	call   0x100f5da0
100712c4:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
100712ca:	85 c0                	test   eax,eax
100712cc:	0f 84 8c 00 00 00    	je     0x1007135e
100712d2:	85 c9                	test   ecx,ecx
100712d4:	0f 85 fc 00 00 00    	jne    0x100713d6
100712da:	8b 06                	mov    eax,DWORD PTR [esi]
100712dc:	51                   	push   ecx
100712dd:	6a 01                	push   0x1
100712df:	6a 04                	push   0x4
100712e1:	8b ce                	mov    ecx,esi
100712e3:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
100712ea:	00 00 00 
100712ed:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100712f3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100712f9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100712fc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10071302:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10071305:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007130b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10071311:	83 c4 04             	add    esp,0x4
10071314:	50                   	push   eax
10071315:	e8 76 e0 f9 ff       	call   0x1000f390
1007131a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007131f:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10071323:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
10071329:	0f 5a ca             	cvtps2pd xmm1,xmm2
1007132c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10071330:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10071337:	10 
10071338:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007133b:	f2 0f 58 c8          	addsd  xmm1,xmm0
1007133f:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10071343:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007134a:	00 
1007134b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071350:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10071354:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1007135b:	00 
1007135c:	eb 75                	jmp    0x100713d3
1007135e:	83 f9 05             	cmp    ecx,0x5
10071361:	75 73                	jne    0x100713d6
10071363:	8b 06                	mov    eax,DWORD PTR [esi]
10071365:	8b ce                	mov    ecx,esi
10071367:	6a 00                	push   0x0
10071369:	6a 01                	push   0x1
1007136b:	6a 06                	push   0x6
1007136d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10071373:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10071379:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007137c:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10071382:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10071385:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007138b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10071391:	83 c4 04             	add    esp,0x4
10071394:	50                   	push   eax
10071395:	e8 f6 df f9 ff       	call   0x1000f390
1007139a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007139f:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100713a3:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100713a9:	0f 28 c1             	movaps xmm0,xmm1
100713ac:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100713b0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100713b7:	00 
100713b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100713bd:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100713c1:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100713c8:	00 00 00 
100713cb:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
100713d2:	00 
100713d3:	83 c4 08             	add    esp,0x8
100713d6:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
100713dc:	0f 57 c0             	xorps  xmm0,xmm0
100713df:	0f 2f c8             	comiss xmm1,xmm0
100713e2:	0f 86 c0 00 00 00    	jbe    0x100714a8
100713e8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100713ee:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100713f1:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100713f8:	00 04 00 
100713fb:	0f 84 a7 00 00 00    	je     0x100714a8
10071401:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10071407:	83 f8 05             	cmp    eax,0x5
1007140a:	0f 84 98 00 00 00    	je     0x100714a8
10071410:	83 f8 01             	cmp    eax,0x1
10071413:	0f 84 8f 00 00 00    	je     0x100714a8
10071419:	8b 06                	mov    eax,DWORD PTR [esi]
1007141b:	8b ce                	mov    ecx,esi
1007141d:	6a 00                	push   0x0
1007141f:	6a 01                	push   0x1
10071421:	6a 04                	push   0x4
10071423:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1007142a:	00 00 00 
1007142d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10071433:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10071439:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007143c:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10071442:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10071445:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007144b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10071451:	83 c4 04             	add    esp,0x4
10071454:	50                   	push   eax
10071455:	e8 36 df f9 ff       	call   0x1000f390
1007145a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007145f:	83 c4 08             	add    esp,0x8
10071462:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
10071466:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1007146c:	0f 5a ca             	cvtps2pd xmm1,xmm2
1007146f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10071473:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1007147a:	10 
1007147b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007147e:	f2 0f 58 c8          	addsd  xmm1,xmm0
10071482:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10071486:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1007148c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10071493:	00 
10071494:	0f 57 c0             	xorps  xmm0,xmm0
10071497:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007149c:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
100714a0:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
100714a7:	00 
100714a8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100714ae:	8b f9                	mov    edi,ecx
100714b0:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100714b3:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
100714ba:	00 04 00 
100714bd:	0f 84 cf 00 00 00    	je     0x10071592
100714c3:	0f 2f c8             	comiss xmm1,xmm0
100714c6:	0f 86 c6 00 00 00    	jbe    0x10071592
100714cc:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100714d2:	83 f8 05             	cmp    eax,0x5
100714d5:	0f 84 b7 00 00 00    	je     0x10071592
100714db:	83 f8 01             	cmp    eax,0x1
100714de:	0f 85 ae 00 00 00    	jne    0x10071592
100714e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100714e9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100714ed:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100714f4:	0f 86 98 00 00 00    	jbe    0x10071592
100714fa:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
100714ff:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10071504:	f3 0f 59 c0          	mulss  xmm0,xmm0
10071508:	f3 0f 59 c9          	mulss  xmm1,xmm1
1007150c:	f3 0f 58 c1          	addss  xmm0,xmm1
10071510:	0f 57 c9             	xorps  xmm1,xmm1
10071513:	0f 5a c0             	cvtps2pd xmm0,xmm0
10071516:	66 0f 2e c8          	ucomisd xmm1,xmm0
1007151a:	77 06                	ja     0x10071522
1007151c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10071520:	eb 05                	jmp    0x10071527
10071522:	e8 69 a9 0f 00       	call   0x1016be90
10071527:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1007152b:	0f 57 c9             	xorps  xmm1,xmm1
1007152e:	0f 2e c1             	ucomiss xmm0,xmm1
10071531:	9f                   	lahf
10071532:	f6 c4 44             	test   ah,0x44
10071535:	7b 5e                	jnp    0x10071595
10071537:	8b 06                	mov    eax,DWORD PTR [esi]
10071539:	8b ce                	mov    ecx,esi
1007153b:	6a 00                	push   0x0
1007153d:	6a 01                	push   0x1
1007153f:	6a 05                	push   0x5
10071541:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10071547:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007154d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10071550:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10071556:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10071559:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007155f:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10071565:	83 c4 04             	add    esp,0x4
10071568:	50                   	push   eax
10071569:	e8 22 de f9 ff       	call   0x1000f390
1007156e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071573:	83 c4 08             	add    esp,0x8
10071576:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1007157c:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
10071580:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
10071586:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007158a:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10071591:	00 
10071592:	0f 57 c9             	xorps  xmm1,xmm1
10071595:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10071598:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1007159f:	00 04 00 
100715a2:	74 0b                	je     0x100715af
100715a4:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
100715a9:	0f 82 81 00 00 00    	jb     0x10071630
100715af:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100715b4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100715b8:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100715bf:	76 6f                	jbe    0x10071630
100715c1:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100715c7:	83 f8 05             	cmp    eax,0x5
100715ca:	74 64                	je     0x10071630
100715cc:	83 f8 01             	cmp    eax,0x1
100715cf:	75 5f                	jne    0x10071630
100715d1:	8b 06                	mov    eax,DWORD PTR [esi]
100715d3:	8b ce                	mov    ecx,esi
100715d5:	6a 00                	push   0x0
100715d7:	6a 01                	push   0x1
100715d9:	6a 06                	push   0x6
100715db:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100715e1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100715e7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100715ea:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100715f0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100715f3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100715f9:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100715ff:	83 c4 04             	add    esp,0x4
10071602:	50                   	push   eax
10071603:	e8 88 dd f9 ff       	call   0x1000f390
10071608:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007160d:	83 c4 08             	add    esp,0x8
10071610:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
10071614:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1007161a:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007161e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10071625:	00 00 00 
10071628:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007162f:	00 
10071630:	8b ce                	mov    ecx,esi
10071632:	e8 29 bf 0a 00       	call   0x1011d560
10071637:	5f                   	pop    edi
10071638:	5e                   	pop    esi
10071639:	8b e5                	mov    esp,ebp
1007163b:	5d                   	pop    ebp
1007163c:	c3                   	ret
