
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b440 <.text+0x4a440>:
1004b440:	55                   	push   ebp
1004b441:	8b ec                	mov    ebp,esp
1004b443:	53                   	push   ebx
1004b444:	56                   	push   esi
1004b445:	57                   	push   edi
1004b446:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1004b449:	8b d9                	mov    ebx,ecx
1004b44b:	ba fc 0b 1b 10       	mov    edx,0x101b0bfc
1004b450:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1004b453:	8b c6                	mov    eax,esi
1004b455:	8a 08                	mov    cl,BYTE PTR [eax]
1004b457:	3a 0a                	cmp    cl,BYTE PTR [edx]
1004b459:	75 1a                	jne    0x1004b475
1004b45b:	84 c9                	test   cl,cl
1004b45d:	74 12                	je     0x1004b471
1004b45f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1004b462:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1004b465:	75 0e                	jne    0x1004b475
1004b467:	83 c0 02             	add    eax,0x2
1004b46a:	83 c2 02             	add    edx,0x2
1004b46d:	84 c9                	test   cl,cl
1004b46f:	75 e4                	jne    0x1004b455
1004b471:	33 c0                	xor    eax,eax
1004b473:	eb 05                	jmp    0x1004b47a
1004b475:	1b c0                	sbb    eax,eax
1004b477:	83 c8 01             	or     eax,0x1
1004b47a:	85 c0                	test   eax,eax
1004b47c:	75 20                	jne    0x1004b49e
1004b47e:	ff 77 08             	push   DWORD PTR [edi+0x8]
1004b481:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b487:	83 c4 04             	add    esp,0x4
1004b48a:	89 83 80 01 00 00    	mov    DWORD PTR [ebx+0x180],eax
1004b490:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1004b497:	5f                   	pop    edi
1004b498:	5e                   	pop    esi
1004b499:	5b                   	pop    ebx
1004b49a:	5d                   	pop    ebp
1004b49b:	c2 04 00             	ret    0x4
1004b49e:	b9 7c 24 1a 10       	mov    ecx,0x101a247c
1004b4a3:	8b c6                	mov    eax,esi
1004b4a5:	8a 10                	mov    dl,BYTE PTR [eax]
1004b4a7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1004b4a9:	75 1a                	jne    0x1004b4c5
1004b4ab:	84 d2                	test   dl,dl
1004b4ad:	74 12                	je     0x1004b4c1
1004b4af:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1004b4b2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1004b4b5:	75 0e                	jne    0x1004b4c5
1004b4b7:	83 c0 02             	add    eax,0x2
1004b4ba:	83 c1 02             	add    ecx,0x2
1004b4bd:	84 d2                	test   dl,dl
1004b4bf:	75 e4                	jne    0x1004b4a5
1004b4c1:	33 c0                	xor    eax,eax
1004b4c3:	eb 05                	jmp    0x1004b4ca
1004b4c5:	1b c0                	sbb    eax,eax
1004b4c7:	83 c8 01             	or     eax,0x1
1004b4ca:	85 c0                	test   eax,eax
1004b4cc:	75 1d                	jne    0x1004b4eb
1004b4ce:	ff 77 08             	push   DWORD PTR [edi+0x8]
1004b4d1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b4d7:	83 c4 04             	add    esp,0x4
1004b4da:	89 43 18             	mov    DWORD PTR [ebx+0x18],eax
1004b4dd:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1004b4e4:	5f                   	pop    edi
1004b4e5:	5e                   	pop    esi
1004b4e6:	5b                   	pop    ebx
1004b4e7:	5d                   	pop    ebp
1004b4e8:	c2 04 00             	ret    0x4
1004b4eb:	b9 88 24 1a 10       	mov    ecx,0x101a2488
1004b4f0:	8b c6                	mov    eax,esi
1004b4f2:	8a 10                	mov    dl,BYTE PTR [eax]
1004b4f4:	3a 11                	cmp    dl,BYTE PTR [ecx]
1004b4f6:	75 1a                	jne    0x1004b512
1004b4f8:	84 d2                	test   dl,dl
1004b4fa:	74 12                	je     0x1004b50e
1004b4fc:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1004b4ff:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1004b502:	75 0e                	jne    0x1004b512
1004b504:	83 c0 02             	add    eax,0x2
1004b507:	83 c1 02             	add    ecx,0x2
1004b50a:	84 d2                	test   dl,dl
1004b50c:	75 e4                	jne    0x1004b4f2
1004b50e:	33 c0                	xor    eax,eax
1004b510:	eb 05                	jmp    0x1004b517
1004b512:	1b c0                	sbb    eax,eax
1004b514:	83 c8 01             	or     eax,0x1
1004b517:	85 c0                	test   eax,eax
1004b519:	75 1c                	jne    0x1004b537
1004b51b:	ff 77 08             	push   DWORD PTR [edi+0x8]
1004b51e:	e8 3b 00 12 00       	call   0x1016b55e
1004b523:	83 c4 04             	add    esp,0x4
1004b526:	89 43 60             	mov    DWORD PTR [ebx+0x60],eax
1004b529:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1004b530:	5f                   	pop    edi
1004b531:	5e                   	pop    esi
1004b532:	5b                   	pop    ebx
1004b533:	5d                   	pop    ebp
1004b534:	c2 04 00             	ret    0x4
1004b537:	b8 90 24 1a 10       	mov    eax,0x101a2490
1004b53c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1004b540:	8a 0e                	mov    cl,BYTE PTR [esi]
1004b542:	3a 08                	cmp    cl,BYTE PTR [eax]
1004b544:	75 1a                	jne    0x1004b560
1004b546:	84 c9                	test   cl,cl
1004b548:	74 12                	je     0x1004b55c
1004b54a:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1004b54d:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1004b550:	75 0e                	jne    0x1004b560
1004b552:	83 c6 02             	add    esi,0x2
1004b555:	83 c0 02             	add    eax,0x2
1004b558:	84 c9                	test   cl,cl
1004b55a:	75 e4                	jne    0x1004b540
1004b55c:	33 c0                	xor    eax,eax
1004b55e:	eb 05                	jmp    0x1004b565
1004b560:	1b c0                	sbb    eax,eax
1004b562:	83 c8 01             	or     eax,0x1
1004b565:	85 c0                	test   eax,eax
1004b567:	75 1c                	jne    0x1004b585
1004b569:	ff 77 08             	push   DWORD PTR [edi+0x8]
1004b56c:	e8 ed ff 11 00       	call   0x1016b55e
1004b571:	83 c4 04             	add    esp,0x4
1004b574:	89 43 64             	mov    DWORD PTR [ebx+0x64],eax
1004b577:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1004b57e:	5f                   	pop    edi
1004b57f:	5e                   	pop    esi
1004b580:	5b                   	pop    ebx
1004b581:	5d                   	pop    ebp
1004b582:	c2 04 00             	ret    0x4
1004b585:	c7 47 0c 00 00 00 00 	mov    DWORD PTR [edi+0xc],0x0
1004b58c:	5f                   	pop    edi
1004b58d:	5e                   	pop    esi
1004b58e:	5b                   	pop    ebx
1004b58f:	5d                   	pop    ebp
1004b590:	c2 04 00             	ret    0x4
