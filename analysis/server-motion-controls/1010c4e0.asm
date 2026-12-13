
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010c4e0 <.text+0x10b4e0>:
1010c4e0:	55                   	push   ebp
1010c4e1:	8b ec                	mov    ebp,esp
1010c4e3:	53                   	push   ebx
1010c4e4:	56                   	push   esi
1010c4e5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010c4e8:	ba 78 fa 1b 10       	mov    edx,0x101bfa78
1010c4ed:	57                   	push   edi
1010c4ee:	8b f9                	mov    edi,ecx
1010c4f0:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1010c4f3:	8b c3                	mov    eax,ebx
1010c4f5:	8a 08                	mov    cl,BYTE PTR [eax]
1010c4f7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010c4f9:	75 1a                	jne    0x1010c515
1010c4fb:	84 c9                	test   cl,cl
1010c4fd:	74 12                	je     0x1010c511
1010c4ff:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010c502:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010c505:	75 0e                	jne    0x1010c515
1010c507:	83 c0 02             	add    eax,0x2
1010c50a:	83 c2 02             	add    edx,0x2
1010c50d:	84 c9                	test   cl,cl
1010c50f:	75 e4                	jne    0x1010c4f5
1010c511:	33 c0                	xor    eax,eax
1010c513:	eb 05                	jmp    0x1010c51a
1010c515:	1b c0                	sbb    eax,eax
1010c517:	83 c8 01             	or     eax,0x1
1010c51a:	85 c0                	test   eax,eax
1010c51c:	75 20                	jne    0x1010c53e
1010c51e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c521:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c527:	83 c4 04             	add    esp,0x4
1010c52a:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1010c530:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c537:	5f                   	pop    edi
1010c538:	5e                   	pop    esi
1010c539:	5b                   	pop    ebx
1010c53a:	5d                   	pop    ebp
1010c53b:	c2 04 00             	ret    0x4
1010c53e:	b9 34 fe 1d 10       	mov    ecx,0x101dfe34
1010c543:	8b c3                	mov    eax,ebx
1010c545:	8a 10                	mov    dl,BYTE PTR [eax]
1010c547:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c549:	75 1a                	jne    0x1010c565
1010c54b:	84 d2                	test   dl,dl
1010c54d:	74 12                	je     0x1010c561
1010c54f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c552:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c555:	75 0e                	jne    0x1010c565
1010c557:	83 c0 02             	add    eax,0x2
1010c55a:	83 c1 02             	add    ecx,0x2
1010c55d:	84 d2                	test   dl,dl
1010c55f:	75 e4                	jne    0x1010c545
1010c561:	33 c0                	xor    eax,eax
1010c563:	eb 05                	jmp    0x1010c56a
1010c565:	1b c0                	sbb    eax,eax
1010c567:	83 c8 01             	or     eax,0x1
1010c56a:	85 c0                	test   eax,eax
1010c56c:	75 1f                	jne    0x1010c58d
1010c56e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c571:	e8 e8 ef 05 00       	call   0x1016b55e
1010c576:	83 c4 04             	add    esp,0x4
1010c579:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
1010c57f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c586:	5f                   	pop    edi
1010c587:	5e                   	pop    esi
1010c588:	5b                   	pop    ebx
1010c589:	5d                   	pop    ebp
1010c58a:	c2 04 00             	ret    0x4
1010c58d:	b9 80 fe 1d 10       	mov    ecx,0x101dfe80
1010c592:	8b c3                	mov    eax,ebx
1010c594:	8a 10                	mov    dl,BYTE PTR [eax]
1010c596:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010c598:	75 1a                	jne    0x1010c5b4
1010c59a:	84 d2                	test   dl,dl
1010c59c:	74 12                	je     0x1010c5b0
1010c59e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010c5a1:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010c5a4:	75 0e                	jne    0x1010c5b4
1010c5a6:	83 c0 02             	add    eax,0x2
1010c5a9:	83 c1 02             	add    ecx,0x2
1010c5ac:	84 d2                	test   dl,dl
1010c5ae:	75 e4                	jne    0x1010c594
1010c5b0:	33 c0                	xor    eax,eax
1010c5b2:	eb 05                	jmp    0x1010c5b9
1010c5b4:	1b c0                	sbb    eax,eax
1010c5b6:	83 c8 01             	or     eax,0x1
1010c5b9:	85 c0                	test   eax,eax
1010c5bb:	75 20                	jne    0x1010c5dd
1010c5bd:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c5c0:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010c5c6:	83 c4 04             	add    esp,0x4
1010c5c9:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
1010c5cf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c5d6:	5f                   	pop    edi
1010c5d7:	5e                   	pop    esi
1010c5d8:	5b                   	pop    ebx
1010c5d9:	5d                   	pop    ebp
1010c5da:	c2 04 00             	ret    0x4
1010c5dd:	68 8c fe 1d 10       	push   0x101dfe8c
1010c5e2:	53                   	push   ebx
1010c5e3:	e8 b8 e5 ef ff       	call   0x1000aba0
1010c5e8:	83 c4 08             	add    esp,0x8
1010c5eb:	85 c0                	test   eax,eax
1010c5ed:	74 1f                	je     0x1010c60e
1010c5ef:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010c5f2:	e8 67 ef 05 00       	call   0x1016b55e
1010c5f7:	83 c4 04             	add    esp,0x4
1010c5fa:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
1010c600:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010c607:	5f                   	pop    edi
1010c608:	5e                   	pop    esi
1010c609:	5b                   	pop    ebx
1010c60a:	5d                   	pop    ebp
1010c60b:	c2 04 00             	ret    0x4
1010c60e:	56                   	push   esi
1010c60f:	8b cf                	mov    ecx,edi
1010c611:	e8 8a 15 f0 ff       	call   0x1000dba0
1010c616:	5f                   	pop    edi
1010c617:	5e                   	pop    esi
1010c618:	5b                   	pop    ebx
1010c619:	5d                   	pop    ebp
1010c61a:	c2 04 00             	ret    0x4
