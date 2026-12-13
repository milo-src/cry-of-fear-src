
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10064320 <.text+0x63320>:
10064320:	55                   	push   ebp
10064321:	8b ec                	mov    ebp,esp
10064323:	83 e4 f8             	and    esp,0xfffffff8
10064326:	83 ec 18             	sub    esp,0x18
10064329:	56                   	push   esi
1006432a:	8b f1                	mov    esi,ecx
1006432c:	57                   	push   edi
1006432d:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10064334:	74 1f                	je     0x10064355
10064336:	80 be fd 01 00 00 00 	cmp    BYTE PTR [esi+0x1fd],0x0
1006433d:	75 16                	jne    0x10064355
1006433f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064345:	f6 80 b0 22 00 00 01 	test   BYTE PTR [eax+0x22b0],0x1
1006434c:	74 07                	je     0x10064355
1006434e:	c6 86 fd 01 00 00 01 	mov    BYTE PTR [esi+0x1fd],0x1
10064355:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
1006435c:	0f 85 23 01 00 00    	jne    0x10064485
10064362:	6a 00                	push   0x0
10064364:	68 80 00 00 00       	push   0x80
10064369:	83 ec 08             	sub    esp,0x8
1006436c:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
10064373:	00 
10064374:	8d 44 24 24          	lea    eax,[esp+0x24]
10064378:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
1006437f:	00 
10064380:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
10064387:	00 
10064388:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1006438f:	3f 
10064390:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10064397:	50                   	push   eax
10064398:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006439e:	e8 5d 58 0b 00       	call   0x10119c00
100643a3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100643a9:	83 c4 18             	add    esp,0x18
100643ac:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
100643b3:	08 00 00 
100643b6:	0f 84 b1 00 00 00    	je     0x1006446d
100643bc:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
100643c2:	83 ec 08             	sub    esp,0x8
100643c5:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
100643cc:	40 
100643cd:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
100643d4:	6a 09                	push   0x9
100643d6:	6a 05                	push   0x5
100643d8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100643de:	83 c4 04             	add    esp,0x4
100643e1:	66 0f 6e c0          	movd   xmm0,eax
100643e5:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100643e8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100643ed:	6a 09                	push   0x9
100643ef:	6a 05                	push   0x5
100643f1:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100643f7:	83 c4 04             	add    esp,0x4
100643fa:	66 0f 6e c0          	movd   xmm0,eax
100643fe:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064404:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10064407:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006440a:	83 c0 08             	add    eax,0x8
1006440d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10064412:	50                   	push   eax
10064413:	e8 c8 59 0b 00       	call   0x10119de0
10064418:	6a 02                	push   0x2
1006441a:	6a 00                	push   0x0
1006441c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10064422:	83 c4 1c             	add    esp,0x1c
10064425:	83 f8 02             	cmp    eax,0x2
10064428:	75 43                	jne    0x1006446d
1006442a:	6a 0f                	push   0xf
1006442c:	6a 00                	push   0x0
1006442e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10064434:	83 c4 08             	add    esp,0x8
10064437:	83 c0 5a             	add    eax,0x5a
1006443a:	50                   	push   eax
1006443b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064441:	6a 00                	push   0x0
10064443:	83 ec 08             	sub    esp,0x8
10064446:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10064449:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10064450:	3f 
10064451:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10064458:	68 30 8b 1a 10       	push   0x101a8b30
1006445d:	6a 00                	push   0x0
1006445f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10064465:	e8 86 85 09 00       	call   0x100fc9f0
1006446a:	83 c4 1c             	add    esp,0x1c
1006446d:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
10064473:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
10064479:	7c 0a                	jl     0x10064485
1006447b:	8b 06                	mov    eax,DWORD PTR [esi]
1006447d:	8b ce                	mov    ecx,esi
1006447f:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
10064485:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
1006448c:	0f 85 bd 00 00 00    	jne    0x1006454f
10064492:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10064498:	85 c9                	test   ecx,ecx
1006449a:	0f 84 85 00 00 00    	je     0x10064525
100644a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100644a5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100644a9:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100644b0:	76 73                	jbe    0x10064525
100644b2:	0f 5a c0             	cvtps2pd xmm0,xmm0
100644b5:	6a 00                	push   0x0
100644b7:	6a 01                	push   0x1
100644b9:	6a 0e                	push   0xe
100644bb:	8b ce                	mov    ecx,esi
100644bd:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100644c4:	10 
100644c5:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100644c9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100644d0:	00 
100644d1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100644d6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100644da:	0f 5a c0             	cvtps2pd xmm0,xmm0
100644dd:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
100644e4:	10 
100644e5:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100644e9:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100644f0:	00 
100644f1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100644f6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100644fa:	8b 06                	mov    eax,DWORD PTR [esi]
100644fc:	0f 5a c0             	cvtps2pd xmm0,xmm0
100644ff:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10064506:	00 00 00 
10064509:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
10064510:	10 
10064511:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10064515:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1006451c:	00 
1006451d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10064523:	eb 2a                	jmp    0x1006454f
10064525:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006452a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006452e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10064535:	76 18                	jbe    0x1006454f
10064537:	85 c9                	test   ecx,ecx
10064539:	75 14                	jne    0x1006454f
1006453b:	8b 06                	mov    eax,DWORD PTR [esi]
1006453d:	8b ce                	mov    ecx,esi
1006453f:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
10064546:	00 00 00 
10064549:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
1006454f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10064556:	0f 85 8f 00 00 00    	jne    0x100645eb
1006455c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10064563:	0f 85 82 00 00 00    	jne    0x100645eb
10064569:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006456e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064572:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10064579:	76 70                	jbe    0x100645eb
1006457b:	0f 2f 86 d0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d0]
10064582:	76 67                	jbe    0x100645eb
10064584:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1006458b:	76 5e                	jbe    0x100645eb
1006458d:	68 8c ec 1a 10       	push   0x101aec8c
10064592:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10064598:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1006459c:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100645a2:	83 c4 04             	add    esp,0x4
100645a5:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100645ac:	9f                   	lahf
100645ad:	f6 c4 44             	test   ah,0x44
100645b0:	7a 39                	jp     0x100645eb
100645b2:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100645b9:	74 30                	je     0x100645eb
100645bb:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100645c1:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100645c4:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
100645ca:	0b 81 b4 22 00 00    	or     eax,DWORD PTR [ecx+0x22b4]
100645d0:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
100645d6:	a8 40                	test   al,0x40
100645d8:	75 11                	jne    0x100645eb
100645da:	8b 06                	mov    eax,DWORD PTR [esi]
100645dc:	8b ce                	mov    ecx,esi
100645de:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
100645e5:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
100645eb:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
100645f2:	0f 84 87 00 00 00    	je     0x1006467f
100645f8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100645fe:	80 b9 e8 1e 00 00 00 	cmp    BYTE PTR [ecx+0x1ee8],0x0
10064605:	75 78                	jne    0x1006467f
10064607:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006460c:	f3 0f 10 81 e4 1e 00 	movss  xmm0,DWORD PTR [ecx+0x1ee4]
10064613:	00 
10064614:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10064618:	0f 2f c1             	comiss xmm0,xmm1
1006461b:	77 62                	ja     0x1006467f
1006461d:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10064624:	00 
10064625:	0f 2f c1             	comiss xmm0,xmm1
10064628:	77 55                	ja     0x1006467f
1006462a:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10064631:	00 
10064632:	0f 2f c1             	comiss xmm0,xmm1
10064635:	77 48                	ja     0x1006467f
10064637:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1006463e:	00 
1006463f:	0f 2f c1             	comiss xmm0,xmm1
10064642:	77 3b                	ja     0x1006467f
10064644:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006464b:	75 32                	jne    0x1006467f
1006464d:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10064654:	75 29                	jne    0x1006467f
10064656:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006465d:	8b ce                	mov    ecx,esi
1006465f:	8b 06                	mov    eax,DWORD PTR [esi]
10064661:	74 0f                	je     0x10064672
10064663:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1006466a:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10064670:	eb 0d                	jmp    0x1006467f
10064672:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
10064679:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1006467f:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10064685:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10064688:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1006468d:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10064692:	f3 0f 59 c0          	mulss  xmm0,xmm0
10064696:	f3 0f 59 c9          	mulss  xmm1,xmm1
1006469a:	f3 0f 58 c1          	addss  xmm0,xmm1
1006469e:	0f 57 c9             	xorps  xmm1,xmm1
100646a1:	0f 5a c0             	cvtps2pd xmm0,xmm0
100646a4:	66 0f 2e c8          	ucomisd xmm1,xmm0
100646a8:	77 06                	ja     0x100646b0
100646aa:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100646ae:	eb 05                	jmp    0x100646b5
100646b0:	e8 db 77 10 00       	call   0x1016be90
100646b5:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
100646bc:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100646c0:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100646c6:	0f 85 db 03 00 00    	jne    0x10064aa7
100646cc:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100646d3:	0f 85 ce 03 00 00    	jne    0x10064aa7
100646d9:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
100646e0:	0f 84 c1 03 00 00    	je     0x10064aa7
100646e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100646eb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100646ef:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
100646f6:	0f 86 ab 03 00 00    	jbe    0x10064aa7
100646fc:	8b cf                	mov    ecx,edi
100646fe:	e8 9d 16 09 00       	call   0x100f5da0
10064703:	85 c0                	test   eax,eax
10064705:	0f 84 bc 00 00 00    	je     0x100647c7
1006470b:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10064712:	0f 85 af 00 00 00    	jne    0x100647c7
10064718:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006471d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064721:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
10064728:	0f 86 99 00 00 00    	jbe    0x100647c7
1006472e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10064735:	0f 85 0b 01 00 00    	jne    0x10064846
1006473b:	8b 06                	mov    eax,DWORD PTR [esi]
1006473d:	8b ce                	mov    ecx,esi
1006473f:	6a 00                	push   0x0
10064741:	6a 01                	push   0x1
10064743:	6a 0c                	push   0xc
10064745:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1006474c:	00 00 00 
1006474f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10064755:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006475b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006475e:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10064764:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10064767:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006476d:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10064773:	83 c4 04             	add    esp,0x4
10064776:	50                   	push   eax
10064777:	e8 14 ac fa ff       	call   0x1000f390
1006477c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064781:	83 c4 08             	add    esp,0x8
10064784:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10064788:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
1006478e:	0f 5a ca             	cvtps2pd xmm1,xmm2
10064791:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064795:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1006479c:	10 
1006479d:	0f 5a c0             	cvtps2pd xmm0,xmm0
100647a0:	f2 0f 58 c8          	addsd  xmm1,xmm0
100647a4:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100647a8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100647af:	00 
100647b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100647b5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100647b9:	f3 0f 58 c2          	addss  xmm0,xmm2
100647bd:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100647c4:	00 
100647c5:	eb 7f                	jmp    0x10064846
100647c7:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
100647ce:	75 76                	jne    0x10064846
100647d0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100647d6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100647d9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100647df:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100647e2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100647e8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100647ee:	83 c4 04             	add    esp,0x4
100647f1:	50                   	push   eax
100647f2:	e8 99 ab fa ff       	call   0x1000f390
100647f7:	8b 06                	mov    eax,DWORD PTR [esi]
100647f9:	83 c4 08             	add    esp,0x8
100647fc:	8b ce                	mov    ecx,esi
100647fe:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10064802:	6a 00                	push   0x0
10064804:	6a 01                	push   0x1
10064806:	6a 0e                	push   0xe
10064808:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006480e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064813:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064817:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
1006481d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10064824:	00 
10064825:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006482a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006482e:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
10064834:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1006483b:	00 00 00 
1006483e:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10064845:	00 
10064846:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1006484c:	0f 57 c0             	xorps  xmm0,xmm0
1006484f:	0f 2f c8             	comiss xmm1,xmm0
10064852:	0f 86 ac 00 00 00    	jbe    0x10064904
10064858:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006485e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10064861:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10064868:	00 04 00 
1006486b:	0f 84 93 00 00 00    	je     0x10064904
10064871:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10064877:	83 f8 05             	cmp    eax,0x5
1006487a:	0f 84 84 00 00 00    	je     0x10064904
10064880:	83 f8 01             	cmp    eax,0x1
10064883:	74 7f                	je     0x10064904
10064885:	8b 06                	mov    eax,DWORD PTR [esi]
10064887:	8b ce                	mov    ecx,esi
10064889:	6a 00                	push   0x0
1006488b:	6a 01                	push   0x1
1006488d:	6a 0c                	push   0xc
1006488f:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10064896:	00 00 00 
10064899:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006489f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100648a5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100648a8:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100648ae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100648b1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100648b7:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100648bd:	83 c4 04             	add    esp,0x4
100648c0:	50                   	push   eax
100648c1:	e8 ca aa fa ff       	call   0x1000f390
100648c6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100648cb:	83 c4 08             	add    esp,0x8
100648ce:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100648d4:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100648d8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100648dc:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
100648e2:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100648e9:	00 
100648ea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100648ef:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100648f3:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
100648f9:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10064900:	00 
10064901:	0f 57 c0             	xorps  xmm0,xmm0
10064904:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006490a:	8b f9                	mov    edi,ecx
1006490c:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1006490f:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10064916:	00 04 00 
10064919:	0f 84 cf 00 00 00    	je     0x100649ee
1006491f:	0f 2f c8             	comiss xmm1,xmm0
10064922:	0f 86 c6 00 00 00    	jbe    0x100649ee
10064928:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1006492e:	83 f8 05             	cmp    eax,0x5
10064931:	0f 84 b7 00 00 00    	je     0x100649ee
10064937:	83 f8 01             	cmp    eax,0x1
1006493a:	0f 85 ae 00 00 00    	jne    0x100649ee
10064940:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064945:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064949:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10064950:	0f 86 98 00 00 00    	jbe    0x100649ee
10064956:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1006495b:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10064960:	f3 0f 59 c0          	mulss  xmm0,xmm0
10064964:	f3 0f 59 c9          	mulss  xmm1,xmm1
10064968:	f3 0f 58 c1          	addss  xmm0,xmm1
1006496c:	0f 57 c9             	xorps  xmm1,xmm1
1006496f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10064972:	66 0f 2e c8          	ucomisd xmm1,xmm0
10064976:	77 06                	ja     0x1006497e
10064978:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1006497c:	eb 05                	jmp    0x10064983
1006497e:	e8 0d 75 10 00       	call   0x1016be90
10064983:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10064987:	0f 57 c9             	xorps  xmm1,xmm1
1006498a:	0f 2e c1             	ucomiss xmm0,xmm1
1006498d:	9f                   	lahf
1006498e:	f6 c4 44             	test   ah,0x44
10064991:	7b 5e                	jnp    0x100649f1
10064993:	8b 06                	mov    eax,DWORD PTR [esi]
10064995:	8b ce                	mov    ecx,esi
10064997:	6a 00                	push   0x0
10064999:	6a 01                	push   0x1
1006499b:	6a 0d                	push   0xd
1006499d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100649a3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100649a9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100649ac:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100649b2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100649b5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100649bb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100649c1:	83 c4 04             	add    esp,0x4
100649c4:	50                   	push   eax
100649c5:	e8 c6 a9 fa ff       	call   0x1000f390
100649ca:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100649cf:	83 c4 08             	add    esp,0x8
100649d2:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100649d8:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100649dc:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100649e0:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
100649e6:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100649ed:	00 
100649ee:	0f 57 c9             	xorps  xmm1,xmm1
100649f1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100649f4:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100649fb:	00 04 00 
100649fe:	74 0b                	je     0x10064a0b
10064a00:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
10064a05:	0f 82 9c 00 00 00    	jb     0x10064aa7
10064a0b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064a10:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064a14:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10064a1b:	0f 86 86 00 00 00    	jbe    0x10064aa7
10064a21:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10064a27:	83 f8 05             	cmp    eax,0x5
10064a2a:	74 7b                	je     0x10064aa7
10064a2c:	83 f8 01             	cmp    eax,0x1
10064a2f:	75 76                	jne    0x10064aa7
10064a31:	8b 06                	mov    eax,DWORD PTR [esi]
10064a33:	8b ce                	mov    ecx,esi
10064a35:	6a 00                	push   0x0
10064a37:	6a 01                	push   0x1
10064a39:	6a 0e                	push   0xe
10064a3b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10064a41:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064a47:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10064a4a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10064a50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10064a53:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10064a59:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10064a5f:	83 c4 04             	add    esp,0x4
10064a62:	50                   	push   eax
10064a63:	e8 28 a9 fa ff       	call   0x1000f390
10064a68:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064a6d:	83 c4 08             	add    esp,0x8
10064a70:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10064a74:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064a78:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
10064a7e:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10064a85:	00 
10064a86:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064a8b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064a8f:	f3 0f 58 44 24 0c    	addss  xmm0,DWORD PTR [esp+0xc]
10064a95:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10064a9c:	00 00 00 
10064a9f:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10064aa6:	00 
10064aa7:	80 be fe 01 00 00 00 	cmp    BYTE PTR [esi+0x1fe],0x0
10064aae:	0f 84 c0 00 00 00    	je     0x10064b74
10064ab4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064ab9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10064abd:	0f 2f 86 00 02 00 00 	comiss xmm0,DWORD PTR [esi+0x200]
10064ac4:	0f 86 aa 00 00 00    	jbe    0x10064b74
10064aca:	8b 8e dc 01 00 00    	mov    ecx,DWORD PTR [esi+0x1dc]
10064ad0:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10064ad6:	c6 86 fe 01 00 00 00 	mov    BYTE PTR [esi+0x1fe],0x0
10064add:	83 bc 8a 40 25 00 00 	cmp    DWORD PTR [edx+ecx*4+0x2540],0x0
10064ae4:	00 
10064ae5:	0f 84 89 00 00 00    	je     0x10064b74
10064aeb:	8b 86 e4 01 00 00    	mov    eax,DWORD PTR [esi+0x1e4]
10064af1:	83 f8 05             	cmp    eax,0x5
10064af4:	7d 7e                	jge    0x10064b74
10064af6:	40                   	inc    eax
10064af7:	89 86 e4 01 00 00    	mov    DWORD PTR [esi+0x1e4],eax
10064afd:	ff 8c 8a 40 25 00 00 	dec    DWORD PTR [edx+ecx*4+0x2540]
10064b04:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10064b0a:	e8 a1 13 09 00       	call   0x100f5eb0
10064b0f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064b15:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10064b18:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10064b1e:	6a 00                	push   0x0
10064b20:	ff 35 e8 64 22 10    	push   DWORD PTR ds:0x102264e8
10064b26:	6a 01                	push   0x1
10064b28:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10064b2e:	ff b6 dc 01 00 00    	push   DWORD PTR [esi+0x1dc]
10064b34:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10064b3a:	8b 8e dc 01 00 00    	mov    ecx,DWORD PTR [esi+0x1dc]
10064b40:	83 c4 14             	add    esp,0x14
10064b43:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064b49:	8b 84 88 40 25 00 00 	mov    eax,DWORD PTR [eax+ecx*4+0x2540]
10064b50:	3d fe 00 00 00       	cmp    eax,0xfe
10064b55:	7d 08                	jge    0x10064b5f
10064b57:	85 c0                	test   eax,eax
10064b59:	7f 09                	jg     0x10064b64
10064b5b:	33 c0                	xor    eax,eax
10064b5d:	eb 05                	jmp    0x10064b64
10064b5f:	b8 fe 00 00 00       	mov    eax,0xfe
10064b64:	50                   	push   eax
10064b65:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10064b6b:	83 c4 04             	add    esp,0x4
10064b6e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10064b74:	8b ce                	mov    ecx,esi
10064b76:	e8 e5 89 0b 00       	call   0x1011d560
10064b7b:	5f                   	pop    edi
10064b7c:	5e                   	pop    esi
10064b7d:	8b e5                	mov    esp,ebp
10064b7f:	5d                   	pop    ebp
10064b80:	c3                   	ret
