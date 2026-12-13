
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050260 <.text+0x4f260>:
10050260:	55                   	push   ebp
10050261:	8b ec                	mov    ebp,esp
10050263:	83 e4 f8             	and    esp,0xfffffff8
10050266:	83 ec 0c             	sub    esp,0xc
10050269:	53                   	push   ebx
1005026a:	56                   	push   esi
1005026b:	8b f1                	mov    esi,ecx
1005026d:	57                   	push   edi
1005026e:	8b be 28 01 00 00    	mov    edi,DWORD PTR [esi+0x128]
10050274:	83 ff 02             	cmp    edi,0x2
10050277:	75 15                	jne    0x1005028e
10050279:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10050280:	75 0c                	jne    0x1005028e
10050282:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10050289:	00 00 00 
1005028c:	33 ff                	xor    edi,edi
1005028e:	8b 9e 60 01 00 00    	mov    ebx,DWORD PTR [esi+0x160]
10050294:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10050297:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1005029c:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
100502a1:	f3 0f 59 c0          	mulss  xmm0,xmm0
100502a5:	f3 0f 59 c9          	mulss  xmm1,xmm1
100502a9:	f3 0f 58 c1          	addss  xmm0,xmm1
100502ad:	0f 57 c9             	xorps  xmm1,xmm1
100502b0:	0f 5a c0             	cvtps2pd xmm0,xmm0
100502b3:	66 0f 2e c8          	ucomisd xmm1,xmm0
100502b7:	77 06                	ja     0x100502bf
100502b9:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100502bd:	eb 05                	jmp    0x100502c4
100502bf:	e8 cc bb 11 00       	call   0x1016be90
100502c4:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
100502cb:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100502cf:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100502d5:	0f 85 aa 03 00 00    	jne    0x10050685
100502db:	83 ff 02             	cmp    edi,0x2
100502de:	0f 84 a1 03 00 00    	je     0x10050685
100502e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100502e9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100502ed:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
100502f4:	0f 86 8b 03 00 00    	jbe    0x10050685
100502fa:	8b cb                	mov    ecx,ebx
100502fc:	e8 9f 5a 0a 00       	call   0x100f5da0
10050301:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10050307:	85 c0                	test   eax,eax
10050309:	0f 84 8c 00 00 00    	je     0x1005039b
1005030f:	85 c9                	test   ecx,ecx
10050311:	0f 85 fc 00 00 00    	jne    0x10050413
10050317:	8b 06                	mov    eax,DWORD PTR [esi]
10050319:	51                   	push   ecx
1005031a:	6a 01                	push   0x1
1005031c:	6a 0b                	push   0xb
1005031e:	8b ce                	mov    ecx,esi
10050320:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10050327:	00 00 00 
1005032a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050330:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050336:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10050339:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005033f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050342:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050348:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005034e:	83 c4 04             	add    esp,0x4
10050351:	50                   	push   eax
10050352:	e8 39 f0 fb ff       	call   0x1000f390
10050357:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005035c:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
10050360:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [esp+0x18]
10050366:	0f 5a ca             	cvtps2pd xmm1,xmm2
10050369:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005036d:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10050374:	10 
10050375:	0f 5a c0             	cvtps2pd xmm0,xmm0
10050378:	f2 0f 58 c8          	addsd  xmm1,xmm0
1005037c:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10050380:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10050387:	00 
10050388:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005038d:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10050391:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10050398:	00 
10050399:	eb 75                	jmp    0x10050410
1005039b:	83 f9 05             	cmp    ecx,0x5
1005039e:	75 73                	jne    0x10050413
100503a0:	8b 06                	mov    eax,DWORD PTR [esi]
100503a2:	8b ce                	mov    ecx,esi
100503a4:	6a 00                	push   0x0
100503a6:	6a 01                	push   0x1
100503a8:	6a 0c                	push   0xc
100503aa:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100503b0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100503b6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100503b9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100503bf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100503c2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100503c8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100503ce:	83 c4 04             	add    esp,0x4
100503d1:	50                   	push   eax
100503d2:	e8 b9 ef fb ff       	call   0x1000f390
100503d7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100503dc:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
100503e0:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
100503e6:	0f 28 c1             	movaps xmm0,xmm1
100503e9:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100503ed:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100503f4:	00 
100503f5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100503fa:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100503fe:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10050405:	00 00 00 
10050408:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1005040f:	00 
10050410:	83 c4 08             	add    esp,0x8
10050413:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10050419:	0f 57 c0             	xorps  xmm0,xmm0
1005041c:	0f 2f c8             	comiss xmm1,xmm0
1005041f:	0f 86 c0 00 00 00    	jbe    0x100504e5
10050425:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005042b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005042e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10050435:	00 04 00 
10050438:	0f 84 a7 00 00 00    	je     0x100504e5
1005043e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10050444:	83 f8 05             	cmp    eax,0x5
10050447:	0f 84 98 00 00 00    	je     0x100504e5
1005044d:	83 f8 01             	cmp    eax,0x1
10050450:	0f 84 8f 00 00 00    	je     0x100504e5
10050456:	8b 06                	mov    eax,DWORD PTR [esi]
10050458:	8b ce                	mov    ecx,esi
1005045a:	6a 00                	push   0x0
1005045c:	6a 01                	push   0x1
1005045e:	6a 05                	push   0x5
10050460:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10050467:	00 00 00 
1005046a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050470:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050476:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10050479:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005047f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050482:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050488:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005048e:	83 c4 04             	add    esp,0x4
10050491:	50                   	push   eax
10050492:	e8 f9 ee fb ff       	call   0x1000f390
10050497:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005049c:	83 c4 08             	add    esp,0x8
1005049f:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100504a3:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
100504a9:	0f 5a ca             	cvtps2pd xmm1,xmm2
100504ac:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100504b0:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100504b7:	10 
100504b8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100504bb:	f2 0f 58 c8          	addsd  xmm1,xmm0
100504bf:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100504c3:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100504c9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100504d0:	00 
100504d1:	0f 57 c0             	xorps  xmm0,xmm0
100504d4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100504d9:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
100504dd:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
100504e4:	00 
100504e5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100504eb:	8b f9                	mov    edi,ecx
100504ed:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100504f0:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
100504f7:	00 04 00 
100504fa:	0f 84 cf 00 00 00    	je     0x100505cf
10050500:	0f 2f c8             	comiss xmm1,xmm0
10050503:	0f 86 c6 00 00 00    	jbe    0x100505cf
10050509:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005050f:	83 f8 05             	cmp    eax,0x5
10050512:	0f 84 b7 00 00 00    	je     0x100505cf
10050518:	83 f8 01             	cmp    eax,0x1
1005051b:	0f 85 ae 00 00 00    	jne    0x100505cf
10050521:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050526:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005052a:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10050531:	0f 86 98 00 00 00    	jbe    0x100505cf
10050537:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1005053c:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10050541:	f3 0f 59 c0          	mulss  xmm0,xmm0
10050545:	f3 0f 59 c9          	mulss  xmm1,xmm1
10050549:	f3 0f 58 c1          	addss  xmm0,xmm1
1005054d:	0f 57 c9             	xorps  xmm1,xmm1
10050550:	0f 5a c0             	cvtps2pd xmm0,xmm0
10050553:	66 0f 2e c8          	ucomisd xmm1,xmm0
10050557:	77 06                	ja     0x1005055f
10050559:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1005055d:	eb 05                	jmp    0x10050564
1005055f:	e8 2c b9 11 00       	call   0x1016be90
10050564:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10050568:	0f 57 c9             	xorps  xmm1,xmm1
1005056b:	0f 2e c1             	ucomiss xmm0,xmm1
1005056e:	9f                   	lahf
1005056f:	f6 c4 44             	test   ah,0x44
10050572:	7b 5e                	jnp    0x100505d2
10050574:	8b 06                	mov    eax,DWORD PTR [esi]
10050576:	8b ce                	mov    ecx,esi
10050578:	6a 00                	push   0x0
1005057a:	6a 01                	push   0x1
1005057c:	6a 01                	push   0x1
1005057e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050584:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005058a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005058d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10050593:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050596:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005059c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100505a2:	83 c4 04             	add    esp,0x4
100505a5:	50                   	push   eax
100505a6:	e8 e5 ed fb ff       	call   0x1000f390
100505ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100505b0:	83 c4 08             	add    esp,0x8
100505b3:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100505b9:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100505bd:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
100505c3:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100505c7:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100505ce:	00 
100505cf:	0f 57 c9             	xorps  xmm1,xmm1
100505d2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100505d5:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100505dc:	00 04 00 
100505df:	74 0b                	je     0x100505ec
100505e1:	0f 2f 4c 24 14       	comiss xmm1,DWORD PTR [esp+0x14]
100505e6:	0f 82 99 00 00 00    	jb     0x10050685
100505ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100505f1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100505f5:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100505fc:	0f 86 83 00 00 00    	jbe    0x10050685
10050602:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10050608:	83 f8 05             	cmp    eax,0x5
1005060b:	74 78                	je     0x10050685
1005060d:	83 f8 01             	cmp    eax,0x1
10050610:	75 73                	jne    0x10050685
10050612:	8b 06                	mov    eax,DWORD PTR [esi]
10050614:	8b ce                	mov    ecx,esi
10050616:	6a 00                	push   0x0
10050618:	6a 01                	push   0x1
1005061a:	6a 06                	push   0x6
1005061c:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050622:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050628:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005062b:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10050631:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050634:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005063a:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10050640:	83 c4 04             	add    esp,0x4
10050643:	50                   	push   eax
10050644:	e8 47 ed fb ff       	call   0x1000f390
10050649:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005064e:	83 c4 08             	add    esp,0x8
10050651:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
10050655:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1005065b:	0f 28 c1             	movaps xmm0,xmm1
1005065e:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10050662:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10050669:	00 
1005066a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005066f:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10050673:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005067a:	00 00 00 
1005067d:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10050684:	00 
10050685:	8b ce                	mov    ecx,esi
10050687:	e8 d4 ce 0c 00       	call   0x1011d560
1005068c:	5f                   	pop    edi
1005068d:	5e                   	pop    esi
1005068e:	5b                   	pop    ebx
1005068f:	8b e5                	mov    esp,ebp
10050691:	5d                   	pop    ebp
10050692:	c3                   	ret
