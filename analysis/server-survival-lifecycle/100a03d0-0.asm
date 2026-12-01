
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a03d0 <.text+0x9f3d0>:
100a03d0:	56                   	push   esi
100a03d1:	8b f1                	mov    esi,ecx
100a03d3:	8a 86 dc 00 00 00    	mov    al,BYTE PTR [esi+0xdc]
100a03d9:	3c 01                	cmp    al,0x1
100a03db:	0f 85 a3 02 00 00    	jne    0x100a0684
100a03e1:	38 86 dd 00 00 00    	cmp    BYTE PTR [esi+0xdd],al
100a03e7:	0f 85 cc 00 00 00    	jne    0x100a04b9
100a03ed:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a03f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a03f6:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
100a03fa:	0f 2f 80 58 02 00 00 	comiss xmm0,DWORD PTR [eax+0x258]
100a0401:	0f 86 b8 00 00 00    	jbe    0x100a04bf
100a0407:	83 be f4 00 00 00 3c 	cmp    DWORD PTR [esi+0xf4],0x3c
100a040e:	8b 86 f8 00 00 00    	mov    eax,DWORD PTR [esi+0xf8]
100a0414:	75 11                	jne    0x100a0427
100a0416:	40                   	inc    eax
100a0417:	c7 86 f4 00 00 00 00 	mov    DWORD PTR [esi+0xf4],0x0
100a041e:	00 00 00 
100a0421:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
100a0427:	83 f8 3c             	cmp    eax,0x3c
100a042a:	75 10                	jne    0x100a043c
100a042c:	ff 86 fc 00 00 00    	inc    DWORD PTR [esi+0xfc]
100a0432:	c7 86 f8 00 00 00 00 	mov    DWORD PTR [esi+0xf8],0x0
100a0439:	00 00 00 
100a043c:	6a 00                	push   0x0
100a043e:	6a 00                	push   0x0
100a0440:	ff 35 a4 66 22 10    	push   DWORD PTR ds:0x102266a4
100a0446:	6a 02                	push   0x2
100a0448:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a044e:	6a 02                	push   0x2
100a0450:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0456:	ff b6 f4 00 00 00    	push   DWORD PTR [esi+0xf4]
100a045c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0462:	ff b6 f8 00 00 00    	push   DWORD PTR [esi+0xf8]
100a0468:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a046e:	ff b6 fc 00 00 00    	push   DWORD PTR [esi+0xfc]
100a0474:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a047a:	ff b6 e8 00 00 00    	push   DWORD PTR [esi+0xe8]
100a0480:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a0486:	83 c4 24             	add    esp,0x24
100a0489:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a048f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a0494:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100a0498:	f3 0f 58 05 a0 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ea0
100a049f:	10 
100a04a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a04a3:	f3 0f 11 80 58 02 00 	movss  DWORD PTR [eax+0x258],xmm0
100a04aa:	00 
100a04ab:	8a 86 dc 00 00 00    	mov    al,BYTE PTR [esi+0xdc]
100a04b1:	3c 01                	cmp    al,0x1
100a04b3:	0f 85 cb 01 00 00    	jne    0x100a0684
100a04b9:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a04bf:	80 be dd 00 00 00 01 	cmp    BYTE PTR [esi+0xdd],0x1
100a04c6:	0f 85 b8 01 00 00    	jne    0x100a0684
100a04cc:	83 3d 20 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f20,0x0
100a04d3:	0f 85 ab 01 00 00    	jne    0x100a0684
100a04d9:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
100a04dd:	0f 2f 86 f0 00 00 00 	comiss xmm0,DWORD PTR [esi+0xf0]
100a04e4:	0f 86 9a 01 00 00    	jbe    0x100a0684
100a04ea:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100a04f1:	10 
100a04f2:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
100a04f8:	f3 0f 11 86 f0 00 00 	movss  DWORD PTR [esi+0xf0],xmm0
100a04ff:	00 
100a0500:	3b 86 e8 00 00 00    	cmp    eax,DWORD PTR [esi+0xe8]
100a0506:	0f 8c 2d 01 00 00    	jl     0x100a0639
100a050c:	68 30 21 1a 10       	push   0x101a2130
100a0511:	6a 00                	push   0x0
100a0513:	e8 48 7f 07 00       	call   0x10118460
100a0518:	83 c4 08             	add    esp,0x8
100a051b:	85 c0                	test   eax,eax
100a051d:	0f 84 61 01 00 00    	je     0x100a0684
100a0523:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a0529:	85 c9                	test   ecx,ecx
100a052b:	0f 84 53 01 00 00    	je     0x100a0684
100a0531:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0534:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
100a053b:	0f 85 43 01 00 00    	jne    0x100a0684
100a0541:	c6 86 dd 00 00 00 00 	mov    BYTE PTR [esi+0xdd],0x0
100a0548:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a054d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a0553:	03 c1                	add    eax,ecx
100a0555:	50                   	push   eax
100a0556:	6a 00                	push   0x0
100a0558:	e8 33 80 07 00       	call   0x10118590
100a055d:	83 c4 08             	add    esp,0x8
100a0560:	85 c0                	test   eax,eax
100a0562:	0f 84 1c 01 00 00    	je     0x100a0684
100a0568:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a056b:	57                   	push   edi
100a056c:	bf 01 00 00 00       	mov    edi,0x1
100a0571:	c7 80 50 02 00 00 01 	mov    DWORD PTR [eax+0x250],0x1
100a0578:	00 00 00 
100a057b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a0580:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100a0586:	7c 7e                	jl     0x100a0606
100a0588:	53                   	push   ebx
100a0589:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100a0590:	57                   	push   edi
100a0591:	e8 ea 90 07 00       	call   0x10119680
100a0596:	8b d8                	mov    ebx,eax
100a0598:	83 c4 04             	add    esp,0x4
100a059b:	85 db                	test   ebx,ebx
100a059d:	74 58                	je     0x100a05f7
100a059f:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a05a2:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100a05a8:	6a 00                	push   0x0
100a05aa:	ff 35 a4 66 22 10    	push   DWORD PTR ds:0x102266a4
100a05b0:	6a 01                	push   0x1
100a05b2:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a05b8:	6a 00                	push   0x0
100a05ba:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a05c0:	6a 00                	push   0x0
100a05c2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a05c8:	6a 00                	push   0x0
100a05ca:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a05d0:	6a 00                	push   0x0
100a05d2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a05d8:	6a 00                	push   0x0
100a05da:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a05e0:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a05e6:	83 c4 20             	add    esp,0x20
100a05e9:	8b cb                	mov    ecx,ebx
100a05eb:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100a05f2:	e8 09 a0 04 00       	call   0x100ea600
100a05f7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a05fc:	47                   	inc    edi
100a05fd:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
100a0603:	7e 8b                	jle    0x100a0590
100a0605:	5b                   	pop    ebx
100a0606:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a060c:	03 86 e0 00 00 00    	add    eax,DWORD PTR [esi+0xe0]
100a0612:	51                   	push   ecx
100a0613:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a061a:	6a 03                	push   0x3
100a061c:	56                   	push   esi
100a061d:	56                   	push   esi
100a061e:	50                   	push   eax
100a061f:	e8 cc 19 06 00       	call   0x10101ff0
100a0624:	8b 06                	mov    eax,DWORD PTR [esi]
100a0626:	83 c4 14             	add    esp,0x14
100a0629:	5f                   	pop    edi
100a062a:	51                   	push   ecx
100a062b:	8b ce                	mov    ecx,esi
100a062d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0634:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a0637:	5e                   	pop    esi
100a0638:	c3                   	ret
100a0639:	83 3d 20 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f20,0x0
100a0640:	75 42                	jne    0x100a0684
100a0642:	ff 86 f4 00 00 00    	inc    DWORD PTR [esi+0xf4]
100a0648:	40                   	inc    eax
100a0649:	83 be f4 00 00 00 3c 	cmp    DWORD PTR [esi+0xf4],0x3c
100a0650:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
100a0656:	8b 86 f8 00 00 00    	mov    eax,DWORD PTR [esi+0xf8]
100a065c:	75 11                	jne    0x100a066f
100a065e:	40                   	inc    eax
100a065f:	c7 86 f4 00 00 00 00 	mov    DWORD PTR [esi+0xf4],0x0
100a0666:	00 00 00 
100a0669:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
100a066f:	83 f8 3c             	cmp    eax,0x3c
100a0672:	75 10                	jne    0x100a0684
100a0674:	ff 86 fc 00 00 00    	inc    DWORD PTR [esi+0xfc]
100a067a:	c7 86 f8 00 00 00 00 	mov    DWORD PTR [esi+0xf8],0x0
100a0681:	00 00 00 
100a0684:	8b 06                	mov    eax,DWORD PTR [esi]
100a0686:	51                   	push   ecx
100a0687:	8b ce                	mov    ecx,esi
100a0689:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0690:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a0693:	5e                   	pop    esi
100a0694:	c3                   	ret
