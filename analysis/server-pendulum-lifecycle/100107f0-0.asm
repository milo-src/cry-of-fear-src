
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100107f0 <.text+0xf7f0>:
100107f0:	55                   	push   ebp
100107f1:	8b ec                	mov    ebp,esp
100107f3:	53                   	push   ebx
100107f4:	56                   	push   esi
100107f5:	57                   	push   edi
100107f6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100107f9:	8b d9                	mov    ebx,ecx
100107fb:	ba a4 41 1a 10       	mov    edx,0x101a41a4
10010800:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10010803:	8b c6                	mov    eax,esi
10010805:	8a 08                	mov    cl,BYTE PTR [eax]
10010807:	3a 0a                	cmp    cl,BYTE PTR [edx]
10010809:	75 1a                	jne    0x10010825
1001080b:	84 c9                	test   cl,cl
1001080d:	74 12                	je     0x10010821
1001080f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10010812:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10010815:	75 0e                	jne    0x10010825
10010817:	83 c0 02             	add    eax,0x2
1001081a:	83 c2 02             	add    edx,0x2
1001081d:	84 c9                	test   cl,cl
1001081f:	75 e4                	jne    0x10010805
10010821:	33 c0                	xor    eax,eax
10010823:	eb 05                	jmp    0x1001082a
10010825:	1b c0                	sbb    eax,eax
10010827:	83 c8 01             	or     eax,0x1
1001082a:	85 c0                	test   eax,eax
1001082c:	75 1f                	jne    0x1001084d
1001082e:	ff 77 08             	push   DWORD PTR [edi+0x8]
10010831:	e8 b6 ed 15 00       	call   0x1016f5ec
10010836:	83 c4 04             	add    esp,0x4
10010839:	d9 9b e0 00 00 00    	fstp   DWORD PTR [ebx+0xe0]
1001083f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10010846:	5f                   	pop    edi
10010847:	5e                   	pop    esi
10010848:	5b                   	pop    ebx
10010849:	5d                   	pop    ebp
1001084a:	c2 04 00             	ret    0x4
1001084d:	b9 10 40 1a 10       	mov    ecx,0x101a4010
10010852:	8b c6                	mov    eax,esi
10010854:	8a 10                	mov    dl,BYTE PTR [eax]
10010856:	3a 11                	cmp    dl,BYTE PTR [ecx]
10010858:	75 1a                	jne    0x10010874
1001085a:	84 d2                	test   dl,dl
1001085c:	74 12                	je     0x10010870
1001085e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10010861:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10010864:	75 0e                	jne    0x10010874
10010866:	83 c0 02             	add    eax,0x2
10010869:	83 c1 02             	add    ecx,0x2
1001086c:	84 d2                	test   dl,dl
1001086e:	75 e4                	jne    0x10010854
10010870:	33 c0                	xor    eax,eax
10010872:	eb 05                	jmp    0x10010879
10010874:	1b c0                	sbb    eax,eax
10010876:	83 c8 01             	or     eax,0x1
10010879:	85 c0                	test   eax,eax
1001087b:	75 20                	jne    0x1001089d
1001087d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10010880:	ff 77 08             	push   DWORD PTR [edi+0x8]
10010883:	83 c0 44             	add    eax,0x44
10010886:	50                   	push   eax
10010887:	e8 34 9e 10 00       	call   0x1011a6c0
1001088c:	83 c4 08             	add    esp,0x8
1001088f:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10010896:	5f                   	pop    edi
10010897:	5e                   	pop    esi
10010898:	5b                   	pop    ebx
10010899:	5d                   	pop    ebp
1001089a:	c2 04 00             	ret    0x4
1001089d:	b8 b0 41 1a 10       	mov    eax,0x101a41b0
100108a2:	8a 0e                	mov    cl,BYTE PTR [esi]
100108a4:	3a 08                	cmp    cl,BYTE PTR [eax]
100108a6:	75 1a                	jne    0x100108c2
100108a8:	84 c9                	test   cl,cl
100108aa:	74 12                	je     0x100108be
100108ac:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
100108af:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100108b2:	75 0e                	jne    0x100108c2
100108b4:	83 c6 02             	add    esi,0x2
100108b7:	83 c0 02             	add    eax,0x2
100108ba:	84 c9                	test   cl,cl
100108bc:	75 e4                	jne    0x100108a2
100108be:	33 c0                	xor    eax,eax
100108c0:	eb 05                	jmp    0x100108c7
100108c2:	1b c0                	sbb    eax,eax
100108c4:	83 c8 01             	or     eax,0x1
100108c7:	85 c0                	test   eax,eax
100108c9:	75 25                	jne    0x100108f0
100108cb:	ff 77 08             	push   DWORD PTR [edi+0x8]
100108ce:	e8 19 ed 15 00       	call   0x1016f5ec
100108d3:	dc 0d e0 1d 1a 10    	fmul   QWORD PTR ds:0x101a1de0
100108d9:	83 c4 04             	add    esp,0x4
100108dc:	d9 9b e8 00 00 00    	fstp   DWORD PTR [ebx+0xe8]
100108e2:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100108e9:	5f                   	pop    edi
100108ea:	5e                   	pop    esi
100108eb:	5b                   	pop    ebx
100108ec:	5d                   	pop    ebp
100108ed:	c2 04 00             	ret    0x4
100108f0:	57                   	push   edi
100108f1:	8b cb                	mov    ecx,ebx
100108f3:	e8 a8 d2 ff ff       	call   0x1000dba0
100108f8:	5f                   	pop    edi
100108f9:	5e                   	pop    esi
100108fa:	5b                   	pop    ebx
100108fb:	5d                   	pop    ebp
100108fc:	c2 04 00             	ret    0x4
