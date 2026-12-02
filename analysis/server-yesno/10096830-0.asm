
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10096830 <.text+0x95830>:
10096830:	55                   	push   ebp
10096831:	8b ec                	mov    ebp,esp
10096833:	53                   	push   ebx
10096834:	56                   	push   esi
10096835:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10096838:	ba 14 61 1c 10       	mov    edx,0x101c6114
1009683d:	57                   	push   edi
1009683e:	8b f9                	mov    edi,ecx
10096840:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
10096843:	8b c3                	mov    eax,ebx
10096845:	8a 08                	mov    cl,BYTE PTR [eax]
10096847:	3a 0a                	cmp    cl,BYTE PTR [edx]
10096849:	75 1a                	jne    0x10096865
1009684b:	84 c9                	test   cl,cl
1009684d:	74 12                	je     0x10096861
1009684f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10096852:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10096855:	75 0e                	jne    0x10096865
10096857:	83 c0 02             	add    eax,0x2
1009685a:	83 c2 02             	add    edx,0x2
1009685d:	84 c9                	test   cl,cl
1009685f:	75 e4                	jne    0x10096845
10096861:	33 c0                	xor    eax,eax
10096863:	eb 05                	jmp    0x1009686a
10096865:	1b c0                	sbb    eax,eax
10096867:	83 c8 01             	or     eax,0x1
1009686a:	85 c0                	test   eax,eax
1009686c:	75 20                	jne    0x1009688e
1009686e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096871:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096877:	83 c4 04             	add    esp,0x4
1009687a:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
10096880:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096887:	5f                   	pop    edi
10096888:	5e                   	pop    esi
10096889:	5b                   	pop    ebx
1009688a:	5d                   	pop    ebp
1009688b:	c2 04 00             	ret    0x4
1009688e:	b9 1c 61 1c 10       	mov    ecx,0x101c611c
10096893:	8b c3                	mov    eax,ebx
10096895:	8a 10                	mov    dl,BYTE PTR [eax]
10096897:	3a 11                	cmp    dl,BYTE PTR [ecx]
10096899:	75 1a                	jne    0x100968b5
1009689b:	84 d2                	test   dl,dl
1009689d:	74 12                	je     0x100968b1
1009689f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100968a2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100968a5:	75 0e                	jne    0x100968b5
100968a7:	83 c0 02             	add    eax,0x2
100968aa:	83 c1 02             	add    ecx,0x2
100968ad:	84 d2                	test   dl,dl
100968af:	75 e4                	jne    0x10096895
100968b1:	33 c0                	xor    eax,eax
100968b3:	eb 05                	jmp    0x100968ba
100968b5:	1b c0                	sbb    eax,eax
100968b7:	83 c8 01             	or     eax,0x1
100968ba:	85 c0                	test   eax,eax
100968bc:	75 1f                	jne    0x100968dd
100968be:	ff 76 08             	push   DWORD PTR [esi+0x8]
100968c1:	e8 98 4c 0d 00       	call   0x1016b55e
100968c6:	83 c4 04             	add    esp,0x4
100968c9:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
100968cf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100968d6:	5f                   	pop    edi
100968d7:	5e                   	pop    esi
100968d8:	5b                   	pop    ebx
100968d9:	5d                   	pop    ebp
100968da:	c2 04 00             	ret    0x4
100968dd:	b9 28 61 1c 10       	mov    ecx,0x101c6128
100968e2:	8b c3                	mov    eax,ebx
100968e4:	8a 10                	mov    dl,BYTE PTR [eax]
100968e6:	3a 11                	cmp    dl,BYTE PTR [ecx]
100968e8:	75 1a                	jne    0x10096904
100968ea:	84 d2                	test   dl,dl
100968ec:	74 12                	je     0x10096900
100968ee:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100968f1:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100968f4:	75 0e                	jne    0x10096904
100968f6:	83 c0 02             	add    eax,0x2
100968f9:	83 c1 02             	add    ecx,0x2
100968fc:	84 d2                	test   dl,dl
100968fe:	75 e4                	jne    0x100968e4
10096900:	33 c0                	xor    eax,eax
10096902:	eb 05                	jmp    0x10096909
10096904:	1b c0                	sbb    eax,eax
10096906:	83 c8 01             	or     eax,0x1
10096909:	85 c0                	test   eax,eax
1009690b:	75 20                	jne    0x1009692d
1009690d:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096910:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096916:	83 c4 04             	add    esp,0x4
10096919:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
1009691f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096926:	5f                   	pop    edi
10096927:	5e                   	pop    esi
10096928:	5b                   	pop    ebx
10096929:	5d                   	pop    ebp
1009692a:	c2 04 00             	ret    0x4
1009692d:	68 34 61 1c 10       	push   0x101c6134
10096932:	53                   	push   ebx
10096933:	e8 68 42 f7 ff       	call   0x1000aba0
10096938:	83 c4 08             	add    esp,0x8
1009693b:	85 c0                	test   eax,eax
1009693d:	74 1f                	je     0x1009695e
1009693f:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096942:	e8 17 4c 0d 00       	call   0x1016b55e
10096947:	83 c4 04             	add    esp,0x4
1009694a:	89 87 f8 00 00 00    	mov    DWORD PTR [edi+0xf8],eax
10096950:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096957:	5f                   	pop    edi
10096958:	5e                   	pop    esi
10096959:	5b                   	pop    ebx
1009695a:	5d                   	pop    ebp
1009695b:	c2 04 00             	ret    0x4
1009695e:	68 40 61 1c 10       	push   0x101c6140
10096963:	53                   	push   ebx
10096964:	e8 37 42 f7 ff       	call   0x1000aba0
10096969:	83 c4 08             	add    esp,0x8
1009696c:	85 c0                	test   eax,eax
1009696e:	74 20                	je     0x10096990
10096970:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096973:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096979:	83 c4 04             	add    esp,0x4
1009697c:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
10096982:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096989:	5f                   	pop    edi
1009698a:	5e                   	pop    esi
1009698b:	5b                   	pop    ebx
1009698c:	5d                   	pop    ebp
1009698d:	c2 04 00             	ret    0x4
10096990:	68 4c 61 1c 10       	push   0x101c614c
10096995:	53                   	push   ebx
10096996:	e8 05 42 f7 ff       	call   0x1000aba0
1009699b:	83 c4 08             	add    esp,0x8
1009699e:	85 c0                	test   eax,eax
100969a0:	74 20                	je     0x100969c2
100969a2:	ff 76 08             	push   DWORD PTR [esi+0x8]
100969a5:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100969ab:	83 c4 04             	add    esp,0x4
100969ae:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
100969b4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100969bb:	5f                   	pop    edi
100969bc:	5e                   	pop    esi
100969bd:	5b                   	pop    ebx
100969be:	5d                   	pop    ebp
100969bf:	c2 04 00             	ret    0x4
100969c2:	68 58 61 1c 10       	push   0x101c6158
100969c7:	53                   	push   ebx
100969c8:	e8 d3 41 f7 ff       	call   0x1000aba0
100969cd:	83 c4 08             	add    esp,0x8
100969d0:	85 c0                	test   eax,eax
100969d2:	74 20                	je     0x100969f4
100969d4:	ff 76 08             	push   DWORD PTR [esi+0x8]
100969d7:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100969dd:	83 c4 04             	add    esp,0x4
100969e0:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
100969e6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100969ed:	5f                   	pop    edi
100969ee:	5e                   	pop    esi
100969ef:	5b                   	pop    ebx
100969f0:	5d                   	pop    ebp
100969f1:	c2 04 00             	ret    0x4
100969f4:	68 64 61 1c 10       	push   0x101c6164
100969f9:	53                   	push   ebx
100969fa:	e8 a1 41 f7 ff       	call   0x1000aba0
100969ff:	83 c4 08             	add    esp,0x8
10096a02:	85 c0                	test   eax,eax
10096a04:	74 20                	je     0x10096a26
10096a06:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096a09:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096a0f:	83 c4 04             	add    esp,0x4
10096a12:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
10096a18:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096a1f:	5f                   	pop    edi
10096a20:	5e                   	pop    esi
10096a21:	5b                   	pop    ebx
10096a22:	5d                   	pop    ebp
10096a23:	c2 04 00             	ret    0x4
10096a26:	56                   	push   esi
10096a27:	8b cf                	mov    ecx,edi
10096a29:	e8 72 71 f7 ff       	call   0x1000dba0
10096a2e:	5f                   	pop    edi
10096a2f:	5e                   	pop    esi
10096a30:	5b                   	pop    ebx
10096a31:	5d                   	pop    ebp
10096a32:	c2 04 00             	ret    0x4
