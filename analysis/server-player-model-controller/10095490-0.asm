
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10095490 <.text+0x94490>:
10095490:	55                   	push   ebp
10095491:	8b ec                	mov    ebp,esp
10095493:	53                   	push   ebx
10095494:	56                   	push   esi
10095495:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10095498:	ba 84 a6 1c 10       	mov    edx,0x101ca684
1009549d:	57                   	push   edi
1009549e:	8b f9                	mov    edi,ecx
100954a0:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
100954a3:	8b c3                	mov    eax,ebx
100954a5:	8a 08                	mov    cl,BYTE PTR [eax]
100954a7:	3a 0a                	cmp    cl,BYTE PTR [edx]
100954a9:	75 1a                	jne    0x100954c5
100954ab:	84 c9                	test   cl,cl
100954ad:	74 12                	je     0x100954c1
100954af:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100954b2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100954b5:	75 0e                	jne    0x100954c5
100954b7:	83 c0 02             	add    eax,0x2
100954ba:	83 c2 02             	add    edx,0x2
100954bd:	84 c9                	test   cl,cl
100954bf:	75 e4                	jne    0x100954a5
100954c1:	33 c0                	xor    eax,eax
100954c3:	eb 05                	jmp    0x100954ca
100954c5:	1b c0                	sbb    eax,eax
100954c7:	83 c8 01             	or     eax,0x1
100954ca:	85 c0                	test   eax,eax
100954cc:	75 20                	jne    0x100954ee
100954ce:	ff 76 08             	push   DWORD PTR [esi+0x8]
100954d1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100954d7:	83 c4 04             	add    esp,0x4
100954da:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
100954e0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100954e7:	5f                   	pop    edi
100954e8:	5e                   	pop    esi
100954e9:	5b                   	pop    ebx
100954ea:	5d                   	pop    ebp
100954eb:	c2 04 00             	ret    0x4
100954ee:	b9 8c a6 1c 10       	mov    ecx,0x101ca68c
100954f3:	8b c3                	mov    eax,ebx
100954f5:	8a 10                	mov    dl,BYTE PTR [eax]
100954f7:	3a 11                	cmp    dl,BYTE PTR [ecx]
100954f9:	75 1a                	jne    0x10095515
100954fb:	84 d2                	test   dl,dl
100954fd:	74 12                	je     0x10095511
100954ff:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10095502:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10095505:	75 0e                	jne    0x10095515
10095507:	83 c0 02             	add    eax,0x2
1009550a:	83 c1 02             	add    ecx,0x2
1009550d:	84 d2                	test   dl,dl
1009550f:	75 e4                	jne    0x100954f5
10095511:	33 c0                	xor    eax,eax
10095513:	eb 05                	jmp    0x1009551a
10095515:	1b c0                	sbb    eax,eax
10095517:	83 c8 01             	or     eax,0x1
1009551a:	85 c0                	test   eax,eax
1009551c:	75 20                	jne    0x1009553e
1009551e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10095521:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095527:	83 c4 04             	add    esp,0x4
1009552a:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
10095530:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095537:	5f                   	pop    edi
10095538:	5e                   	pop    esi
10095539:	5b                   	pop    ebx
1009553a:	5d                   	pop    ebp
1009553b:	c2 04 00             	ret    0x4
1009553e:	b9 94 a6 1c 10       	mov    ecx,0x101ca694
10095543:	8b c3                	mov    eax,ebx
10095545:	8a 10                	mov    dl,BYTE PTR [eax]
10095547:	3a 11                	cmp    dl,BYTE PTR [ecx]
10095549:	75 1a                	jne    0x10095565
1009554b:	84 d2                	test   dl,dl
1009554d:	74 12                	je     0x10095561
1009554f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10095552:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10095555:	75 0e                	jne    0x10095565
10095557:	83 c0 02             	add    eax,0x2
1009555a:	83 c1 02             	add    ecx,0x2
1009555d:	84 d2                	test   dl,dl
1009555f:	75 e4                	jne    0x10095545
10095561:	33 c0                	xor    eax,eax
10095563:	eb 05                	jmp    0x1009556a
10095565:	1b c0                	sbb    eax,eax
10095567:	83 c8 01             	or     eax,0x1
1009556a:	85 c0                	test   eax,eax
1009556c:	75 20                	jne    0x1009558e
1009556e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10095571:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095577:	83 c4 04             	add    esp,0x4
1009557a:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
10095580:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10095587:	5f                   	pop    edi
10095588:	5e                   	pop    esi
10095589:	5b                   	pop    ebx
1009558a:	5d                   	pop    ebp
1009558b:	c2 04 00             	ret    0x4
1009558e:	68 9c a6 1c 10       	push   0x101ca69c
10095593:	53                   	push   ebx
10095594:	e8 07 56 f7 ff       	call   0x1000aba0
10095599:	83 c4 08             	add    esp,0x8
1009559c:	85 c0                	test   eax,eax
1009559e:	74 20                	je     0x100955c0
100955a0:	ff 76 08             	push   DWORD PTR [esi+0x8]
100955a3:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100955a9:	83 c4 04             	add    esp,0x4
100955ac:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
100955b2:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100955b9:	5f                   	pop    edi
100955ba:	5e                   	pop    esi
100955bb:	5b                   	pop    ebx
100955bc:	5d                   	pop    ebp
100955bd:	c2 04 00             	ret    0x4
100955c0:	68 a4 a6 1c 10       	push   0x101ca6a4
100955c5:	53                   	push   ebx
100955c6:	e8 d5 55 f7 ff       	call   0x1000aba0
100955cb:	83 c4 08             	add    esp,0x8
100955ce:	85 c0                	test   eax,eax
100955d0:	74 20                	je     0x100955f2
100955d2:	ff 76 08             	push   DWORD PTR [esi+0x8]
100955d5:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100955db:	83 c4 04             	add    esp,0x4
100955de:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
100955e4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100955eb:	5f                   	pop    edi
100955ec:	5e                   	pop    esi
100955ed:	5b                   	pop    ebx
100955ee:	5d                   	pop    ebp
100955ef:	c2 04 00             	ret    0x4
100955f2:	68 ac a6 1c 10       	push   0x101ca6ac
100955f7:	53                   	push   ebx
100955f8:	e8 a3 55 f7 ff       	call   0x1000aba0
100955fd:	83 c4 08             	add    esp,0x8
10095600:	85 c0                	test   eax,eax
10095602:	74 20                	je     0x10095624
10095604:	ff 76 08             	push   DWORD PTR [esi+0x8]
10095607:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1009560d:	83 c4 04             	add    esp,0x4
10095610:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
10095616:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009561d:	5f                   	pop    edi
1009561e:	5e                   	pop    esi
1009561f:	5b                   	pop    ebx
10095620:	5d                   	pop    ebp
10095621:	c2 04 00             	ret    0x4
10095624:	68 b4 a6 1c 10       	push   0x101ca6b4
10095629:	53                   	push   ebx
1009562a:	e8 71 55 f7 ff       	call   0x1000aba0
1009562f:	83 c4 08             	add    esp,0x8
10095632:	85 c0                	test   eax,eax
10095634:	74 20                	je     0x10095656
10095636:	ff 76 08             	push   DWORD PTR [esi+0x8]
10095639:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1009563f:	83 c4 04             	add    esp,0x4
10095642:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
10095648:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1009564f:	5f                   	pop    edi
10095650:	5e                   	pop    esi
10095651:	5b                   	pop    ebx
10095652:	5d                   	pop    ebp
10095653:	c2 04 00             	ret    0x4
10095656:	56                   	push   esi
10095657:	8b cf                	mov    ecx,edi
10095659:	e8 42 85 f7 ff       	call   0x1000dba0
1009565e:	5f                   	pop    edi
1009565f:	5e                   	pop    esi
10095660:	5b                   	pop    ebx
10095661:	5d                   	pop    ebp
10095662:	c2 04 00             	ret    0x4
