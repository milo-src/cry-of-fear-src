
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d660 <.text+0x10c660>:
1010d660:	55                   	push   ebp
1010d661:	8b ec                	mov    ebp,esp
1010d663:	53                   	push   ebx
1010d664:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1010d667:	ba a0 52 1a 10       	mov    edx,0x101a52a0
1010d66c:	56                   	push   esi
1010d66d:	57                   	push   edi
1010d66e:	8b f9                	mov    edi,ecx
1010d670:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
1010d673:	8b c6                	mov    eax,esi
1010d675:	8a 08                	mov    cl,BYTE PTR [eax]
1010d677:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010d679:	75 1a                	jne    0x1010d695
1010d67b:	84 c9                	test   cl,cl
1010d67d:	74 12                	je     0x1010d691
1010d67f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d682:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010d685:	75 0e                	jne    0x1010d695
1010d687:	83 c0 02             	add    eax,0x2
1010d68a:	83 c2 02             	add    edx,0x2
1010d68d:	84 c9                	test   cl,cl
1010d68f:	75 e4                	jne    0x1010d675
1010d691:	33 c0                	xor    eax,eax
1010d693:	eb 05                	jmp    0x1010d69a
1010d695:	1b c0                	sbb    eax,eax
1010d697:	83 c8 01             	or     eax,0x1
1010d69a:	85 c0                	test   eax,eax
1010d69c:	75 20                	jne    0x1010d6be
1010d69e:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d6a1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d6a7:	83 c4 04             	add    esp,0x4
1010d6aa:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
1010d6b0:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d6b7:	5f                   	pop    edi
1010d6b8:	5e                   	pop    esi
1010d6b9:	5b                   	pop    ebx
1010d6ba:	5d                   	pop    ebp
1010d6bb:	c2 04 00             	ret    0x4
1010d6be:	b9 58 00 1e 10       	mov    ecx,0x101e0058
1010d6c3:	8b c6                	mov    eax,esi
1010d6c5:	8a 10                	mov    dl,BYTE PTR [eax]
1010d6c7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d6c9:	75 1a                	jne    0x1010d6e5
1010d6cb:	84 d2                	test   dl,dl
1010d6cd:	74 12                	je     0x1010d6e1
1010d6cf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d6d2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d6d5:	75 0e                	jne    0x1010d6e5
1010d6d7:	83 c0 02             	add    eax,0x2
1010d6da:	83 c1 02             	add    ecx,0x2
1010d6dd:	84 d2                	test   dl,dl
1010d6df:	75 e4                	jne    0x1010d6c5
1010d6e1:	33 c0                	xor    eax,eax
1010d6e3:	eb 05                	jmp    0x1010d6ea
1010d6e5:	1b c0                	sbb    eax,eax
1010d6e7:	83 c8 01             	or     eax,0x1
1010d6ea:	85 c0                	test   eax,eax
1010d6ec:	75 20                	jne    0x1010d70e
1010d6ee:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d6f1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d6f7:	83 c4 04             	add    esp,0x4
1010d6fa:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
1010d700:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d707:	5f                   	pop    edi
1010d708:	5e                   	pop    esi
1010d709:	5b                   	pop    ebx
1010d70a:	5d                   	pop    ebp
1010d70b:	c2 04 00             	ret    0x4
1010d70e:	b8 38 3f 1d 10       	mov    eax,0x101d3f38
1010d713:	8a 0e                	mov    cl,BYTE PTR [esi]
1010d715:	3a 08                	cmp    cl,BYTE PTR [eax]
1010d717:	75 1a                	jne    0x1010d733
1010d719:	84 c9                	test   cl,cl
1010d71b:	74 12                	je     0x1010d72f
1010d71d:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1010d720:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1010d723:	75 0e                	jne    0x1010d733
1010d725:	83 c6 02             	add    esi,0x2
1010d728:	83 c0 02             	add    eax,0x2
1010d72b:	84 c9                	test   cl,cl
1010d72d:	75 e4                	jne    0x1010d713
1010d72f:	33 c0                	xor    eax,eax
1010d731:	eb 05                	jmp    0x1010d738
1010d733:	1b c0                	sbb    eax,eax
1010d735:	83 c8 01             	or     eax,0x1
1010d738:	85 c0                	test   eax,eax
1010d73a:	0f 85 a7 00 00 00    	jne    0x1010d7e7
1010d740:	ff 73 08             	push   DWORD PTR [ebx+0x8]
1010d743:	e8 16 de 05 00       	call   0x1016b55e
1010d748:	83 c4 04             	add    esp,0x4
1010d74b:	83 f8 07             	cmp    eax,0x7
1010d74e:	77 7f                	ja     0x1010d7cf
1010d750:	ff 24 85 f8 d7 10 10 	jmp    DWORD PTR [eax*4+0x1010d7f8]
1010d757:	c7 87 ec 00 00 00 00 	mov    DWORD PTR [edi+0xec],0x0
1010d75e:	00 00 00 
1010d761:	5f                   	pop    edi
1010d762:	5e                   	pop    esi
1010d763:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d76a:	5b                   	pop    ebx
1010d76b:	5d                   	pop    ebp
1010d76c:	c2 04 00             	ret    0x4
1010d76f:	c7 87 ec 00 00 00 03 	mov    DWORD PTR [edi+0xec],0x3
1010d776:	00 00 00 
1010d779:	5f                   	pop    edi
1010d77a:	5e                   	pop    esi
1010d77b:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d782:	5b                   	pop    ebx
1010d783:	5d                   	pop    ebp
1010d784:	c2 04 00             	ret    0x4
1010d787:	c7 87 ec 00 00 00 04 	mov    DWORD PTR [edi+0xec],0x4
1010d78e:	00 00 00 
1010d791:	5f                   	pop    edi
1010d792:	5e                   	pop    esi
1010d793:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d79a:	5b                   	pop    ebx
1010d79b:	5d                   	pop    ebp
1010d79c:	c2 04 00             	ret    0x4
1010d79f:	c7 87 ec 00 00 00 05 	mov    DWORD PTR [edi+0xec],0x5
1010d7a6:	00 00 00 
1010d7a9:	5f                   	pop    edi
1010d7aa:	5e                   	pop    esi
1010d7ab:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d7b2:	5b                   	pop    ebx
1010d7b3:	5d                   	pop    ebp
1010d7b4:	c2 04 00             	ret    0x4
1010d7b7:	c7 87 ec 00 00 00 02 	mov    DWORD PTR [edi+0xec],0x2
1010d7be:	00 00 00 
1010d7c1:	5f                   	pop    edi
1010d7c2:	5e                   	pop    esi
1010d7c3:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d7ca:	5b                   	pop    ebx
1010d7cb:	5d                   	pop    ebp
1010d7cc:	c2 04 00             	ret    0x4
1010d7cf:	c7 87 ec 00 00 00 01 	mov    DWORD PTR [edi+0xec],0x1
1010d7d6:	00 00 00 
1010d7d9:	5f                   	pop    edi
1010d7da:	5e                   	pop    esi
1010d7db:	c7 43 0c 01 00 00 00 	mov    DWORD PTR [ebx+0xc],0x1
1010d7e2:	5b                   	pop    ebx
1010d7e3:	5d                   	pop    ebp
1010d7e4:	c2 04 00             	ret    0x4
1010d7e7:	53                   	push   ebx
1010d7e8:	8b cf                	mov    ecx,edi
1010d7ea:	e8 d1 4b ff ff       	call   0x101023c0
1010d7ef:	5f                   	pop    edi
1010d7f0:	5e                   	pop    esi
1010d7f1:	5b                   	pop    ebx
1010d7f2:	5d                   	pop    ebp
1010d7f3:	c2 04 00             	ret    0x4
