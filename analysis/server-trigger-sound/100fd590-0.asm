
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd590 <.text+0xfc590>:
100fd590:	55                   	push   ebp
100fd591:	8b ec                	mov    ebp,esp
100fd593:	53                   	push   ebx
100fd594:	56                   	push   esi
100fd595:	57                   	push   edi
100fd596:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fd599:	8b d9                	mov    ebx,ecx
100fd59b:	be 3c e8 1d 10       	mov    esi,0x101de83c
100fd5a0:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100fd5a3:	8b c2                	mov    eax,edx
100fd5a5:	8a 08                	mov    cl,BYTE PTR [eax]
100fd5a7:	3a 0e                	cmp    cl,BYTE PTR [esi]
100fd5a9:	75 1a                	jne    0x100fd5c5
100fd5ab:	84 c9                	test   cl,cl
100fd5ad:	74 12                	je     0x100fd5c1
100fd5af:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100fd5b2:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
100fd5b5:	75 0e                	jne    0x100fd5c5
100fd5b7:	83 c0 02             	add    eax,0x2
100fd5ba:	83 c6 02             	add    esi,0x2
100fd5bd:	84 c9                	test   cl,cl
100fd5bf:	75 e4                	jne    0x100fd5a5
100fd5c1:	33 c0                	xor    eax,eax
100fd5c3:	eb 05                	jmp    0x100fd5ca
100fd5c5:	1b c0                	sbb    eax,eax
100fd5c7:	83 c8 01             	or     eax,0x1
100fd5ca:	85 c0                	test   eax,eax
100fd5cc:	75 1f                	jne    0x100fd5ed
100fd5ce:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd5d1:	e8 16 20 07 00       	call   0x1016f5ec
100fd5d6:	83 c4 04             	add    esp,0x4
100fd5d9:	d9 9b ec 00 00 00    	fstp   DWORD PTR [ebx+0xec]
100fd5df:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd5e6:	5f                   	pop    edi
100fd5e7:	5e                   	pop    esi
100fd5e8:	5b                   	pop    ebx
100fd5e9:	5d                   	pop    ebp
100fd5ea:	c2 04 00             	ret    0x4
100fd5ed:	b8 a0 52 1a 10       	mov    eax,0x101a52a0
100fd5f2:	8a 0a                	mov    cl,BYTE PTR [edx]
100fd5f4:	3a 08                	cmp    cl,BYTE PTR [eax]
100fd5f6:	75 1a                	jne    0x100fd612
100fd5f8:	84 c9                	test   cl,cl
100fd5fa:	74 12                	je     0x100fd60e
100fd5fc:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
100fd5ff:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100fd602:	75 0e                	jne    0x100fd612
100fd604:	83 c2 02             	add    edx,0x2
100fd607:	83 c0 02             	add    eax,0x2
100fd60a:	84 c9                	test   cl,cl
100fd60c:	75 e4                	jne    0x100fd5f2
100fd60e:	33 c0                	xor    eax,eax
100fd610:	eb 05                	jmp    0x100fd617
100fd612:	1b c0                	sbb    eax,eax
100fd614:	83 c8 01             	or     eax,0x1
100fd617:	85 c0                	test   eax,eax
100fd619:	75 20                	jne    0x100fd63b
100fd61b:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd61e:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100fd624:	83 c4 04             	add    esp,0x4
100fd627:	89 83 f0 00 00 00    	mov    DWORD PTR [ebx+0xf0],eax
100fd62d:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd634:	5f                   	pop    edi
100fd635:	5e                   	pop    esi
100fd636:	5b                   	pop    ebx
100fd637:	5d                   	pop    ebp
100fd638:	c2 04 00             	ret    0x4
100fd63b:	57                   	push   edi
100fd63c:	8b cb                	mov    ecx,ebx
100fd63e:	e8 5d 05 f1 ff       	call   0x1000dba0
100fd643:	5f                   	pop    edi
100fd644:	5e                   	pop    esi
100fd645:	5b                   	pop    ebx
100fd646:	5d                   	pop    ebp
100fd647:	c2 04 00             	ret    0x4
