
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e8440 <.text+0xe7440>:
100e8440:	55                   	push   ebp
100e8441:	8b ec                	mov    ebp,esp
100e8443:	83 ec 68             	sub    esp,0x68
100e8446:	56                   	push   esi
100e8447:	57                   	push   edi
100e8448:	8b f1                	mov    esi,ecx
100e844a:	e8 61 d9 00 00       	call   0x100f5db0
100e844f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8452:	6a 64                	push   0x64
100e8454:	6a 00                	push   0x0
100e8456:	83 ec 08             	sub    esp,0x8
100e8459:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8460:	3f 
100e8461:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8468:	68 60 de 1a 10       	push   0x101ade60
100e846d:	6a 01                	push   0x1
100e846f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8475:	e8 76 45 01 00       	call   0x100fc9f0
100e847a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e847d:	83 c0 74             	add    eax,0x74
100e8480:	50                   	push   eax
100e8481:	e8 9a 0e 03 00       	call   0x10119320
100e8486:	8b 06                	mov    eax,DWORD PTR [esi]
100e8488:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e848b:	83 c4 20             	add    esp,0x20
100e848e:	51                   	push   ecx
100e848f:	8b ce                	mov    ecx,esi
100e8491:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e8497:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e849c:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e84a3:	10 
100e84a4:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e84a9:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e84ae:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e84b3:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e84b8:	8d 45 98             	lea    eax,[ebp-0x68]
100e84bb:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e84bf:	50                   	push   eax
100e84c0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e84c3:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e84c7:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e84cb:	f3 0f 58 e1          	addss  xmm4,xmm1
100e84cf:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e84d4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e84d9:	f3 0f 58 ca          	addss  xmm1,xmm2
100e84dd:	f3 0f 58 c3          	addss  xmm0,xmm3
100e84e1:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e84e6:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e84eb:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e84f0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e84f6:	8d 45 e8             	lea    eax,[ebp-0x18]
100e84f9:	6a 00                	push   0x0
100e84fb:	50                   	push   eax
100e84fc:	8d 45 f4             	lea    eax,[ebp-0xc]
100e84ff:	50                   	push   eax
100e8500:	e8 fb 22 03 00       	call   0x1011a800
100e8505:	83 c4 08             	add    esp,0x8
100e8508:	8b ce                	mov    ecx,esi
100e850a:	c7 44 24 08 00 00 c0 	mov    DWORD PTR [esp+0x8],0x40c00000
100e8511:	40 
100e8512:	c7 44 24 04 00 00 40 	mov    DWORD PTR [esp+0x4],0x41400000
100e8519:	41 
100e851a:	c7 04 24 00 00 70 c1 	mov    DWORD PTR [esp],0xc1700000
100e8521:	e8 8a 0c 01 00       	call   0x100f91b0
100e8526:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e852b:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e8532:	10 
100e8533:	0f 2f c1             	comiss xmm0,xmm1
100e8536:	0f 82 c3 00 00 00    	jb     0x100e85ff
100e853c:	8d 45 98             	lea    eax,[ebp-0x68]
100e853f:	50                   	push   eax
100e8540:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8543:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8549:	8d 45 e8             	lea    eax,[ebp-0x18]
100e854c:	6a 03                	push   0x3
100e854e:	6a 00                	push   0x0
100e8550:	50                   	push   eax
100e8551:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8554:	50                   	push   eax
100e8555:	e8 86 22 03 00       	call   0x1011a7e0
100e855a:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e8561:	10 
100e8562:	83 c4 18             	add    esp,0x18
100e8565:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e8569:	0f 86 4c 02 00 00    	jbe    0x100e87bb
100e856f:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e8572:	85 c0                	test   eax,eax
100e8574:	75 0e                	jne    0x100e8584
100e8576:	50                   	push   eax
100e8577:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e857d:	83 c4 04             	add    esp,0x4
100e8580:	85 c0                	test   eax,eax
100e8582:	74 13                	je     0x100e8597
100e8584:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e8587:	85 c9                	test   ecx,ecx
100e8589:	74 0c                	je     0x100e8597
100e858b:	8b 01                	mov    eax,DWORD PTR [ecx]
100e858d:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e8593:	85 c0                	test   eax,eax
100e8595:	74 4b                	je     0x100e85e2
100e8597:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e859a:	8b ce                	mov    ecx,esi
100e859c:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e85a2:	50                   	push   eax
100e85a3:	8d 45 dc             	lea    eax,[ebp-0x24]
100e85a6:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e85ad:	50                   	push   eax
100e85ae:	8d 45 d0             	lea    eax,[ebp-0x30]
100e85b1:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e85b8:	50                   	push   eax
100e85b9:	8d 45 98             	lea    eax,[ebp-0x68]
100e85bc:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e85c3:	50                   	push   eax
100e85c4:	8d 45 f4             	lea    eax,[ebp-0xc]
100e85c7:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e85ce:	50                   	push   eax
100e85cf:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e85d6:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e85dd:	e8 3e 72 ff ff       	call   0x100df820
100e85e2:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e85e7:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e85ea:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e85f1:	10 
100e85f2:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e85f7:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e85fc:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e85ff:	0f 2f c8             	comiss xmm1,xmm0
100e8602:	0f 86 b3 01 00 00    	jbe    0x100e87bb
100e8608:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e860b:	85 c0                	test   eax,eax
100e860d:	75 12                	jne    0x100e8621
100e860f:	50                   	push   eax
100e8610:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e8616:	83 c4 04             	add    esp,0x4
100e8619:	85 c0                	test   eax,eax
100e861b:	0f 84 1a 01 00 00    	je     0x100e873b
100e8621:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e8624:	85 ff                	test   edi,edi
100e8626:	0f 84 0f 01 00 00    	je     0x100e873b
100e862c:	e8 3f 3a 03 00       	call   0x1011c070
100e8631:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e8637:	8d 45 98             	lea    eax,[ebp-0x68]
100e863a:	68 00 10 00 04       	push   0x4001000
100e863f:	50                   	push   eax
100e8640:	83 ec 0c             	sub    esp,0xc
100e8643:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e8646:	8b cc                	mov    ecx,esp
100e8648:	51                   	push   ecx
100e8649:	89 01                	mov    DWORD PTR [ecx],eax
100e864b:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e864e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e8651:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e8654:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e8657:	8b cf                	mov    ecx,edi
100e8659:	f3 0f 10 05 40 68 22 	movss  xmm0,DWORD PTR ds:0x10226840
100e8660:	10 
100e8661:	8b 07                	mov    eax,DWORD PTR [edi]
100e8663:	0f 5a c0             	cvtps2pd xmm0,xmm0
100e8666:	f2 0f 59 05 88 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e88
100e866d:	10 
100e866e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100e8672:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e8677:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e867a:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e867d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8680:	50                   	push   eax
100e8681:	50                   	push   eax
100e8682:	e8 69 32 03 00       	call   0x1011b8f0
100e8687:	8b 07                	mov    eax,DWORD PTR [edi]
100e8689:	83 c4 08             	add    esp,0x8
100e868c:	8b cf                	mov    ecx,edi
100e868e:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e8691:	85 c0                	test   eax,eax
100e8693:	0f 84 a2 00 00 00    	je     0x100e873b
100e8699:	8b 07                	mov    eax,DWORD PTR [edi]
100e869b:	8b cf                	mov    ecx,edi
100e869d:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e86a0:	83 f8 01             	cmp    eax,0x1
100e86a3:	0f 84 92 00 00 00    	je     0x100e873b
100e86a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e86ac:	83 ec 10             	sub    esp,0x10
100e86af:	83 c0 08             	add    eax,0x8
100e86b2:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e86b9:	40 
100e86ba:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e86c1:	3d 
100e86c2:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e86c9:	3e 
100e86ca:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e86d1:	50                   	push   eax
100e86d2:	e8 09 17 03 00       	call   0x10119de0
100e86d7:	6a 01                	push   0x1
100e86d9:	6a 00                	push   0x0
100e86db:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e86e1:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100e86e4:	83 c4 1c             	add    esp,0x1c
100e86e7:	83 f8 01             	cmp    eax,0x1
100e86ea:	b9 54 ba 1b 10       	mov    ecx,0x101bba54
100e86ef:	bf 84 ba 1b 10       	mov    edi,0x101bba84
100e86f4:	0f 45 cf             	cmovne ecx,edi
100e86f7:	6a 64                	push   0x64
100e86f9:	6a 00                	push   0x0
100e86fb:	83 ec 08             	sub    esp,0x8
100e86fe:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8705:	3f 
100e8706:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e870d:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100e8713:	51                   	push   ecx
100e8714:	6a 01                	push   0x1
100e8716:	50                   	push   eax
100e8717:	e8 d4 42 01 00       	call   0x100fc9f0
100e871c:	8b 86 08 1f 00 00    	mov    eax,DWORD PTR [esi+0x1f08]
100e8722:	83 c4 1c             	add    esp,0x1c
100e8725:	83 f8 0a             	cmp    eax,0xa
100e8728:	0f 8d 8d 00 00 00    	jge    0x100e87bb
100e872e:	40                   	inc    eax
100e872f:	89 86 08 1f 00 00    	mov    DWORD PTR [esi+0x1f08],eax
100e8735:	5f                   	pop    edi
100e8736:	5e                   	pop    esi
100e8737:	8b e5                	mov    esp,ebp
100e8739:	5d                   	pop    ebp
100e873a:	c3                   	ret
100e873b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e873e:	83 ec 10             	sub    esp,0x10
100e8741:	83 c0 08             	add    eax,0x8
100e8744:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e874b:	40 
100e874c:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e8753:	3e 
100e8754:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e875b:	3e 
100e875c:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e8763:	50                   	push   eax
100e8764:	e8 77 16 03 00       	call   0x10119de0
100e8769:	8d 45 98             	lea    eax,[ebp-0x68]
100e876c:	6a 05                	push   0x5
100e876e:	50                   	push   eax
100e876f:	e8 4c 39 03 00       	call   0x1011c0c0
100e8774:	6a 01                	push   0x1
100e8776:	6a 00                	push   0x0
100e8778:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e877e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100e8781:	83 c4 24             	add    esp,0x24
100e8784:	6a 64                	push   0x64
100e8786:	6a 00                	push   0x0
100e8788:	83 ec 08             	sub    esp,0x8
100e878b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8792:	3f 
100e8793:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e879a:	83 f8 01             	cmp    eax,0x1
100e879d:	75 07                	jne    0x100e87a6
100e879f:	68 08 ed 1a 10       	push   0x101aed08
100e87a4:	eb 05                	jmp    0x100e87ab
100e87a6:	68 38 ed 1a 10       	push   0x101aed38
100e87ab:	6a 01                	push   0x1
100e87ad:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e87b3:	e8 38 42 01 00       	call   0x100fc9f0
100e87b8:	83 c4 1c             	add    esp,0x1c
100e87bb:	5f                   	pop    edi
100e87bc:	5e                   	pop    esi
100e87bd:	8b e5                	mov    esp,ebp
100e87bf:	5d                   	pop    ebp
100e87c0:	c3                   	ret
