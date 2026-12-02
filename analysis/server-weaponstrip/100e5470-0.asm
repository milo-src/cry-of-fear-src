
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e5470 <.text+0xe4470>:
100e5470:	55                   	push   ebp
100e5471:	8b ec                	mov    ebp,esp
100e5473:	53                   	push   ebx
100e5474:	56                   	push   esi
100e5475:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100e5478:	57                   	push   edi
100e5479:	8b f9                	mov    edi,ecx
100e547b:	b9 00 c1 1d 10       	mov    ecx,0x101dc100
100e5480:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
100e5483:	8b c3                	mov    eax,ebx
100e5485:	8a 10                	mov    dl,BYTE PTR [eax]
100e5487:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e5489:	75 1a                	jne    0x100e54a5
100e548b:	84 d2                	test   dl,dl
100e548d:	74 12                	je     0x100e54a1
100e548f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e5492:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e5495:	75 0e                	jne    0x100e54a5
100e5497:	83 c0 02             	add    eax,0x2
100e549a:	83 c1 02             	add    ecx,0x2
100e549d:	84 d2                	test   dl,dl
100e549f:	75 e4                	jne    0x100e5485
100e54a1:	33 c0                	xor    eax,eax
100e54a3:	eb 05                	jmp    0x100e54aa
100e54a5:	1b c0                	sbb    eax,eax
100e54a7:	83 c8 01             	or     eax,0x1
100e54aa:	85 c0                	test   eax,eax
100e54ac:	75 1f                	jne    0x100e54cd
100e54ae:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e54b1:	e8 a8 60 08 00       	call   0x1016b55e
100e54b6:	83 c4 04             	add    esp,0x4
100e54b9:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
100e54bf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e54c6:	5f                   	pop    edi
100e54c7:	5e                   	pop    esi
100e54c8:	5b                   	pop    ebx
100e54c9:	5d                   	pop    ebp
100e54ca:	c2 04 00             	ret    0x4
100e54cd:	b9 08 c1 1d 10       	mov    ecx,0x101dc108
100e54d2:	8b c3                	mov    eax,ebx
100e54d4:	8a 10                	mov    dl,BYTE PTR [eax]
100e54d6:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e54d8:	75 1a                	jne    0x100e54f4
100e54da:	84 d2                	test   dl,dl
100e54dc:	74 12                	je     0x100e54f0
100e54de:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e54e1:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e54e4:	75 0e                	jne    0x100e54f4
100e54e6:	83 c0 02             	add    eax,0x2
100e54e9:	83 c1 02             	add    ecx,0x2
100e54ec:	84 d2                	test   dl,dl
100e54ee:	75 e4                	jne    0x100e54d4
100e54f0:	33 c0                	xor    eax,eax
100e54f2:	eb 05                	jmp    0x100e54f9
100e54f4:	1b c0                	sbb    eax,eax
100e54f6:	83 c8 01             	or     eax,0x1
100e54f9:	85 c0                	test   eax,eax
100e54fb:	75 1f                	jne    0x100e551c
100e54fd:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5500:	e8 59 60 08 00       	call   0x1016b55e
100e5505:	83 c4 04             	add    esp,0x4
100e5508:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
100e550e:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5515:	5f                   	pop    edi
100e5516:	5e                   	pop    esi
100e5517:	5b                   	pop    ebx
100e5518:	5d                   	pop    ebp
100e5519:	c2 04 00             	ret    0x4
100e551c:	b9 20 78 1b 10       	mov    ecx,0x101b7820
100e5521:	8b c3                	mov    eax,ebx
100e5523:	8a 10                	mov    dl,BYTE PTR [eax]
100e5525:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e5527:	75 1a                	jne    0x100e5543
100e5529:	84 d2                	test   dl,dl
100e552b:	74 12                	je     0x100e553f
100e552d:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e5530:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e5533:	75 0e                	jne    0x100e5543
100e5535:	83 c0 02             	add    eax,0x2
100e5538:	83 c1 02             	add    ecx,0x2
100e553b:	84 d2                	test   dl,dl
100e553d:	75 e4                	jne    0x100e5523
100e553f:	33 c0                	xor    eax,eax
100e5541:	eb 05                	jmp    0x100e5548
100e5543:	1b c0                	sbb    eax,eax
100e5545:	83 c8 01             	or     eax,0x1
100e5548:	85 c0                	test   eax,eax
100e554a:	75 1f                	jne    0x100e556b
100e554c:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e554f:	e8 0a 60 08 00       	call   0x1016b55e
100e5554:	83 c4 04             	add    esp,0x4
100e5557:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
100e555d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5564:	5f                   	pop    edi
100e5565:	5e                   	pop    esi
100e5566:	5b                   	pop    ebx
100e5567:	5d                   	pop    ebp
100e5568:	c2 04 00             	ret    0x4
100e556b:	68 10 c1 1d 10       	push   0x101dc110
100e5570:	53                   	push   ebx
100e5571:	e8 2a 56 f2 ff       	call   0x1000aba0
100e5576:	83 c4 08             	add    esp,0x8
100e5579:	85 c0                	test   eax,eax
100e557b:	74 1f                	je     0x100e559c
100e557d:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5580:	e8 d9 5f 08 00       	call   0x1016b55e
100e5585:	83 c4 04             	add    esp,0x4
100e5588:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
100e558e:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5595:	5f                   	pop    edi
100e5596:	5e                   	pop    esi
100e5597:	5b                   	pop    ebx
100e5598:	5d                   	pop    ebp
100e5599:	c2 04 00             	ret    0x4
100e559c:	68 1c c1 1d 10       	push   0x101dc11c
100e55a1:	53                   	push   ebx
100e55a2:	e8 f9 55 f2 ff       	call   0x1000aba0
100e55a7:	83 c4 08             	add    esp,0x8
100e55aa:	85 c0                	test   eax,eax
100e55ac:	74 1f                	je     0x100e55cd
100e55ae:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e55b1:	e8 a8 5f 08 00       	call   0x1016b55e
100e55b6:	83 c4 04             	add    esp,0x4
100e55b9:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
100e55bf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e55c6:	5f                   	pop    edi
100e55c7:	5e                   	pop    esi
100e55c8:	5b                   	pop    ebx
100e55c9:	5d                   	pop    ebp
100e55ca:	c2 04 00             	ret    0x4
100e55cd:	68 64 b1 1d 10       	push   0x101db164
100e55d2:	53                   	push   ebx
100e55d3:	e8 c8 55 f2 ff       	call   0x1000aba0
100e55d8:	83 c4 08             	add    esp,0x8
100e55db:	85 c0                	test   eax,eax
100e55dd:	74 1f                	je     0x100e55fe
100e55df:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e55e2:	e8 77 5f 08 00       	call   0x1016b55e
100e55e7:	83 c4 04             	add    esp,0x4
100e55ea:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
100e55f0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e55f7:	5f                   	pop    edi
100e55f8:	5e                   	pop    esi
100e55f9:	5b                   	pop    ebx
100e55fa:	5d                   	pop    ebp
100e55fb:	c2 04 00             	ret    0x4
100e55fe:	68 5c b1 1d 10       	push   0x101db15c
100e5603:	53                   	push   ebx
100e5604:	e8 97 55 f2 ff       	call   0x1000aba0
100e5609:	83 c4 08             	add    esp,0x8
100e560c:	85 c0                	test   eax,eax
100e560e:	74 1f                	je     0x100e562f
100e5610:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5613:	e8 46 5f 08 00       	call   0x1016b55e
100e5618:	83 c4 04             	add    esp,0x4
100e561b:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
100e5621:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5628:	5f                   	pop    edi
100e5629:	5e                   	pop    esi
100e562a:	5b                   	pop    ebx
100e562b:	5d                   	pop    ebp
100e562c:	c2 04 00             	ret    0x4
100e562f:	68 28 c1 1d 10       	push   0x101dc128
100e5634:	53                   	push   ebx
100e5635:	e8 66 55 f2 ff       	call   0x1000aba0
100e563a:	83 c4 08             	add    esp,0x8
100e563d:	85 c0                	test   eax,eax
100e563f:	74 1f                	je     0x100e5660
100e5641:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5644:	e8 15 5f 08 00       	call   0x1016b55e
100e5649:	83 c4 04             	add    esp,0x4
100e564c:	89 87 f8 00 00 00    	mov    DWORD PTR [edi+0xf8],eax
100e5652:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5659:	5f                   	pop    edi
100e565a:	5e                   	pop    esi
100e565b:	5b                   	pop    ebx
100e565c:	5d                   	pop    ebp
100e565d:	c2 04 00             	ret    0x4
100e5660:	68 34 c1 1d 10       	push   0x101dc134
100e5665:	53                   	push   ebx
100e5666:	e8 35 55 f2 ff       	call   0x1000aba0
100e566b:	83 c4 08             	add    esp,0x8
100e566e:	85 c0                	test   eax,eax
100e5670:	74 1f                	je     0x100e5691
100e5672:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5675:	e8 e4 5e 08 00       	call   0x1016b55e
100e567a:	83 c4 04             	add    esp,0x4
100e567d:	89 87 fc 00 00 00    	mov    DWORD PTR [edi+0xfc],eax
100e5683:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e568a:	5f                   	pop    edi
100e568b:	5e                   	pop    esi
100e568c:	5b                   	pop    ebx
100e568d:	5d                   	pop    ebp
100e568e:	c2 04 00             	ret    0x4
100e5691:	68 3c c1 1d 10       	push   0x101dc13c
100e5696:	53                   	push   ebx
100e5697:	e8 04 55 f2 ff       	call   0x1000aba0
100e569c:	83 c4 08             	add    esp,0x8
100e569f:	85 c0                	test   eax,eax
100e56a1:	74 1f                	je     0x100e56c2
100e56a3:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e56a6:	e8 b3 5e 08 00       	call   0x1016b55e
100e56ab:	83 c4 04             	add    esp,0x4
100e56ae:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
100e56b4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e56bb:	5f                   	pop    edi
100e56bc:	5e                   	pop    esi
100e56bd:	5b                   	pop    ebx
100e56be:	5d                   	pop    ebp
100e56bf:	c2 04 00             	ret    0x4
100e56c2:	68 48 c1 1d 10       	push   0x101dc148
100e56c7:	53                   	push   ebx
100e56c8:	e8 d3 54 f2 ff       	call   0x1000aba0
100e56cd:	83 c4 08             	add    esp,0x8
100e56d0:	85 c0                	test   eax,eax
100e56d2:	74 1f                	je     0x100e56f3
100e56d4:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e56d7:	e8 82 5e 08 00       	call   0x1016b55e
100e56dc:	83 c4 04             	add    esp,0x4
100e56df:	89 87 04 01 00 00    	mov    DWORD PTR [edi+0x104],eax
100e56e5:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e56ec:	5f                   	pop    edi
100e56ed:	5e                   	pop    esi
100e56ee:	5b                   	pop    ebx
100e56ef:	5d                   	pop    ebp
100e56f0:	c2 04 00             	ret    0x4
100e56f3:	68 58 c1 1d 10       	push   0x101dc158
100e56f8:	53                   	push   ebx
100e56f9:	e8 a2 54 f2 ff       	call   0x1000aba0
100e56fe:	83 c4 08             	add    esp,0x8
100e5701:	85 c0                	test   eax,eax
100e5703:	74 1f                	je     0x100e5724
100e5705:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5708:	e8 51 5e 08 00       	call   0x1016b55e
100e570d:	83 c4 04             	add    esp,0x4
100e5710:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
100e5716:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e571d:	5f                   	pop    edi
100e571e:	5e                   	pop    esi
100e571f:	5b                   	pop    ebx
100e5720:	5d                   	pop    ebp
100e5721:	c2 04 00             	ret    0x4
100e5724:	68 a8 b1 1d 10       	push   0x101db1a8
100e5729:	53                   	push   ebx
100e572a:	e8 71 54 f2 ff       	call   0x1000aba0
100e572f:	83 c4 08             	add    esp,0x8
100e5732:	85 c0                	test   eax,eax
100e5734:	74 1f                	je     0x100e5755
100e5736:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5739:	e8 20 5e 08 00       	call   0x1016b55e
100e573e:	83 c4 04             	add    esp,0x4
100e5741:	89 87 0c 01 00 00    	mov    DWORD PTR [edi+0x10c],eax
100e5747:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e574e:	5f                   	pop    edi
100e574f:	5e                   	pop    esi
100e5750:	5b                   	pop    ebx
100e5751:	5d                   	pop    ebp
100e5752:	c2 04 00             	ret    0x4
100e5755:	68 ac b1 1d 10       	push   0x101db1ac
100e575a:	53                   	push   ebx
100e575b:	e8 40 54 f2 ff       	call   0x1000aba0
100e5760:	83 c4 08             	add    esp,0x8
100e5763:	85 c0                	test   eax,eax
100e5765:	74 1f                	je     0x100e5786
100e5767:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e576a:	e8 ef 5d 08 00       	call   0x1016b55e
100e576f:	83 c4 04             	add    esp,0x4
100e5772:	89 87 10 01 00 00    	mov    DWORD PTR [edi+0x110],eax
100e5778:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e577f:	5f                   	pop    edi
100e5780:	5e                   	pop    esi
100e5781:	5b                   	pop    ebx
100e5782:	5d                   	pop    ebp
100e5783:	c2 04 00             	ret    0x4
100e5786:	68 b4 b1 1d 10       	push   0x101db1b4
100e578b:	53                   	push   ebx
100e578c:	e8 0f 54 f2 ff       	call   0x1000aba0
100e5791:	83 c4 08             	add    esp,0x8
100e5794:	85 c0                	test   eax,eax
100e5796:	74 1f                	je     0x100e57b7
100e5798:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e579b:	e8 be 5d 08 00       	call   0x1016b55e
100e57a0:	83 c4 04             	add    esp,0x4
100e57a3:	89 87 14 01 00 00    	mov    DWORD PTR [edi+0x114],eax
100e57a9:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e57b0:	5f                   	pop    edi
100e57b1:	5e                   	pop    esi
100e57b2:	5b                   	pop    ebx
100e57b3:	5d                   	pop    ebp
100e57b4:	c2 04 00             	ret    0x4
100e57b7:	68 b8 b1 1d 10       	push   0x101db1b8
100e57bc:	53                   	push   ebx
100e57bd:	e8 de 53 f2 ff       	call   0x1000aba0
100e57c2:	83 c4 08             	add    esp,0x8
100e57c5:	85 c0                	test   eax,eax
100e57c7:	74 1f                	je     0x100e57e8
100e57c9:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e57cc:	e8 8d 5d 08 00       	call   0x1016b55e
100e57d1:	83 c4 04             	add    esp,0x4
100e57d4:	89 87 18 01 00 00    	mov    DWORD PTR [edi+0x118],eax
100e57da:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e57e1:	5f                   	pop    edi
100e57e2:	5e                   	pop    esi
100e57e3:	5b                   	pop    ebx
100e57e4:	5d                   	pop    ebp
100e57e5:	c2 04 00             	ret    0x4
100e57e8:	68 c4 b1 1d 10       	push   0x101db1c4
100e57ed:	53                   	push   ebx
100e57ee:	e8 ad 53 f2 ff       	call   0x1000aba0
100e57f3:	83 c4 08             	add    esp,0x8
100e57f6:	85 c0                	test   eax,eax
100e57f8:	74 1f                	je     0x100e5819
100e57fa:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e57fd:	e8 5c 5d 08 00       	call   0x1016b55e
100e5802:	83 c4 04             	add    esp,0x4
100e5805:	89 87 20 01 00 00    	mov    DWORD PTR [edi+0x120],eax
100e580b:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5812:	5f                   	pop    edi
100e5813:	5e                   	pop    esi
100e5814:	5b                   	pop    ebx
100e5815:	5d                   	pop    ebp
100e5816:	c2 04 00             	ret    0x4
100e5819:	68 c0 b1 1d 10       	push   0x101db1c0
100e581e:	53                   	push   ebx
100e581f:	e8 7c 53 f2 ff       	call   0x1000aba0
100e5824:	83 c4 08             	add    esp,0x8
100e5827:	85 c0                	test   eax,eax
100e5829:	74 1f                	je     0x100e584a
100e582b:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e582e:	e8 2b 5d 08 00       	call   0x1016b55e
100e5833:	83 c4 04             	add    esp,0x4
100e5836:	89 87 1c 01 00 00    	mov    DWORD PTR [edi+0x11c],eax
100e583c:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5843:	5f                   	pop    edi
100e5844:	5e                   	pop    esi
100e5845:	5b                   	pop    ebx
100e5846:	5d                   	pop    ebp
100e5847:	c2 04 00             	ret    0x4
100e584a:	68 cc b1 1d 10       	push   0x101db1cc
100e584f:	53                   	push   ebx
100e5850:	e8 4b 53 f2 ff       	call   0x1000aba0
100e5855:	83 c4 08             	add    esp,0x8
100e5858:	85 c0                	test   eax,eax
100e585a:	74 1f                	je     0x100e587b
100e585c:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e585f:	e8 fa 5c 08 00       	call   0x1016b55e
100e5864:	83 c4 04             	add    esp,0x4
100e5867:	89 87 24 01 00 00    	mov    DWORD PTR [edi+0x124],eax
100e586d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5874:	5f                   	pop    edi
100e5875:	5e                   	pop    esi
100e5876:	5b                   	pop    ebx
100e5877:	5d                   	pop    ebp
100e5878:	c2 04 00             	ret    0x4
100e587b:	56                   	push   esi
100e587c:	8b cf                	mov    ecx,edi
100e587e:	e8 1d 83 f2 ff       	call   0x1000dba0
100e5883:	5f                   	pop    edi
100e5884:	5e                   	pop    esi
100e5885:	5b                   	pop    ebx
100e5886:	5d                   	pop    ebp
100e5887:	c2 04 00             	ret    0x4
