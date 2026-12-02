
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010c620 <.text+0x10b620>:
1010c620:	55                   	push   ebp
1010c621:	8b ec                	mov    ebp,esp
1010c623:	81 ec 88 00 00 00    	sub    esp,0x88
1010c629:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1010c62e:	33 c5                	xor    eax,ebp
1010c630:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010c633:	53                   	push   ebx
1010c634:	56                   	push   esi
1010c635:	57                   	push   edi
1010c636:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010c639:	8b f1                	mov    esi,ecx
1010c63b:	b9 30 7e 1d 10       	mov    ecx,0x101d7e30
1010c640:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
1010c643:	8b c3                	mov    eax,ebx
1010c645:	8a 10                	mov    dl,BYTE PTR [eax]
1010c647:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c649:	75 1a                	jne    0x1010c665
1010c64b:	84 d2                	test   dl,dl
1010c64d:	74 12                	je     0x1010c661
1010c64f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c652:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c655:	75 0e                	jne    0x1010c665
1010c657:	83 c0 02             	add    eax,0x2
1010c65a:	83 c1 02             	add    ecx,0x2
1010c65d:	84 d2                	test   dl,dl
1010c65f:	75 e4                	jne    0x1010c645
1010c661:	33 c0                	xor    eax,eax
1010c663:	eb 05                	jmp    0x1010c66a
1010c665:	1b c0                	sbb    eax,eax
1010c667:	83 c8 01             	or     eax,0x1
1010c66a:	85 c0                	test   eax,eax
1010c66c:	75 2b                	jne    0x1010c699
1010c66e:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c671:	e8 76 2f 06 00       	call   0x1016f5ec
1010c676:	83 c4 04             	add    esp,0x4
1010c679:	d9 9e 6c 01 00 00    	fstp   DWORD PTR [esi+0x16c]
1010c67f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c686:	5f                   	pop    edi
1010c687:	5e                   	pop    esi
1010c688:	5b                   	pop    ebx
1010c689:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c68c:	33 cd                	xor    ecx,ebp
1010c68e:	e8 20 15 03 00       	call   0x1013dbb3
1010c693:	8b e5                	mov    esp,ebp
1010c695:	5d                   	pop    ebp
1010c696:	c2 04 00             	ret    0x4
1010c699:	b9 10 0a 1e 10       	mov    ecx,0x101e0a10
1010c69e:	8b c3                	mov    eax,ebx
1010c6a0:	8a 10                	mov    dl,BYTE PTR [eax]
1010c6a2:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c6a4:	75 1a                	jne    0x1010c6c0
1010c6a6:	84 d2                	test   dl,dl
1010c6a8:	74 12                	je     0x1010c6bc
1010c6aa:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c6ad:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c6b0:	75 0e                	jne    0x1010c6c0
1010c6b2:	83 c0 02             	add    eax,0x2
1010c6b5:	83 c1 02             	add    ecx,0x2
1010c6b8:	84 d2                	test   dl,dl
1010c6ba:	75 e4                	jne    0x1010c6a0
1010c6bc:	33 c0                	xor    eax,eax
1010c6be:	eb 05                	jmp    0x1010c6c5
1010c6c0:	1b c0                	sbb    eax,eax
1010c6c2:	83 c8 01             	or     eax,0x1
1010c6c5:	85 c0                	test   eax,eax
1010c6c7:	75 2b                	jne    0x1010c6f4
1010c6c9:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c6cc:	e8 1b 2f 06 00       	call   0x1016f5ec
1010c6d1:	83 c4 04             	add    esp,0x4
1010c6d4:	d9 9e 70 01 00 00    	fstp   DWORD PTR [esi+0x170]
1010c6da:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c6e1:	5f                   	pop    edi
1010c6e2:	5e                   	pop    esi
1010c6e3:	5b                   	pop    ebx
1010c6e4:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c6e7:	33 cd                	xor    ecx,ebp
1010c6e9:	e8 c5 14 03 00       	call   0x1013dbb3
1010c6ee:	8b e5                	mov    esp,ebp
1010c6f0:	5d                   	pop    ebp
1010c6f1:	c2 04 00             	ret    0x4
1010c6f4:	b9 a0 52 1a 10       	mov    ecx,0x101a52a0
1010c6f9:	8b c3                	mov    eax,ebx
1010c6fb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1010c700:	8a 10                	mov    dl,BYTE PTR [eax]
1010c702:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c704:	75 1a                	jne    0x1010c720
1010c706:	84 d2                	test   dl,dl
1010c708:	74 12                	je     0x1010c71c
1010c70a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c70d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c710:	75 0e                	jne    0x1010c720
1010c712:	83 c0 02             	add    eax,0x2
1010c715:	83 c1 02             	add    ecx,0x2
1010c718:	84 d2                	test   dl,dl
1010c71a:	75 e4                	jne    0x1010c700
1010c71c:	33 c0                	xor    eax,eax
1010c71e:	eb 05                	jmp    0x1010c725
1010c720:	1b c0                	sbb    eax,eax
1010c722:	83 c8 01             	or     eax,0x1
1010c725:	85 c0                	test   eax,eax
1010c727:	75 2c                	jne    0x1010c755
1010c729:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c72c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c732:	83 c4 04             	add    esp,0x4
1010c735:	89 86 74 01 00 00    	mov    DWORD PTR [esi+0x174],eax
1010c73b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c742:	5f                   	pop    edi
1010c743:	5e                   	pop    esi
1010c744:	5b                   	pop    ebx
1010c745:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c748:	33 cd                	xor    ecx,ebp
1010c74a:	e8 64 14 03 00       	call   0x1013dbb3
1010c74f:	8b e5                	mov    esp,ebp
1010c751:	5d                   	pop    ebp
1010c752:	c2 04 00             	ret    0x4
1010c755:	68 dc 00 1e 10       	push   0x101e00dc
1010c75a:	53                   	push   ebx
1010c75b:	e8 40 e4 ef ff       	call   0x1000aba0
1010c760:	83 c4 08             	add    esp,0x8
1010c763:	85 c0                	test   eax,eax
1010c765:	74 2c                	je     0x1010c793
1010c767:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c76a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c770:	83 c4 04             	add    esp,0x4
1010c773:	89 86 7c 01 00 00    	mov    DWORD PTR [esi+0x17c],eax
1010c779:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c780:	5f                   	pop    edi
1010c781:	5e                   	pop    esi
1010c782:	5b                   	pop    ebx
1010c783:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c786:	33 cd                	xor    ecx,ebp
1010c788:	e8 26 14 03 00       	call   0x1013dbb3
1010c78d:	8b e5                	mov    esp,ebp
1010c78f:	5d                   	pop    ebp
1010c790:	c2 04 00             	ret    0x4
1010c793:	68 ec 00 1e 10       	push   0x101e00ec
1010c798:	53                   	push   ebx
1010c799:	e8 02 e4 ef ff       	call   0x1000aba0
1010c79e:	83 c4 08             	add    esp,0x8
1010c7a1:	85 c0                	test   eax,eax
1010c7a3:	74 2c                	je     0x1010c7d1
1010c7a5:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c7a8:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c7ae:	83 c4 04             	add    esp,0x4
1010c7b1:	89 86 80 01 00 00    	mov    DWORD PTR [esi+0x180],eax
1010c7b7:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c7be:	5f                   	pop    edi
1010c7bf:	5e                   	pop    esi
1010c7c0:	5b                   	pop    ebx
1010c7c1:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c7c4:	33 cd                	xor    ecx,ebp
1010c7c6:	e8 e8 13 03 00       	call   0x1013dbb3
1010c7cb:	8b e5                	mov    esp,ebp
1010c7cd:	5d                   	pop    ebp
1010c7ce:	c2 04 00             	ret    0x4
1010c7d1:	68 18 0a 1e 10       	push   0x101e0a18
1010c7d6:	53                   	push   ebx
1010c7d7:	e8 c4 e3 ef ff       	call   0x1000aba0
1010c7dc:	83 c4 08             	add    esp,0x8
1010c7df:	85 c0                	test   eax,eax
1010c7e1:	74 2b                	je     0x1010c80e
1010c7e3:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c7e6:	e8 73 ed 05 00       	call   0x1016b55e
1010c7eb:	83 c4 04             	add    esp,0x4
1010c7ee:	89 86 78 01 00 00    	mov    DWORD PTR [esi+0x178],eax
1010c7f4:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c7fb:	5f                   	pop    edi
1010c7fc:	5e                   	pop    esi
1010c7fd:	5b                   	pop    ebx
1010c7fe:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c801:	33 cd                	xor    ecx,ebp
1010c803:	e8 ab 13 03 00       	call   0x1013dbb3
1010c808:	8b e5                	mov    esp,ebp
1010c80a:	5d                   	pop    ebp
1010c80b:	c2 04 00             	ret    0x4
1010c80e:	68 38 3f 1d 10       	push   0x101d3f38
1010c813:	53                   	push   ebx
1010c814:	e8 87 e3 ef ff       	call   0x1000aba0
1010c819:	83 c4 08             	add    esp,0x8
1010c81c:	85 c0                	test   eax,eax
1010c81e:	74 7c                	je     0x1010c89c
1010c820:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c823:	e8 36 ed 05 00       	call   0x1016b55e
1010c828:	48                   	dec    eax
1010c829:	83 c4 04             	add    esp,0x4
1010c82c:	83 f8 03             	cmp    eax,0x3
1010c82f:	77 3a                	ja     0x1010c86b
1010c831:	ff 24 85 30 c9 10 10 	jmp    DWORD PTR [eax*4+0x1010c930]
1010c838:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010c83b:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x40000000
1010c842:	00 00 40 
1010c845:	eb 2e                	jmp    0x1010c875
1010c847:	c7 86 8c 01 00 00 01 	mov    DWORD PTR [esi+0x18c],0x1
1010c84e:	00 00 00 
1010c851:	eb 22                	jmp    0x1010c875
1010c853:	c7 86 8c 01 00 00 00 	mov    DWORD PTR [esi+0x18c],0x0
1010c85a:	00 00 00 
1010c85d:	eb 16                	jmp    0x1010c875
1010c85f:	c7 86 8c 01 00 00 04 	mov    DWORD PTR [esi+0x18c],0x4
1010c866:	00 00 00 
1010c869:	eb 0a                	jmp    0x1010c875
1010c86b:	c7 86 8c 01 00 00 03 	mov    DWORD PTR [esi+0x18c],0x3
1010c872:	00 00 00 
1010c875:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010c878:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x20000000
1010c87f:	00 00 20 
1010c882:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c889:	5f                   	pop    edi
1010c88a:	5e                   	pop    esi
1010c88b:	5b                   	pop    ebx
1010c88c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c88f:	33 cd                	xor    ecx,ebp
1010c891:	e8 1d 13 03 00       	call   0x1013dbb3
1010c896:	8b e5                	mov    esp,ebp
1010c898:	5d                   	pop    ebp
1010c899:	c2 04 00             	ret    0x4
1010c89c:	8b 86 e0 00 00 00    	mov    eax,DWORD PTR [esi+0xe0]
1010c8a2:	83 f8 10             	cmp    eax,0x10
1010c8a5:	7d 6f                	jge    0x1010c916
1010c8a7:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1010c8ad:	50                   	push   eax
1010c8ae:	53                   	push   ebx
1010c8af:	e8 ac de 00 00       	call   0x1011a760
1010c8b4:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1010c8ba:	50                   	push   eax
1010c8bb:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c8c1:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
1010c8c7:	89 84 8e ec 00 00 00 	mov    DWORD PTR [esi+ecx*4+0xec],eax
1010c8ce:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010c8d1:	e8 16 2d 06 00       	call   0x1016f5ec
1010c8d6:	8b 86 e0 00 00 00    	mov    eax,DWORD PTR [esi+0xe0]
1010c8dc:	83 c4 10             	add    esp,0x10
1010c8df:	d9 9d 78 ff ff ff    	fstp   DWORD PTR [ebp-0x88]
1010c8e5:	f3 0f 10 85 78 ff ff 	movss  xmm0,DWORD PTR [ebp-0x88]
1010c8ec:	ff 
1010c8ed:	f3 0f 11 84 86 2c 01 	movss  DWORD PTR [esi+eax*4+0x12c],xmm0
1010c8f4:	00 00 
1010c8f6:	ff 86 e0 00 00 00    	inc    DWORD PTR [esi+0xe0]
1010c8fc:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010c903:	5f                   	pop    edi
1010c904:	5e                   	pop    esi
1010c905:	5b                   	pop    ebx
1010c906:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c909:	33 cd                	xor    ecx,ebp
1010c90b:	e8 a3 12 03 00       	call   0x1013dbb3
1010c910:	8b e5                	mov    esp,ebp
1010c912:	5d                   	pop    ebp
1010c913:	c2 04 00             	ret    0x4
1010c916:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010c919:	40                   	inc    eax
1010c91a:	5f                   	pop    edi
1010c91b:	89 86 e0 00 00 00    	mov    DWORD PTR [esi+0xe0],eax
1010c921:	33 cd                	xor    ecx,ebp
1010c923:	5e                   	pop    esi
1010c924:	5b                   	pop    ebx
1010c925:	e8 89 12 03 00       	call   0x1013dbb3
1010c92a:	8b e5                	mov    esp,ebp
1010c92c:	5d                   	pop    ebp
1010c92d:	c2 04 00             	ret    0x4
