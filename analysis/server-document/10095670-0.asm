
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10095670 <.text+0x94670>:
10095670:	55                   	push   ebp
10095671:	8b ec                	mov    ebp,esp
10095673:	53                   	push   ebx
10095674:	56                   	push   esi
10095675:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10095678:	8b d9                	mov    ebx,ecx
1009567a:	57                   	push   edi
1009567b:	ba a0 fd 1b 10       	mov    edx,0x101bfda0
10095680:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10095683:	8b c7                	mov    eax,edi
10095685:	8a 08                	mov    cl,BYTE PTR [eax]
10095687:	3a 0a                	cmp    cl,BYTE PTR [edx]
10095689:	75 1a                	jne    0x100956a5
1009568b:	84 c9                	test   cl,cl
1009568d:	74 12                	je     0x100956a1
1009568f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10095692:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10095695:	75 0e                	jne    0x100956a5
10095697:	83 c0 02             	add    eax,0x2
1009569a:	83 c2 02             	add    edx,0x2
1009569d:	84 c9                	test   cl,cl
1009569f:	75 e4                	jne    0x10095685
100956a1:	33 c0                	xor    eax,eax
100956a3:	eb 05                	jmp    0x100956aa
100956a5:	1b c0                	sbb    eax,eax
100956a7:	83 c8 01             	or     eax,0x1
100956aa:	85 c0                	test   eax,eax
100956ac:	75 25                	jne    0x100956d3
100956ae:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
100956b1:	8d 93 dc 00 00 00    	lea    edx,[ebx+0xdc]
100956b7:	8a 01                	mov    al,BYTE PTR [ecx]
100956b9:	8d 49 01             	lea    ecx,[ecx+0x1]
100956bc:	88 02                	mov    BYTE PTR [edx],al
100956be:	8d 52 01             	lea    edx,[edx+0x1]
100956c1:	84 c0                	test   al,al
100956c3:	75 f2                	jne    0x100956b7
100956c5:	5f                   	pop    edi
100956c6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100956cd:	5e                   	pop    esi
100956ce:	5b                   	pop    ebx
100956cf:	5d                   	pop    ebp
100956d0:	c2 04 00             	ret    0x4
100956d3:	b9 a8 fd 1b 10       	mov    ecx,0x101bfda8
100956d8:	8b c7                	mov    eax,edi
100956da:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
100956e0:	8a 10                	mov    dl,BYTE PTR [eax]
100956e2:	3a 11                	cmp    dl,BYTE PTR [ecx]
100956e4:	75 1a                	jne    0x10095700
100956e6:	84 d2                	test   dl,dl
100956e8:	74 12                	je     0x100956fc
100956ea:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100956ed:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100956f0:	75 0e                	jne    0x10095700
100956f2:	83 c0 02             	add    eax,0x2
100956f5:	83 c1 02             	add    ecx,0x2
100956f8:	84 d2                	test   dl,dl
100956fa:	75 e4                	jne    0x100956e0
100956fc:	33 c0                	xor    eax,eax
100956fe:	eb 05                	jmp    0x10095705
10095700:	1b c0                	sbb    eax,eax
10095702:	83 c8 01             	or     eax,0x1
10095705:	85 c0                	test   eax,eax
10095707:	75 25                	jne    0x1009572e
10095709:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
1009570c:	8d 93 fc 00 00 00    	lea    edx,[ebx+0xfc]
10095712:	8a 01                	mov    al,BYTE PTR [ecx]
10095714:	8d 49 01             	lea    ecx,[ecx+0x1]
10095717:	88 02                	mov    BYTE PTR [edx],al
10095719:	8d 52 01             	lea    edx,[edx+0x1]
1009571c:	84 c0                	test   al,al
1009571e:	75 f2                	jne    0x10095712
10095720:	5f                   	pop    edi
10095721:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095728:	5e                   	pop    esi
10095729:	5b                   	pop    ebx
1009572a:	5d                   	pop    ebp
1009572b:	c2 04 00             	ret    0x4
1009572e:	b9 b0 fd 1b 10       	mov    ecx,0x101bfdb0
10095733:	8b c7                	mov    eax,edi
10095735:	8a 10                	mov    dl,BYTE PTR [eax]
10095737:	3a 11                	cmp    dl,BYTE PTR [ecx]
10095739:	75 1a                	jne    0x10095755
1009573b:	84 d2                	test   dl,dl
1009573d:	74 12                	je     0x10095751
1009573f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10095742:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10095745:	75 0e                	jne    0x10095755
10095747:	83 c0 02             	add    eax,0x2
1009574a:	83 c1 02             	add    ecx,0x2
1009574d:	84 d2                	test   dl,dl
1009574f:	75 e4                	jne    0x10095735
10095751:	33 c0                	xor    eax,eax
10095753:	eb 05                	jmp    0x1009575a
10095755:	1b c0                	sbb    eax,eax
10095757:	83 c8 01             	or     eax,0x1
1009575a:	85 c0                	test   eax,eax
1009575c:	75 25                	jne    0x10095783
1009575e:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
10095761:	8d 93 1c 01 00 00    	lea    edx,[ebx+0x11c]
10095767:	8a 01                	mov    al,BYTE PTR [ecx]
10095769:	8d 49 01             	lea    ecx,[ecx+0x1]
1009576c:	88 02                	mov    BYTE PTR [edx],al
1009576e:	8d 52 01             	lea    edx,[edx+0x1]
10095771:	84 c0                	test   al,al
10095773:	75 f2                	jne    0x10095767
10095775:	5f                   	pop    edi
10095776:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009577d:	5e                   	pop    esi
1009577e:	5b                   	pop    ebx
1009577f:	5d                   	pop    ebp
10095780:	c2 04 00             	ret    0x4
10095783:	68 b8 fd 1b 10       	push   0x101bfdb8
10095788:	57                   	push   edi
10095789:	e8 12 54 f7 ff       	call   0x1000aba0
1009578e:	83 c4 08             	add    esp,0x8
10095791:	85 c0                	test   eax,eax
10095793:	74 27                	je     0x100957bc
10095795:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
10095798:	8d 93 3c 01 00 00    	lea    edx,[ebx+0x13c]
1009579e:	66 90                	xchg   ax,ax
100957a0:	8a 01                	mov    al,BYTE PTR [ecx]
100957a2:	8d 49 01             	lea    ecx,[ecx+0x1]
100957a5:	88 02                	mov    BYTE PTR [edx],al
100957a7:	8d 52 01             	lea    edx,[edx+0x1]
100957aa:	84 c0                	test   al,al
100957ac:	75 f2                	jne    0x100957a0
100957ae:	5f                   	pop    edi
100957af:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100957b6:	5e                   	pop    esi
100957b7:	5b                   	pop    ebx
100957b8:	5d                   	pop    ebp
100957b9:	c2 04 00             	ret    0x4
100957bc:	68 c0 fd 1b 10       	push   0x101bfdc0
100957c1:	57                   	push   edi
100957c2:	e8 d9 53 f7 ff       	call   0x1000aba0
100957c7:	83 c4 08             	add    esp,0x8
100957ca:	85 c0                	test   eax,eax
100957cc:	74 25                	je     0x100957f3
100957ce:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
100957d1:	8d 93 5c 01 00 00    	lea    edx,[ebx+0x15c]
100957d7:	8a 01                	mov    al,BYTE PTR [ecx]
100957d9:	8d 49 01             	lea    ecx,[ecx+0x1]
100957dc:	88 02                	mov    BYTE PTR [edx],al
100957de:	8d 52 01             	lea    edx,[edx+0x1]
100957e1:	84 c0                	test   al,al
100957e3:	75 f2                	jne    0x100957d7
100957e5:	5f                   	pop    edi
100957e6:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100957ed:	5e                   	pop    esi
100957ee:	5b                   	pop    ebx
100957ef:	5d                   	pop    ebp
100957f0:	c2 04 00             	ret    0x4
100957f3:	68 c8 fd 1b 10       	push   0x101bfdc8
100957f8:	57                   	push   edi
100957f9:	e8 a2 53 f7 ff       	call   0x1000aba0
100957fe:	83 c4 08             	add    esp,0x8
10095801:	85 c0                	test   eax,eax
10095803:	74 27                	je     0x1009582c
10095805:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
10095808:	8d 93 7c 01 00 00    	lea    edx,[ebx+0x17c]
1009580e:	66 90                	xchg   ax,ax
10095810:	8a 01                	mov    al,BYTE PTR [ecx]
10095812:	8d 49 01             	lea    ecx,[ecx+0x1]
10095815:	88 02                	mov    BYTE PTR [edx],al
10095817:	8d 52 01             	lea    edx,[edx+0x1]
1009581a:	84 c0                	test   al,al
1009581c:	75 f2                	jne    0x10095810
1009581e:	5f                   	pop    edi
1009581f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095826:	5e                   	pop    esi
10095827:	5b                   	pop    ebx
10095828:	5d                   	pop    ebp
10095829:	c2 04 00             	ret    0x4
1009582c:	68 d0 fd 1b 10       	push   0x101bfdd0
10095831:	57                   	push   edi
10095832:	e8 69 53 f7 ff       	call   0x1000aba0
10095837:	83 c4 08             	add    esp,0x8
1009583a:	85 c0                	test   eax,eax
1009583c:	74 25                	je     0x10095863
1009583e:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
10095841:	8d 93 9c 01 00 00    	lea    edx,[ebx+0x19c]
10095847:	8a 01                	mov    al,BYTE PTR [ecx]
10095849:	8d 49 01             	lea    ecx,[ecx+0x1]
1009584c:	88 02                	mov    BYTE PTR [edx],al
1009584e:	8d 52 01             	lea    edx,[edx+0x1]
10095851:	84 c0                	test   al,al
10095853:	75 f2                	jne    0x10095847
10095855:	5f                   	pop    edi
10095856:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009585d:	5e                   	pop    esi
1009585e:	5b                   	pop    ebx
1009585f:	5d                   	pop    ebp
10095860:	c2 04 00             	ret    0x4
10095863:	68 d8 fd 1b 10       	push   0x101bfdd8
10095868:	57                   	push   edi
10095869:	e8 32 53 f7 ff       	call   0x1000aba0
1009586e:	83 c4 08             	add    esp,0x8
10095871:	85 c0                	test   eax,eax
10095873:	74 27                	je     0x1009589c
10095875:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
10095878:	8d 93 bc 01 00 00    	lea    edx,[ebx+0x1bc]
1009587e:	66 90                	xchg   ax,ax
10095880:	8a 01                	mov    al,BYTE PTR [ecx]
10095882:	8d 49 01             	lea    ecx,[ecx+0x1]
10095885:	88 02                	mov    BYTE PTR [edx],al
10095887:	8d 52 01             	lea    edx,[edx+0x1]
1009588a:	84 c0                	test   al,al
1009588c:	75 f2                	jne    0x10095880
1009588e:	5f                   	pop    edi
1009588f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095896:	5e                   	pop    esi
10095897:	5b                   	pop    ebx
10095898:	5d                   	pop    ebp
10095899:	c2 04 00             	ret    0x4
1009589c:	68 e0 fd 1b 10       	push   0x101bfde0
100958a1:	57                   	push   edi
100958a2:	e8 f9 52 f7 ff       	call   0x1000aba0
100958a7:	83 c4 08             	add    esp,0x8
100958aa:	85 c0                	test   eax,eax
100958ac:	74 20                	je     0x100958ce
100958ae:	ff 76 08             	push   DWORD PTR [esi+0x8]
100958b1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100958b7:	83 c4 04             	add    esp,0x4
100958ba:	89 83 dc 01 00 00    	mov    DWORD PTR [ebx+0x1dc],eax
100958c0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100958c7:	5f                   	pop    edi
100958c8:	5e                   	pop    esi
100958c9:	5b                   	pop    ebx
100958ca:	5d                   	pop    ebp
100958cb:	c2 04 00             	ret    0x4
100958ce:	68 ec fd 1b 10       	push   0x101bfdec
100958d3:	57                   	push   edi
100958d4:	e8 c7 52 f7 ff       	call   0x1000aba0
100958d9:	83 c4 08             	add    esp,0x8
100958dc:	85 c0                	test   eax,eax
100958de:	74 2c                	je     0x1009590c
100958e0:	8b 4e 08             	mov    ecx,DWORD PTR [esi+0x8]
100958e3:	8d 93 e0 01 00 00    	lea    edx,[ebx+0x1e0]
100958e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100958f0:	8a 01                	mov    al,BYTE PTR [ecx]
100958f2:	8d 49 01             	lea    ecx,[ecx+0x1]
100958f5:	88 02                	mov    BYTE PTR [edx],al
100958f7:	8d 52 01             	lea    edx,[edx+0x1]
100958fa:	84 c0                	test   al,al
100958fc:	75 f2                	jne    0x100958f0
100958fe:	5f                   	pop    edi
100958ff:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095906:	5e                   	pop    esi
10095907:	5b                   	pop    ebx
10095908:	5d                   	pop    ebp
10095909:	c2 04 00             	ret    0x4
1009590c:	56                   	push   esi
1009590d:	8b cb                	mov    ecx,ebx
1009590f:	e8 8c 82 f7 ff       	call   0x1000dba0
10095914:	5f                   	pop    edi
10095915:	5e                   	pop    esi
10095916:	5b                   	pop    ebx
10095917:	5d                   	pop    ebp
10095918:	c2 04 00             	ret    0x4
