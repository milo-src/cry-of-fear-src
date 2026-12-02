
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f9370 <.text+0xf8370>:
100f9370:	55                   	push   ebp
100f9371:	8b ec                	mov    ebp,esp
100f9373:	83 ec 24             	sub    esp,0x24
100f9376:	56                   	push   esi
100f9377:	57                   	push   edi
100f9378:	8b f9                	mov    edi,ecx
100f937a:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100f937d:	83 b9 08 01 00 00 08 	cmp    DWORD PTR [ecx+0x108],0x8
100f9384:	0f 84 fc 03 00 00    	je     0x100f9786
100f938a:	0f 57 c0             	xorps  xmm0,xmm0
100f938d:	0f 2f 81 64 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x164]
100f9394:	0f 87 ec 03 00 00    	ja     0x100f9786
100f939a:	83 b9 c4 01 00 00 03 	cmp    DWORD PTR [ecx+0x1c4],0x3
100f93a1:	0f 85 05 01 00 00    	jne    0x100f94ac
100f93a7:	83 b9 c8 01 00 00 ef 	cmp    DWORD PTR [ecx+0x1c8],0xffffffef
100f93ae:	0f 8e f8 00 00 00    	jle    0x100f94ac
100f93b4:	8b 97 0c 03 00 00    	mov    edx,DWORD PTR [edi+0x30c]
100f93ba:	81 e2 ff ff f7 ff    	and    edx,0xfff7ffff
100f93c0:	89 97 0c 03 00 00    	mov    DWORD PTR [edi+0x30c],edx
100f93c6:	c6 87 14 03 00 00 00 	mov    BYTE PTR [edi+0x314],0x0
100f93cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f93d2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f93d6:	0f 2f 81 00 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x200]
100f93dd:	0f 86 bb 00 00 00    	jbe    0x100f949e
100f93e3:	0f 2f 81 04 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x204]
100f93ea:	0f 86 0d 01 00 00    	jbe    0x100f94fd
100f93f0:	f3 0f 10 81 e4 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e4]
100f93f7:	00 
100f93f8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100f93ff:	10 
100f9400:	f3 0f 11 81 e4 01 00 	movss  DWORD PTR [ecx+0x1e4],xmm0
100f9407:	00 
100f9408:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f940b:	f3 0f 10 80 e4 01 00 	movss  xmm0,DWORD PTR [eax+0x1e4]
100f9412:	00 
100f9413:	0f 2f 05 24 97 1a 10 	comiss xmm0,DWORD PTR ds:0x101a9724
100f941a:	76 0d                	jbe    0x100f9429
100f941c:	c7 80 e4 01 00 00 00 	mov    DWORD PTR [eax+0x1e4],0x40a00000
100f9423:	00 a0 40 
100f9426:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f9429:	f3 0f 10 80 e4 01 00 	movss  xmm0,DWORD PTR [eax+0x1e4]
100f9430:	00 
100f9431:	8b 37                	mov    esi,DWORD PTR [edi]
100f9433:	68 00 40 00 00       	push   0x4000
100f9438:	51                   	push   ecx
100f9439:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f943e:	6a 00                	push   0x0
100f9440:	e8 cb fb ff ff       	call   0x100f9010
100f9445:	83 c4 04             	add    esp,0x4
100f9448:	50                   	push   eax
100f9449:	6a 00                	push   0x0
100f944b:	e8 c0 fb ff ff       	call   0x100f9010
100f9450:	83 c4 04             	add    esp,0x4
100f9453:	8b cf                	mov    ecx,edi
100f9455:	50                   	push   eax
100f9456:	ff 56 64             	call   DWORD PTR [esi+0x64]
100f9459:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f945e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f9462:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100f9469:	10 
100f946a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f946d:	f3 0f 11 80 04 02 00 	movss  DWORD PTR [eax+0x204],xmm0
100f9474:	00 
100f9475:	66 0f 6e 87 c0 24 00 	movd   xmm0,DWORD PTR [edi+0x24c0]
100f947c:	00 
100f947d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f9480:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100f9483:	c6 87 e0 21 00 00 01 	mov    BYTE PTR [edi+0x21e0],0x1
100f948a:	f3 0f 58 80 e4 01 00 	addss  xmm0,DWORD PTR [eax+0x1e4]
100f9491:	00 
100f9492:	f3 0f 2c c0          	cvttss2si eax,xmm0
100f9496:	89 87 c0 24 00 00    	mov    DWORD PTR [edi+0x24c0],eax
100f949c:	eb 5f                	jmp    0x100f94fd
100f949e:	81 e2 ff bf ff ff    	and    edx,0xffffbfff
100f94a4:	89 97 0c 03 00 00    	mov    DWORD PTR [edi+0x30c],edx
100f94aa:	eb 51                	jmp    0x100f94fd
100f94ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f94b1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f94b5:	f3 0f 58 05 dc da 1d 	addss  xmm0,DWORD PTR ds:0x101ddadc
100f94bc:	10 
100f94bd:	f3 0f 11 81 00 02 00 	movss  DWORD PTR [ecx+0x200],xmm0
100f94c4:	00 
100f94c5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f94c8:	c7 80 e4 01 00 00 00 	mov    DWORD PTR [eax+0x1e4],0x40000000
100f94cf:	00 00 40 
100f94d2:	8b 87 c0 24 00 00    	mov    eax,DWORD PTR [edi+0x24c0]
100f94d8:	3b 87 c4 24 00 00    	cmp    eax,DWORD PTR [edi+0x24c4]
100f94de:	7e 1d                	jle    0x100f94fd
100f94e0:	8b 87 0c 03 00 00    	mov    eax,DWORD PTR [edi+0x30c]
100f94e6:	25 ff bf ff ff       	and    eax,0xffffbfff
100f94eb:	0d 00 00 08 00       	or     eax,0x80000
100f94f0:	89 87 0c 03 00 00    	mov    DWORD PTR [edi+0x30c],eax
100f94f6:	c6 87 14 03 00 00 00 	mov    BYTE PTR [edi+0x314],0x0
100f94fd:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100f9500:	8b 81 c4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1c4]
100f9506:	85 c0                	test   eax,eax
100f9508:	0f 84 65 02 00 00    	je     0x100f9773
100f950e:	83 b9 c8 01 00 00 ef 	cmp    DWORD PTR [ecx+0x1c8],0xffffffef
100f9515:	0f 8e 58 02 00 00    	jle    0x100f9773
100f951b:	83 f8 03             	cmp    eax,0x3
100f951e:	0f 8c 9e 01 00 00    	jl     0x100f96c2
100f9524:	8b 07                	mov    eax,DWORD PTR [edi]
100f9526:	8b cf                	mov    ecx,edi
100f9528:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100f952e:	85 c0                	test   eax,eax
100f9530:	0f 84 8c 01 00 00    	je     0x100f96c2
100f9536:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f953b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f953f:	0f 2f 87 dc 21 00 00 	comiss xmm0,DWORD PTR [edi+0x21dc]
100f9546:	0f 86 76 01 00 00    	jbe    0x100f96c2
100f954c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f954f:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
100f9554:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
100f9559:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
100f955e:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
100f9563:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
100f9568:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
100f956d:	8d 45 dc             	lea    eax,[ebp-0x24]
100f9570:	50                   	push   eax
100f9571:	f3 0f 11 55 dc       	movss  DWORD PTR [ebp-0x24],xmm2
100f9576:	f3 0f 11 4d e0       	movss  DWORD PTR [ebp-0x20],xmm1
100f957b:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100f9580:	e8 9b fd 01 00       	call   0x10119320
100f9585:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f958a:	8d 4d dc             	lea    ecx,[ebp-0x24]
100f958d:	f3 0f 10 0d e0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee0
100f9594:	10 
100f9595:	83 c4 04             	add    esp,0x4
100f9598:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
100f959d:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95a1:	51                   	push   ecx
100f95a2:	8b cf                	mov    ecx,edi
100f95a4:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100f95a9:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
100f95ae:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95b2:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
100f95b7:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
100f95bc:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95c0:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100f95c5:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100f95ca:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95ce:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100f95d3:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
100f95d8:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95dc:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100f95e1:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100f95e6:	8b 07                	mov    eax,DWORD PTR [edi]
100f95e8:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f95ec:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100f95f1:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
100f95f7:	0f 57 c0             	xorps  xmm0,xmm0
100f95fa:	6a 05                	push   0x5
100f95fc:	83 ec 0c             	sub    esp,0xc
100f95ff:	f3 0f 10 28          	movss  xmm5,DWORD PTR [eax]
100f9603:	f3 0f 10 60 04       	movss  xmm4,DWORD PTR [eax+0x4]
100f9608:	f3 0f 10 58 08       	movss  xmm3,DWORD PTR [eax+0x8]
100f960d:	8b c4                	mov    eax,esp
100f960f:	f3 0f 58 6d fc       	addss  xmm5,DWORD PTR [ebp-0x4]
100f9614:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
100f9619:	f3 0f 58 5d f4       	addss  xmm3,DWORD PTR [ebp-0xc]
100f961e:	83 ec 0c             	sub    esp,0xc
100f9621:	f3 0f 5c 6d f0       	subss  xmm5,DWORD PTR [ebp-0x10]
100f9626:	f3 0f 5c 65 ec       	subss  xmm4,DWORD PTR [ebp-0x14]
100f962b:	f3 0f 5c 5d e8       	subss  xmm3,DWORD PTR [ebp-0x18]
100f9630:	0f 28 d5             	movaps xmm2,xmm5
100f9633:	f3 0f 58 d0          	addss  xmm2,xmm0
100f9637:	0f 28 cc             	movaps xmm1,xmm4
100f963a:	f3 0f 58 c8          	addss  xmm1,xmm0
100f963e:	0f 28 c3             	movaps xmm0,xmm3
100f9641:	f3 0f 58 05 28 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9728
100f9648:	10 
100f9649:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
100f964d:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100f9652:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100f9657:	8b c4                	mov    eax,esp
100f9659:	f3 0f 11 28          	movss  DWORD PTR [eax],xmm5
100f965d:	f3 0f 11 60 04       	movss  DWORD PTR [eax+0x4],xmm4
100f9662:	f3 0f 11 58 08       	movss  DWORD PTR [eax+0x8],xmm3
100f9667:	e8 44 e6 01 00       	call   0x10117cb0
100f966c:	6a 05                	push   0x5
100f966e:	6a fb                	push   0xfffffffb
100f9670:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100f9676:	83 c4 24             	add    esp,0x24
100f9679:	83 c0 64             	add    eax,0x64
100f967c:	50                   	push   eax
100f967d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f9680:	6a 00                	push   0x0
100f9682:	83 ec 08             	sub    esp,0x8
100f9685:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100f968c:	3f 
100f968d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100f9694:	68 40 1d 1a 10       	push   0x101a1d40
100f9699:	6a 04                	push   0x4
100f969b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f96a1:	e8 4a 33 00 00       	call   0x100fc9f0
100f96a6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f96ab:	83 c4 1c             	add    esp,0x1c
100f96ae:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f96b2:	f3 0f 58 05 b8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1eb8
100f96b9:	10 
100f96ba:	f3 0f 11 87 dc 21 00 	movss  DWORD PTR [edi+0x21dc],xmm0
100f96c1:	00 
100f96c2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100f96c5:	8b 81 c8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1c8]
100f96cb:	83 f8 fb             	cmp    eax,0xfffffffb
100f96ce:	75 21                	jne    0x100f96f1
100f96d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f96d5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f96d9:	0f 2f 81 e8 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1e8]
100f96e0:	76 68                	jbe    0x100f974a
100f96e2:	8b 81 c4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1c4]
100f96e8:	6a 08                	push   0x8
100f96ea:	8d 04 80             	lea    eax,[eax+eax*4]
100f96ed:	03 c0                	add    eax,eax
100f96ef:	eb 2f                	jmp    0x100f9720
100f96f1:	83 f8 fc             	cmp    eax,0xfffffffc
100f96f4:	75 54                	jne    0x100f974a
100f96f6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f96fb:	68 00 00 10 00       	push   0x100000
100f9700:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f9704:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100f970b:	10 
100f970c:	f3 0f 11 81 e8 01 00 	movss  DWORD PTR [ecx+0x1e8],xmm0
100f9713:	00 
100f9714:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f9717:	8b 80 c4 01 00 00    	mov    eax,DWORD PTR [eax+0x1c4]
100f971d:	c1 e0 02             	shl    eax,0x2
100f9720:	8b 37                	mov    esi,DWORD PTR [edi]
100f9722:	66 0f 6e c0          	movd   xmm0,eax
100f9726:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100f9729:	51                   	push   ecx
100f972a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f972f:	6a 00                	push   0x0
100f9731:	e8 da f8 ff ff       	call   0x100f9010
100f9736:	83 c4 04             	add    esp,0x4
100f9739:	50                   	push   eax
100f973a:	6a 00                	push   0x0
100f973c:	e8 cf f8 ff ff       	call   0x100f9010
100f9741:	83 c4 04             	add    esp,0x4
100f9744:	8b cf                	mov    ecx,edi
100f9746:	50                   	push   eax
100f9747:	ff 56 64             	call   DWORD PTR [esi+0x64]
100f974a:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100f974d:	8b 81 a8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a8]
100f9753:	a8 10                	test   al,0x10
100f9755:	75 2f                	jne    0x100f9786
100f9757:	83 c8 10             	or     eax,0x10
100f975a:	89 81 a8 01 00 00    	mov    DWORD PTR [ecx+0x1a8],eax
100f9760:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f9763:	c7 80 e8 01 00 00 00 	mov    DWORD PTR [eax+0x1e8],0x0
100f976a:	00 00 00 
100f976d:	5f                   	pop    edi
100f976e:	5e                   	pop    esi
100f976f:	8b e5                	mov    esp,ebp
100f9771:	5d                   	pop    ebp
100f9772:	c3                   	ret
100f9773:	8b 81 a8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a8]
100f9779:	a8 10                	test   al,0x10
100f977b:	74 09                	je     0x100f9786
100f977d:	83 e0 ef             	and    eax,0xffffffef
100f9780:	89 81 a8 01 00 00    	mov    DWORD PTR [ecx+0x1a8],eax
100f9786:	5f                   	pop    edi
100f9787:	5e                   	pop    esi
100f9788:	8b e5                	mov    esp,ebp
100f978a:	5d                   	pop    ebp
100f978b:	c3                   	ret
