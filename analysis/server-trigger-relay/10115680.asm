
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10115680 <.text+0x114680>:
10115680:	55                   	push   ebp
10115681:	8b ec                	mov    ebp,esp
10115683:	53                   	push   ebx
10115684:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10115687:	56                   	push   esi
10115688:	8b f1                	mov    esi,ecx
1011568a:	57                   	push   edi
1011568b:	53                   	push   ebx
1011568c:	ff b6 f0 00 00 00    	push   DWORD PTR [esi+0xf0]
10115692:	e8 c9 39 00 00       	call   0x10119060
10115697:	83 c4 08             	add    esp,0x8
1011569a:	85 c0                	test   eax,eax
1011569c:	0f 85 d5 00 00 00    	jne    0x10115777
101156a2:	8b be f4 00 00 00    	mov    edi,DWORD PTR [esi+0xf4]
101156a8:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
101156ab:	85 ff                	test   edi,edi
101156ad:	0f 84 83 00 00 00    	je     0x10115736
101156b3:	83 ba a4 01 00 00 00 	cmp    DWORD PTR [edx+0x1a4],0x0
101156ba:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101156bf:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
101156c2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101156c8:	7c 06                	jl     0x101156d0
101156ca:	8b 8e ec 00 00 00    	mov    ecx,DWORD PTR [esi+0xec]
101156d0:	51                   	push   ecx
101156d1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101156d8:	03 c7                	add    eax,edi
101156da:	51                   	push   ecx
101156db:	56                   	push   esi
101156dc:	53                   	push   ebx
101156dd:	50                   	push   eax
101156de:	e8 0d c9 fe ff       	call   0x10101ff0
101156e3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
101156e6:	83 c4 14             	add    esp,0x14
101156e9:	f6 82 a4 01 00 00 02 	test   BYTE PTR [edx+0x1a4],0x2
101156f0:	74 39                	je     0x1011572b
101156f2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101156f7:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
101156fd:	8b 86 f4 00 00 00    	mov    eax,DWORD PTR [esi+0xf4]
10115703:	03 c1                	add    eax,ecx
10115705:	50                   	push   eax
10115706:	8b 86 f0 00 00 00    	mov    eax,DWORD PTR [esi+0xf0]
1011570c:	03 c1                	add    eax,ecx
1011570e:	50                   	push   eax
1011570f:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
10115715:	03 c1                	add    eax,ecx
10115717:	50                   	push   eax
10115718:	68 00 06 1e 10       	push   0x101e0600
1011571d:	6a 01                	push   0x1
1011571f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115725:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10115728:	83 c4 14             	add    esp,0x14
1011572b:	8b 82 a4 01 00 00    	mov    eax,DWORD PTR [edx+0x1a4]
10115731:	e9 88 02 00 00       	jmp    0x101159be
10115736:	f6 82 a4 01 00 00 02 	test   BYTE PTR [edx+0x1a4],0x2
1011573d:	0f 84 9c 02 00 00    	je     0x101159df
10115743:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115748:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1011574e:	8b 86 f0 00 00 00    	mov    eax,DWORD PTR [esi+0xf0]
10115754:	03 c1                	add    eax,ecx
10115756:	50                   	push   eax
10115757:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1011575d:	03 c1                	add    eax,ecx
1011575f:	50                   	push   eax
10115760:	68 70 06 1e 10       	push   0x101e0670
10115765:	6a 01                	push   0x1
10115767:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011576d:	83 c4 10             	add    esp,0x10
10115770:	5f                   	pop    edi
10115771:	5e                   	pop    esi
10115772:	5b                   	pop    ebx
10115773:	5d                   	pop    ebp
10115774:	c2 10 00             	ret    0x10
10115777:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011577a:	8b 7d 10             	mov    edi,DWORD PTR [ebp+0x10]
1011577d:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10115784:	74 71                	je     0x101157f7
10115786:	57                   	push   edi
10115787:	e8 24 11 00 00       	call   0x101168b0
1011578c:	50                   	push   eax
1011578d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115790:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
10115796:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011579b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
101157a1:	51                   	push   ecx
101157a2:	68 b4 06 1e 10       	push   0x101e06b4
101157a7:	6a 01                	push   0x1
101157a9:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101157af:	83 c4 14             	add    esp,0x14
101157b2:	85 db                	test   ebx,ebx
101157b4:	74 31                	je     0x101157e7
101157b6:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
101157b9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101157be:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
101157c4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101157ca:	85 d2                	test   edx,edx
101157cc:	75 04                	jne    0x101157d2
101157ce:	03 01                	add    eax,DWORD PTR [ecx]
101157d0:	eb 02                	jmp    0x101157d4
101157d2:	03 c2                	add    eax,edx
101157d4:	50                   	push   eax
101157d5:	68 dc 06 1e 10       	push   0x101e06dc
101157da:	6a 01                	push   0x1
101157dc:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101157e2:	83 c4 0c             	add    esp,0xc
101157e5:	eb 10                	jmp    0x101157f7
101157e7:	68 e8 06 1e 10       	push   0x101e06e8
101157ec:	6a 01                	push   0x1
101157ee:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101157f4:	83 c4 08             	add    esp,0x8
101157f7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101157fa:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
10115801:	75 2d                	jne    0x10115830
10115803:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
1011580a:	75 24                	jne    0x10115830
1011580c:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10115813:	0f 84 c6 01 00 00    	je     0x101159df
10115819:	68 d8 53 1a 10       	push   0x101a53d8
1011581e:	6a 01                	push   0x1
10115820:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115826:	83 c4 08             	add    esp,0x8
10115829:	5f                   	pop    edi
1011582a:	5e                   	pop    esi
1011582b:	5b                   	pop    ebx
1011582c:	5d                   	pop    ebp
1011582d:	c2 10 00             	ret    0x10
10115830:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10115836:	85 c9                	test   ecx,ecx
10115838:	74 1d                	je     0x10115857
1011583a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011583f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115845:	03 c1                	add    eax,ecx
10115847:	50                   	push   eax
10115848:	53                   	push   ebx
10115849:	e8 92 29 fa ff       	call   0x100b81e0
1011584e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115851:	83 c4 08             	add    esp,0x8
10115854:	d9 5d 14             	fstp   DWORD PTR [ebp+0x14]
10115857:	8b 8e ec 00 00 00    	mov    ecx,DWORD PTR [esi+0xec]
1011585d:	83 f9 05             	cmp    ecx,0x5
10115860:	75 6e                	jne    0x101158d0
10115862:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10115869:	74 5b                	je     0x101158c6
1011586b:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
10115872:	00 
10115873:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1011587a:	9f                   	lahf
1011587b:	f6 c4 44             	test   ah,0x44
1011587e:	7b 2f                	jnp    0x101158af
10115880:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115883:	83 ec 08             	sub    esp,0x8
10115886:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011588b:	57                   	push   edi
1011588c:	e8 1f 10 00 00       	call   0x101168b0
10115891:	83 c4 04             	add    esp,0x4
10115894:	50                   	push   eax
10115895:	68 f4 06 1e 10       	push   0x101e06f4
1011589a:	6a 01                	push   0x1
1011589c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101158a2:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
101158a7:	83 c4 14             	add    esp,0x14
101158aa:	e9 f7 00 00 00       	jmp    0x101159a6
101158af:	57                   	push   edi
101158b0:	e8 fb 0f 00 00       	call   0x101168b0
101158b5:	50                   	push   eax
101158b6:	68 1c 07 1e 10       	push   0x101e071c
101158bb:	6a 01                	push   0x1
101158bd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101158c3:	83 c4 10             	add    esp,0x10
101158c6:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
101158cb:	e9 d6 00 00 00       	jmp    0x101159a6
101158d0:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
101158d6:	83 f9 02             	cmp    ecx,0x2
101158d9:	75 6c                	jne    0x10115947
101158db:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
101158e0:	84 c1                	test   cl,al
101158e2:	0f 84 b8 00 00 00    	je     0x101159a0
101158e8:	f3 0f 10 96 dc 00 00 	movss  xmm2,DWORD PTR [esi+0xdc]
101158ef:	00 
101158f0:	0f 2e 15 70 13 1a 10 	ucomiss xmm2,DWORD PTR ds:0x101a1370
101158f7:	0f 5a c8             	cvtps2pd xmm1,xmm0
101158fa:	9f                   	lahf
101158fb:	f6 c4 44             	test   ah,0x44
101158fe:	7b 28                	jnp    0x10115928
10115900:	0f 5a c2             	cvtps2pd xmm0,xmm2
10115903:	83 ec 10             	sub    esp,0x10
10115906:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1011590c:	f2 0f 11 0c 24       	movsd  QWORD PTR [esp],xmm1
10115911:	68 38 07 1e 10       	push   0x101e0738
10115916:	6a 01                	push   0x1
10115918:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011591e:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
10115923:	83 c4 18             	add    esp,0x18
10115926:	eb 78                	jmp    0x101159a0
10115928:	83 ec 08             	sub    esp,0x8
1011592b:	f2 0f 11 0c 24       	movsd  QWORD PTR [esp],xmm1
10115930:	68 60 07 1e 10       	push   0x101e0760
10115935:	6a 01                	push   0x1
10115937:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011593d:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
10115942:	83 c4 10             	add    esp,0x10
10115945:	eb 59                	jmp    0x101159a0
10115947:	0f 57 c0             	xorps  xmm0,xmm0
1011594a:	a8 02                	test   al,0x2
1011594c:	74 52                	je     0x101159a0
1011594e:	f3 0f 10 8e dc 00 00 	movss  xmm1,DWORD PTR [esi+0xdc]
10115955:	00 
10115956:	0f 2e c8             	ucomiss xmm1,xmm0
10115959:	9f                   	lahf
1011595a:	f6 c4 44             	test   ah,0x44
1011595d:	7b 27                	jnp    0x10115986
1011595f:	0f 5a c1             	cvtps2pd xmm0,xmm1
10115962:	83 ec 08             	sub    esp,0x8
10115965:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011596a:	51                   	push   ecx
1011596b:	e8 40 0f 00 00       	call   0x101168b0
10115970:	83 c4 04             	add    esp,0x4
10115973:	50                   	push   eax
10115974:	68 7c 07 1e 10       	push   0x101e077c
10115979:	6a 01                	push   0x1
1011597b:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115981:	83 c4 14             	add    esp,0x14
10115984:	eb 17                	jmp    0x1011599d
10115986:	51                   	push   ecx
10115987:	e8 24 0f 00 00       	call   0x101168b0
1011598c:	50                   	push   eax
1011598d:	68 9c 07 1e 10       	push   0x101e079c
10115992:	6a 01                	push   0x1
10115994:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011599a:	83 c4 10             	add    esp,0x10
1011599d:	0f 57 c0             	xorps  xmm0,xmm0
101159a0:	8b be ec 00 00 00    	mov    edi,DWORD PTR [esi+0xec]
101159a6:	51                   	push   ecx
101159a7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
101159ac:	8b ce                	mov    ecx,esi
101159ae:	57                   	push   edi
101159af:	53                   	push   ebx
101159b0:	e8 7b cf fe ff       	call   0x10102930
101159b5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101159b8:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
101159be:	a8 01                	test   al,0x1
101159c0:	74 1d                	je     0x101159df
101159c2:	a8 02                	test   al,0x2
101159c4:	74 10                	je     0x101159d6
101159c6:	68 4c 06 1e 10       	push   0x101e064c
101159cb:	6a 01                	push   0x1
101159cd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101159d3:	83 c4 08             	add    esp,0x8
101159d6:	56                   	push   esi
101159d7:	e8 24 3f 00 00       	call   0x10119900
101159dc:	83 c4 04             	add    esp,0x4
101159df:	5f                   	pop    edi
101159e0:	5e                   	pop    esi
101159e1:	5b                   	pop    ebx
101159e2:	5d                   	pop    ebp
101159e3:	c2 10 00             	ret    0x10
