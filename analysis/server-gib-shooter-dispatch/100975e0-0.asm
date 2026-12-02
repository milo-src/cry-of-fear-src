
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100975e0 <.text+0x965e0>:
100975e0:	55                   	push   ebp
100975e1:	8b ec                	mov    ebp,esp
100975e3:	53                   	push   ebx
100975e4:	56                   	push   esi
100975e5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100975e8:	ba 10 fa 1b 10       	mov    edx,0x101bfa10
100975ed:	57                   	push   edi
100975ee:	8b f9                	mov    edi,ecx
100975f0:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
100975f3:	8b c3                	mov    eax,ebx
100975f5:	8a 08                	mov    cl,BYTE PTR [eax]
100975f7:	3a 0a                	cmp    cl,BYTE PTR [edx]
100975f9:	75 1a                	jne    0x10097615
100975fb:	84 c9                	test   cl,cl
100975fd:	74 12                	je     0x10097611
100975ff:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10097602:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10097605:	75 0e                	jne    0x10097615
10097607:	83 c0 02             	add    eax,0x2
1009760a:	83 c2 02             	add    edx,0x2
1009760d:	84 c9                	test   cl,cl
1009760f:	75 e4                	jne    0x100975f5
10097611:	33 c0                	xor    eax,eax
10097613:	eb 05                	jmp    0x1009761a
10097615:	1b c0                	sbb    eax,eax
10097617:	83 c8 01             	or     eax,0x1
1009761a:	85 c0                	test   eax,eax
1009761c:	75 25                	jne    0x10097643
1009761e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097621:	e8 38 3f 0d 00       	call   0x1016b55e
10097626:	83 c4 04             	add    esp,0x4
10097629:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
1009762f:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
10097635:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009763c:	5f                   	pop    edi
1009763d:	5e                   	pop    esi
1009763e:	5b                   	pop    ebx
1009763f:	5d                   	pop    ebp
10097640:	c2 04 00             	ret    0x4
10097643:	b9 28 13 1c 10       	mov    ecx,0x101c1328
10097648:	8b c3                	mov    eax,ebx
1009764a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10097650:	8a 10                	mov    dl,BYTE PTR [eax]
10097652:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097654:	75 1a                	jne    0x10097670
10097656:	84 d2                	test   dl,dl
10097658:	74 12                	je     0x1009766c
1009765a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009765d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097660:	75 0e                	jne    0x10097670
10097662:	83 c0 02             	add    eax,0x2
10097665:	83 c1 02             	add    ecx,0x2
10097668:	84 d2                	test   dl,dl
1009766a:	75 e4                	jne    0x10097650
1009766c:	33 c0                	xor    eax,eax
1009766e:	eb 05                	jmp    0x10097675
10097670:	1b c0                	sbb    eax,eax
10097672:	83 c8 01             	or     eax,0x1
10097675:	85 c0                	test   eax,eax
10097677:	0f 84 28 01 00 00    	je     0x100977a5
1009767d:	b9 4c fa 1b 10       	mov    ecx,0x101bfa4c
10097682:	8b c3                	mov    eax,ebx
10097684:	8a 10                	mov    dl,BYTE PTR [eax]
10097686:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097688:	75 1a                	jne    0x100976a4
1009768a:	84 d2                	test   dl,dl
1009768c:	74 12                	je     0x100976a0
1009768e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097691:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097694:	75 0e                	jne    0x100976a4
10097696:	83 c0 02             	add    eax,0x2
10097699:	83 c1 02             	add    ecx,0x2
1009769c:	84 d2                	test   dl,dl
1009769e:	75 e4                	jne    0x10097684
100976a0:	33 c0                	xor    eax,eax
100976a2:	eb 05                	jmp    0x100976a9
100976a4:	1b c0                	sbb    eax,eax
100976a6:	83 c8 01             	or     eax,0x1
100976a9:	85 c0                	test   eax,eax
100976ab:	75 1f                	jne    0x100976cc
100976ad:	ff 76 08             	push   DWORD PTR [esi+0x8]
100976b0:	e8 37 7f 0d 00       	call   0x1016f5ec
100976b5:	83 c4 04             	add    esp,0x4
100976b8:	d9 9f fc 00 00 00    	fstp   DWORD PTR [edi+0xfc]
100976be:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100976c5:	5f                   	pop    edi
100976c6:	5e                   	pop    esi
100976c7:	5b                   	pop    ebx
100976c8:	5d                   	pop    ebp
100976c9:	c2 04 00             	ret    0x4
100976cc:	68 5c fa 1b 10       	push   0x101bfa5c
100976d1:	53                   	push   ebx
100976d2:	e8 c9 34 f7 ff       	call   0x1000aba0
100976d7:	83 c4 08             	add    esp,0x8
100976da:	85 c0                	test   eax,eax
100976dc:	74 1f                	je     0x100976fd
100976de:	ff 76 08             	push   DWORD PTR [esi+0x8]
100976e1:	e8 06 7f 0d 00       	call   0x1016f5ec
100976e6:	83 c4 04             	add    esp,0x4
100976e9:	d9 9f 00 01 00 00    	fstp   DWORD PTR [edi+0x100]
100976ef:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100976f6:	5f                   	pop    edi
100976f7:	5e                   	pop    esi
100976f8:	5b                   	pop    ebx
100976f9:	5d                   	pop    ebp
100976fa:	c2 04 00             	ret    0x4
100976fd:	68 38 13 1c 10       	push   0x101c1338
10097702:	53                   	push   ebx
10097703:	e8 98 34 f7 ff       	call   0x1000aba0
10097708:	83 c4 08             	add    esp,0x8
1009770b:	85 c0                	test   eax,eax
1009770d:	74 20                	je     0x1009772f
1009770f:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097712:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10097718:	83 c4 04             	add    esp,0x4
1009771b:	89 87 04 01 00 00    	mov    DWORD PTR [edi+0x104],eax
10097721:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097728:	5f                   	pop    edi
10097729:	5e                   	pop    esi
1009772a:	5b                   	pop    ebx
1009772b:	5d                   	pop    ebp
1009772c:	c2 04 00             	ret    0x4
1009772f:	68 78 fa 1b 10       	push   0x101bfa78
10097734:	53                   	push   ebx
10097735:	e8 66 34 f7 ff       	call   0x1000aba0
1009773a:	83 c4 08             	add    esp,0x8
1009773d:	85 c0                	test   eax,eax
1009773f:	74 20                	je     0x10097761
10097741:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097744:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1009774a:	83 c4 04             	add    esp,0x4
1009774d:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
10097753:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009775a:	5f                   	pop    edi
1009775b:	5e                   	pop    esi
1009775c:	5b                   	pop    ebx
1009775d:	5d                   	pop    ebp
1009775e:	c2 04 00             	ret    0x4
10097761:	68 88 fa 1b 10       	push   0x101bfa88
10097766:	53                   	push   ebx
10097767:	e8 34 34 f7 ff       	call   0x1000aba0
1009776c:	83 c4 08             	add    esp,0x8
1009776f:	85 c0                	test   eax,eax
10097771:	74 20                	je     0x10097793
10097773:	ff 76 08             	push   DWORD PTR [esi+0x8]
10097776:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1009777c:	83 c4 04             	add    esp,0x4
1009777f:	89 87 0c 01 00 00    	mov    DWORD PTR [edi+0x10c],eax
10097785:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009778c:	5f                   	pop    edi
1009778d:	5e                   	pop    esi
1009778e:	5b                   	pop    ebx
1009778f:	5d                   	pop    ebp
10097790:	c2 04 00             	ret    0x4
10097793:	68 98 fa 1b 10       	push   0x101bfa98
10097798:	53                   	push   ebx
10097799:	e8 02 34 f7 ff       	call   0x1000aba0
1009779e:	83 c4 08             	add    esp,0x8
100977a1:	85 c0                	test   eax,eax
100977a3:	74 20                	je     0x100977c5
100977a5:	ff 76 08             	push   DWORD PTR [esi+0x8]
100977a8:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100977ae:	83 c4 04             	add    esp,0x4
100977b1:	89 87 10 01 00 00    	mov    DWORD PTR [edi+0x110],eax
100977b7:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100977be:	5f                   	pop    edi
100977bf:	5e                   	pop    esi
100977c0:	5b                   	pop    ebx
100977c1:	5d                   	pop    ebp
100977c2:	c2 04 00             	ret    0x4
100977c5:	68 a8 fa 1b 10       	push   0x101bfaa8
100977ca:	53                   	push   ebx
100977cb:	e8 d0 33 f7 ff       	call   0x1000aba0
100977d0:	83 c4 08             	add    esp,0x8
100977d3:	85 c0                	test   eax,eax
100977d5:	74 20                	je     0x100977f7
100977d7:	ff 76 08             	push   DWORD PTR [esi+0x8]
100977da:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100977e0:	83 c4 04             	add    esp,0x4
100977e3:	89 87 14 01 00 00    	mov    DWORD PTR [edi+0x114],eax
100977e9:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100977f0:	5f                   	pop    edi
100977f1:	5e                   	pop    esi
100977f2:	5b                   	pop    ebx
100977f3:	5d                   	pop    ebp
100977f4:	c2 04 00             	ret    0x4
100977f7:	68 bc fa 1b 10       	push   0x101bfabc
100977fc:	53                   	push   ebx
100977fd:	e8 9e 33 f7 ff       	call   0x1000aba0
10097802:	83 c4 08             	add    esp,0x8
10097805:	85 c0                	test   eax,eax
10097807:	74 1f                	je     0x10097828
10097809:	ff 76 08             	push   DWORD PTR [esi+0x8]
1009780c:	e8 4d 3d 0d 00       	call   0x1016b55e
10097811:	83 c4 04             	add    esp,0x4
10097814:	89 87 18 01 00 00    	mov    DWORD PTR [edi+0x118],eax
1009781a:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10097821:	5f                   	pop    edi
10097822:	5e                   	pop    esi
10097823:	5b                   	pop    ebx
10097824:	5d                   	pop    ebp
10097825:	c2 04 00             	ret    0x4
10097828:	56                   	push   esi
10097829:	8b cf                	mov    ecx,edi
1009782b:	e8 90 ab 06 00       	call   0x101023c0
10097830:	5f                   	pop    edi
10097831:	5e                   	pop    esi
10097832:	5b                   	pop    ebx
10097833:	5d                   	pop    ebp
10097834:	c2 04 00             	ret    0x4
