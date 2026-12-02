
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d430 <.text+0x7c430>:
1007d430:	55                   	push   ebp
1007d431:	8b ec                	mov    ebp,esp
1007d433:	81 ec 84 00 00 00    	sub    esp,0x84
1007d439:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1007d43e:	33 c5                	xor    eax,ebp
1007d440:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1007d443:	56                   	push   esi
1007d444:	57                   	push   edi
1007d445:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007d448:	8b f1                	mov    esi,ecx
1007d44a:	85 ff                	test   edi,edi
1007d44c:	0f 84 bd 03 00 00    	je     0x1007d80f
1007d452:	8b 07                	mov    eax,DWORD PTR [edi]
1007d454:	8b cf                	mov    ecx,edi
1007d456:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007d45c:	85 c0                	test   eax,eax
1007d45e:	0f 84 ab 03 00 00    	je     0x1007d80f
1007d464:	ff 77 04             	push   DWORD PTR [edi+0x4]
1007d467:	e8 74 51 f9 ff       	call   0x100125e0
1007d46c:	8b f8                	mov    edi,eax
1007d46e:	83 c4 04             	add    esp,0x4
1007d471:	85 ff                	test   edi,edi
1007d473:	0f 84 96 03 00 00    	je     0x1007d80f
1007d479:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007d47c:	0f 57 c9             	xorps  xmm1,xmm1
1007d47f:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
1007d486:	00 
1007d487:	0f 2e c1             	ucomiss xmm0,xmm1
1007d48a:	9f                   	lahf
1007d48b:	f6 c4 44             	test   ah,0x44
1007d48e:	7b 4e                	jnp    0x1007d4de
1007d490:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1007d497:	00 
1007d498:	0f 2e c1             	ucomiss xmm0,xmm1
1007d49b:	9f                   	lahf
1007d49c:	f6 c4 44             	test   ah,0x44
1007d49f:	7a 3d                	jp     0x1007d4de
1007d4a1:	ff b7 40 20 00 00    	push   DWORD PTR [edi+0x2040]
1007d4a7:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007d4ad:	68 88 c7 1b 10       	push   0x101bc788
1007d4b2:	50                   	push   eax
1007d4b3:	e8 a8 1c fa ff       	call   0x1001f160
1007d4b8:	6a 00                	push   0x0
1007d4ba:	6a 05                	push   0x5
1007d4bc:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1007d4c2:	50                   	push   eax
1007d4c3:	57                   	push   edi
1007d4c4:	e8 47 c3 09 00       	call   0x10119810
1007d4c9:	83 c4 1c             	add    esp,0x1c
1007d4cc:	5f                   	pop    edi
1007d4cd:	5e                   	pop    esi
1007d4ce:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1007d4d1:	33 cd                	xor    ecx,ebp
1007d4d3:	e8 db 06 0c 00       	call   0x1013dbb3
1007d4d8:	8b e5                	mov    esp,ebp
1007d4da:	5d                   	pop    ebp
1007d4db:	c2 10 00             	ret    0x10
1007d4de:	53                   	push   ebx
1007d4df:	8d 9e dc 00 00 00    	lea    ebx,[esi+0xdc]
1007d4e5:	57                   	push   edi
1007d4e6:	8b cb                	mov    ecx,ebx
1007d4e8:	e8 53 a2 f9 ff       	call   0x10017740
1007d4ed:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d4f0:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
1007d4f7:	74 59                	je     0x1007d552
1007d4f9:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1007d4ff:	e8 7c a2 f9 ff       	call   0x10017780
1007d504:	85 c0                	test   eax,eax
1007d506:	75 4a                	jne    0x1007d552
1007d508:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d50b:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1007d511:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007d516:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1007d51c:	51                   	push   ecx
1007d51d:	6a 00                	push   0x0
1007d51f:	e8 6c b0 09 00       	call   0x10118590
1007d524:	8b d0                	mov    edx,eax
1007d526:	83 c4 08             	add    esp,0x8
1007d529:	85 d2                	test   edx,edx
1007d52b:	74 25                	je     0x1007d552
1007d52d:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
1007d530:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1007d536:	52                   	push   edx
1007d537:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
1007d53c:	66 0f d6 86 ec 00 00 	movq   QWORD PTR [esi+0xec],xmm0
1007d543:	00 
1007d544:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
1007d547:	89 86 f4 00 00 00    	mov    DWORD PTR [esi+0xf4],eax
1007d54d:	e8 ee a1 f9 ff       	call   0x10017740
1007d552:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1007d555:	83 ba 14 01 00 00 00 	cmp    DWORD PTR [edx+0x114],0x0
1007d55c:	75 22                	jne    0x1007d580
1007d55e:	6a 00                	push   0x0
1007d560:	6a 05                	push   0x5
1007d562:	68 a4 c7 1b 10       	push   0x101bc7a4
1007d567:	57                   	push   edi
1007d568:	e8 a3 c2 09 00       	call   0x10119810
1007d56d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d570:	83 c4 10             	add    esp,0x10
1007d573:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
1007d57a:	00 00 00 
1007d57d:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1007d580:	f3 0f 10 82 64 01 00 	movss  xmm0,DWORD PTR [edx+0x164]
1007d587:	00 
1007d588:	0f 57 c9             	xorps  xmm1,xmm1
1007d58b:	0f 2e c1             	ucomiss xmm0,xmm1
1007d58e:	9f                   	lahf
1007d58f:	33 c9                	xor    ecx,ecx
1007d591:	f6 c4 44             	test   ah,0x44
1007d594:	b8 01 00 00 00       	mov    eax,0x1
1007d599:	0f 4b c8             	cmovnp ecx,eax
1007d59c:	66 0f 6e c1          	movd   xmm0,ecx
1007d5a0:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007d5a6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007d5a9:	f3 0f 11 82 64 01 00 	movss  DWORD PTR [edx+0x164],xmm0
1007d5b0:	00 
1007d5b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d5b4:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
1007d5bb:	00 
1007d5bc:	0f 2e c1             	ucomiss xmm0,xmm1
1007d5bf:	9f                   	lahf
1007d5c0:	f6 c4 44             	test   ah,0x44
1007d5c3:	0f 8b 0a 01 00 00    	jnp    0x1007d6d3
1007d5c9:	e8 d2 a1 f9 ff       	call   0x100177a0
1007d5ce:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d5d1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d5d7:	6a 00                	push   0x0
1007d5d9:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1007d5df:	6a 01                	push   0x1
1007d5e1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d5e7:	83 c4 0c             	add    esp,0xc
1007d5ea:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1007d5f1:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1007d5f7:	6a 01                	push   0x1
1007d5f9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d5ff:	6a 01                	push   0x1
1007d601:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d607:	83 c4 0c             	add    esp,0xc
1007d60a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d610:	8b cb                	mov    ecx,ebx
1007d612:	e8 89 a1 f9 ff       	call   0x100177a0
1007d617:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d61a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d620:	6a 00                	push   0x0
1007d622:	ff 35 fc 65 22 10    	push   DWORD PTR ds:0x102265fc
1007d628:	6a 01                	push   0x1
1007d62a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d630:	6a 02                	push   0x2
1007d632:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d638:	83 c4 14             	add    esp,0x14
1007d63b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d641:	8b cb                	mov    ecx,ebx
1007d643:	e8 58 a1 f9 ff       	call   0x100177a0
1007d648:	6a 00                	push   0x0
1007d64a:	8b cf                	mov    ecx,edi
1007d64c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d64f:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x420c0000
1007d656:	00 0c 42 
1007d659:	e8 92 19 06 00       	call   0x100deff0
1007d65e:	56                   	push   esi
1007d65f:	8b cb                	mov    ecx,ebx
1007d661:	e8 3a a1 f9 ff       	call   0x100177a0
1007d666:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d669:	50                   	push   eax
1007d66a:	e8 71 4f f9 ff       	call   0x100125e0
1007d66f:	83 c4 04             	add    esp,0x4
1007d672:	8d 88 70 03 00 00    	lea    ecx,[eax+0x370]
1007d678:	e8 c3 a0 f9 ff       	call   0x10017740
1007d67d:	81 c6 e4 00 00 00    	add    esi,0xe4
1007d683:	8b ce                	mov    ecx,esi
1007d685:	e8 f6 a0 f9 ff       	call   0x10017780
1007d68a:	85 c0                	test   eax,eax
1007d68c:	0f 84 7c 01 00 00    	je     0x1007d80e
1007d692:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007d695:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d69b:	6a 00                	push   0x0
1007d69d:	ff 35 30 66 22 10    	push   DWORD PTR ds:0x10226630
1007d6a3:	6a 01                	push   0x1
1007d6a5:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d6ab:	83 c4 10             	add    esp,0x10
1007d6ae:	8b ce                	mov    ecx,esi
1007d6b0:	e8 eb a0 f9 ff       	call   0x100177a0
1007d6b5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d6b8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d6be:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1007d6c4:	50                   	push   eax
1007d6c5:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007d6cb:	83 c4 08             	add    esp,0x8
1007d6ce:	e9 ea 00 00 00       	jmp    0x1007d7bd
1007d6d3:	e8 c8 a0 f9 ff       	call   0x100177a0
1007d6d8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d6db:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d6e1:	6a 00                	push   0x0
1007d6e3:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1007d6e9:	6a 01                	push   0x1
1007d6eb:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d6f1:	83 c4 0c             	add    esp,0xc
1007d6f4:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1007d6fb:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1007d701:	6a 00                	push   0x0
1007d703:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d709:	6a 01                	push   0x1
1007d70b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d711:	83 c4 0c             	add    esp,0xc
1007d714:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d71a:	8b cb                	mov    ecx,ebx
1007d71c:	e8 7f a0 f9 ff       	call   0x100177a0
1007d721:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d724:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d72a:	6a 00                	push   0x0
1007d72c:	ff 35 fc 65 22 10    	push   DWORD PTR ds:0x102265fc
1007d732:	6a 01                	push   0x1
1007d734:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d73a:	6a 00                	push   0x0
1007d73c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d742:	83 c4 14             	add    esp,0x14
1007d745:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d74b:	8b cb                	mov    ecx,ebx
1007d74d:	e8 4e a0 f9 ff       	call   0x100177a0
1007d752:	6a 00                	push   0x0
1007d754:	8b cb                	mov    ecx,ebx
1007d756:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d759:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1007d760:	00 b4 42 
1007d763:	e8 38 a0 f9 ff       	call   0x100177a0
1007d768:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d76b:	50                   	push   eax
1007d76c:	e8 6f 4e f9 ff       	call   0x100125e0
1007d771:	83 c4 04             	add    esp,0x4
1007d774:	8d 88 70 03 00 00    	lea    ecx,[eax+0x370]
1007d77a:	e8 c1 9f f9 ff       	call   0x10017740
1007d77f:	6a 01                	push   0x1
1007d781:	8b cf                	mov    ecx,edi
1007d783:	e8 68 18 06 00       	call   0x100deff0
1007d788:	81 c6 e4 00 00 00    	add    esi,0xe4
1007d78e:	8b ce                	mov    ecx,esi
1007d790:	e8 eb 9f f9 ff       	call   0x10017780
1007d795:	85 c0                	test   eax,eax
1007d797:	74 75                	je     0x1007d80e
1007d799:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007d79c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d7a2:	6a 00                	push   0x0
1007d7a4:	ff 35 30 66 22 10    	push   DWORD PTR ds:0x10226630
1007d7aa:	6a 01                	push   0x1
1007d7ac:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d7b2:	6a ff                	push   0xffffffff
1007d7b4:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007d7ba:	83 c4 14             	add    esp,0x14
1007d7bd:	8b ce                	mov    ecx,esi
1007d7bf:	e8 dc 9f f9 ff       	call   0x100177a0
1007d7c4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d7c7:	f3 0f 2c 40 50       	cvttss2si eax,DWORD PTR [eax+0x50]
1007d7cc:	50                   	push   eax
1007d7cd:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007d7d3:	83 c4 04             	add    esp,0x4
1007d7d6:	8b ce                	mov    ecx,esi
1007d7d8:	e8 c3 9f f9 ff       	call   0x100177a0
1007d7dd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d7e0:	f3 0f 2c 40 54       	cvttss2si eax,DWORD PTR [eax+0x54]
1007d7e5:	50                   	push   eax
1007d7e6:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007d7ec:	83 c4 04             	add    esp,0x4
1007d7ef:	8b ce                	mov    ecx,esi
1007d7f1:	e8 aa 9f f9 ff       	call   0x100177a0
1007d7f6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d7f9:	f3 0f 2c 40 58       	cvttss2si eax,DWORD PTR [eax+0x58]
1007d7fe:	50                   	push   eax
1007d7ff:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007d805:	83 c4 04             	add    esp,0x4
1007d808:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d80e:	5b                   	pop    ebx
1007d80f:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1007d812:	5f                   	pop    edi
1007d813:	33 cd                	xor    ecx,ebp
1007d815:	5e                   	pop    esi
1007d816:	e8 98 03 0c 00       	call   0x1013dbb3
1007d81b:	8b e5                	mov    esp,ebp
1007d81d:	5d                   	pop    ebp
1007d81e:	c2 10 00             	ret    0x10
