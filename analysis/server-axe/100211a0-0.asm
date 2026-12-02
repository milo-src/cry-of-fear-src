
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100211a0 <.text+0x201a0>:
100211a0:	55                   	push   ebp
100211a1:	8b ec                	mov    ebp,esp
100211a3:	83 e4 f8             	and    esp,0xfffffff8
100211a6:	83 ec 08             	sub    esp,0x8
100211a9:	56                   	push   esi
100211aa:	8b f1                	mov    esi,ecx
100211ac:	57                   	push   edi
100211ad:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100211b3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100211b6:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
100211bb:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
100211c0:	f3 0f 59 c0          	mulss  xmm0,xmm0
100211c4:	f3 0f 59 c9          	mulss  xmm1,xmm1
100211c8:	f3 0f 58 c1          	addss  xmm0,xmm1
100211cc:	0f 57 c9             	xorps  xmm1,xmm1
100211cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
100211d2:	66 0f 2e c8          	ucomisd xmm1,xmm0
100211d6:	77 06                	ja     0x100211de
100211d8:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100211dc:	eb 05                	jmp    0x100211e3
100211de:	e8 ad ac 14 00       	call   0x1016be90
100211e3:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
100211ea:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100211ee:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100211f4:	0f 85 a4 03 00 00    	jne    0x1002159e
100211fa:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10021201:	0f 85 97 03 00 00    	jne    0x1002159e
10021207:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1002120e:	0f 84 8a 03 00 00    	je     0x1002159e
10021214:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021219:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002121d:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10021224:	0f 86 74 03 00 00    	jbe    0x1002159e
1002122a:	8b cf                	mov    ecx,edi
1002122c:	e8 6f 4b 0d 00       	call   0x100f5da0
10021231:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10021237:	85 c0                	test   eax,eax
10021239:	0f 84 8c 00 00 00    	je     0x100212cb
1002123f:	85 c9                	test   ecx,ecx
10021241:	0f 85 fc 00 00 00    	jne    0x10021343
10021247:	8b 06                	mov    eax,DWORD PTR [esi]
10021249:	51                   	push   ecx
1002124a:	6a 01                	push   0x1
1002124c:	6a 04                	push   0x4
1002124e:	8b ce                	mov    ecx,esi
10021250:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10021257:	00 00 00 
1002125a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10021260:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10021266:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10021269:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002126f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10021272:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10021278:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002127e:	83 c4 04             	add    esp,0x4
10021281:	50                   	push   eax
10021282:	e8 09 e1 fe ff       	call   0x1000f390
10021287:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002128c:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10021290:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
10021296:	0f 5a ca             	cvtps2pd xmm1,xmm2
10021299:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002129d:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100212a4:	10 
100212a5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100212a8:	f2 0f 58 c8          	addsd  xmm1,xmm0
100212ac:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100212b0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100212b7:	00 
100212b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100212bd:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
100212c1:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
100212c8:	00 
100212c9:	eb 75                	jmp    0x10021340
100212cb:	83 f9 05             	cmp    ecx,0x5
100212ce:	75 73                	jne    0x10021343
100212d0:	8b 06                	mov    eax,DWORD PTR [esi]
100212d2:	8b ce                	mov    ecx,esi
100212d4:	6a 00                	push   0x0
100212d6:	6a 01                	push   0x1
100212d8:	6a 06                	push   0x6
100212da:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100212e0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100212e6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100212e9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100212ef:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100212f2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100212f8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100212fe:	83 c4 04             	add    esp,0x4
10021301:	50                   	push   eax
10021302:	e8 89 e0 fe ff       	call   0x1000f390
10021307:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002130c:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10021310:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10021316:	0f 28 c1             	movaps xmm0,xmm1
10021319:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002131d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10021324:	00 
10021325:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002132a:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1002132e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10021335:	00 00 00 
10021338:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1002133f:	00 
10021340:	83 c4 08             	add    esp,0x8
10021343:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10021349:	0f 57 c0             	xorps  xmm0,xmm0
1002134c:	0f 2f c8             	comiss xmm1,xmm0
1002134f:	0f 86 a9 00 00 00    	jbe    0x100213fe
10021355:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002135b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002135e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10021365:	00 04 00 
10021368:	0f 84 90 00 00 00    	je     0x100213fe
1002136e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10021374:	83 f8 05             	cmp    eax,0x5
10021377:	0f 84 81 00 00 00    	je     0x100213fe
1002137d:	83 f8 01             	cmp    eax,0x1
10021380:	74 7c                	je     0x100213fe
10021382:	8b 06                	mov    eax,DWORD PTR [esi]
10021384:	8b ce                	mov    ecx,esi
10021386:	6a 00                	push   0x0
10021388:	6a 01                	push   0x1
1002138a:	6a 04                	push   0x4
1002138c:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10021393:	00 00 00 
10021396:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002139c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100213a2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100213a5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100213ab:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100213ae:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100213b4:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100213ba:	83 c4 04             	add    esp,0x4
100213bd:	50                   	push   eax
100213be:	e8 cd df fe ff       	call   0x1000f390
100213c3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100213c8:	83 c4 08             	add    esp,0x8
100213cb:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
100213cf:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
100213d5:	0f 28 c1             	movaps xmm0,xmm1
100213d8:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100213dc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100213e3:	00 
100213e4:	0f 57 c0             	xorps  xmm0,xmm0
100213e7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100213ec:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100213f0:	f3 0f 11 8e 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm1
100213f7:	00 
100213f8:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
100213fe:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10021404:	8b f9                	mov    edi,ecx
10021406:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10021409:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10021410:	00 04 00 
10021413:	0f 84 cf 00 00 00    	je     0x100214e8
10021419:	0f 2f c8             	comiss xmm1,xmm0
1002141c:	0f 86 c6 00 00 00    	jbe    0x100214e8
10021422:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10021428:	83 f8 05             	cmp    eax,0x5
1002142b:	0f 84 b7 00 00 00    	je     0x100214e8
10021431:	83 f8 01             	cmp    eax,0x1
10021434:	0f 85 ae 00 00 00    	jne    0x100214e8
1002143a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002143f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10021443:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1002144a:	0f 86 98 00 00 00    	jbe    0x100214e8
10021450:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10021455:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1002145a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1002145e:	f3 0f 59 c9          	mulss  xmm1,xmm1
10021462:	f3 0f 58 c1          	addss  xmm0,xmm1
10021466:	0f 57 c9             	xorps  xmm1,xmm1
10021469:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002146c:	66 0f 2e c8          	ucomisd xmm1,xmm0
10021470:	77 06                	ja     0x10021478
10021472:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10021476:	eb 05                	jmp    0x1002147d
10021478:	e8 13 aa 14 00       	call   0x1016be90
1002147d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10021481:	0f 57 c9             	xorps  xmm1,xmm1
10021484:	0f 2e c1             	ucomiss xmm0,xmm1
10021487:	9f                   	lahf
10021488:	f6 c4 44             	test   ah,0x44
1002148b:	7b 5e                	jnp    0x100214eb
1002148d:	8b 06                	mov    eax,DWORD PTR [esi]
1002148f:	8b ce                	mov    ecx,esi
10021491:	6a 00                	push   0x0
10021493:	6a 01                	push   0x1
10021495:	6a 05                	push   0x5
10021497:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002149d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100214a3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100214a6:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100214ac:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100214af:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100214b5:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100214bb:	83 c4 04             	add    esp,0x4
100214be:	50                   	push   eax
100214bf:	e8 cc de fe ff       	call   0x1000f390
100214c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100214c9:	83 c4 08             	add    esp,0x8
100214cc:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100214d2:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
100214d6:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
100214dc:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100214e0:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100214e7:	00 
100214e8:	0f 57 c9             	xorps  xmm1,xmm1
100214eb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100214ee:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100214f5:	00 04 00 
100214f8:	74 0b                	je     0x10021505
100214fa:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
100214ff:	0f 82 99 00 00 00    	jb     0x1002159e
10021505:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002150a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002150e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10021515:	0f 86 83 00 00 00    	jbe    0x1002159e
1002151b:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10021521:	83 f8 05             	cmp    eax,0x5
10021524:	74 78                	je     0x1002159e
10021526:	83 f8 01             	cmp    eax,0x1
10021529:	75 73                	jne    0x1002159e
1002152b:	8b 06                	mov    eax,DWORD PTR [esi]
1002152d:	8b ce                	mov    ecx,esi
1002152f:	6a 00                	push   0x0
10021531:	6a 01                	push   0x1
10021533:	6a 06                	push   0x6
10021535:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002153b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10021541:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10021544:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002154a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002154d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10021553:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10021559:	83 c4 04             	add    esp,0x4
1002155c:	50                   	push   eax
1002155d:	e8 2e de fe ff       	call   0x1000f390
10021562:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021567:	83 c4 08             	add    esp,0x8
1002156a:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1002156e:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10021574:	0f 28 c1             	movaps xmm0,xmm1
10021577:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002157b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10021582:	00 
10021583:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021588:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1002158c:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10021593:	00 00 00 
10021596:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1002159d:	00 
1002159e:	8b ce                	mov    ecx,esi
100215a0:	e8 bb bf 0f 00       	call   0x1011d560
100215a5:	5f                   	pop    edi
100215a6:	5e                   	pop    esi
100215a7:	8b e5                	mov    esp,ebp
100215a9:	5d                   	pop    ebp
100215aa:	c3                   	ret
