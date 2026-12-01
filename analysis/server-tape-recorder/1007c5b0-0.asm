
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c5b0 <.text+0x7b5b0>:
1007c5b0:	55                   	push   ebp
1007c5b1:	8b ec                	mov    ebp,esp
1007c5b3:	53                   	push   ebx
1007c5b4:	56                   	push   esi
1007c5b5:	57                   	push   edi
1007c5b6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007c5b9:	8b d9                	mov    ebx,ecx
1007c5bb:	ba 80 c3 1b 10       	mov    edx,0x101bc380
1007c5c0:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1007c5c3:	8b c6                	mov    eax,esi
1007c5c5:	8a 08                	mov    cl,BYTE PTR [eax]
1007c5c7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1007c5c9:	75 1a                	jne    0x1007c5e5
1007c5cb:	84 c9                	test   cl,cl
1007c5cd:	74 12                	je     0x1007c5e1
1007c5cf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1007c5d2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1007c5d5:	75 0e                	jne    0x1007c5e5
1007c5d7:	83 c0 02             	add    eax,0x2
1007c5da:	83 c2 02             	add    edx,0x2
1007c5dd:	84 c9                	test   cl,cl
1007c5df:	75 e4                	jne    0x1007c5c5
1007c5e1:	33 c0                	xor    eax,eax
1007c5e3:	eb 05                	jmp    0x1007c5ea
1007c5e5:	1b c0                	sbb    eax,eax
1007c5e7:	83 c8 01             	or     eax,0x1
1007c5ea:	85 c0                	test   eax,eax
1007c5ec:	75 20                	jne    0x1007c60e
1007c5ee:	ff 77 08             	push   DWORD PTR [edi+0x8]
1007c5f1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1007c5f7:	83 c4 04             	add    esp,0x4
1007c5fa:	89 83 08 01 00 00    	mov    DWORD PTR [ebx+0x108],eax
1007c600:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1007c607:	5f                   	pop    edi
1007c608:	5e                   	pop    esi
1007c609:	5b                   	pop    ebx
1007c60a:	5d                   	pop    ebp
1007c60b:	c2 04 00             	ret    0x4
1007c60e:	b9 7c 24 1a 10       	mov    ecx,0x101a247c
1007c613:	8b c6                	mov    eax,esi
1007c615:	8a 10                	mov    dl,BYTE PTR [eax]
1007c617:	3a 11                	cmp    dl,BYTE PTR [ecx]
1007c619:	75 1a                	jne    0x1007c635
1007c61b:	84 d2                	test   dl,dl
1007c61d:	74 12                	je     0x1007c631
1007c61f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1007c622:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1007c625:	75 0e                	jne    0x1007c635
1007c627:	83 c0 02             	add    eax,0x2
1007c62a:	83 c1 02             	add    ecx,0x2
1007c62d:	84 d2                	test   dl,dl
1007c62f:	75 e4                	jne    0x1007c615
1007c631:	33 c0                	xor    eax,eax
1007c633:	eb 05                	jmp    0x1007c63a
1007c635:	1b c0                	sbb    eax,eax
1007c637:	83 c8 01             	or     eax,0x1
1007c63a:	85 c0                	test   eax,eax
1007c63c:	75 1d                	jne    0x1007c65b
1007c63e:	ff 77 08             	push   DWORD PTR [edi+0x8]
1007c641:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1007c647:	83 c4 04             	add    esp,0x4
1007c64a:	89 43 18             	mov    DWORD PTR [ebx+0x18],eax
1007c64d:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1007c654:	5f                   	pop    edi
1007c655:	5e                   	pop    esi
1007c656:	5b                   	pop    ebx
1007c657:	5d                   	pop    ebp
1007c658:	c2 04 00             	ret    0x4
1007c65b:	b9 88 24 1a 10       	mov    ecx,0x101a2488
1007c660:	8b c6                	mov    eax,esi
1007c662:	8a 10                	mov    dl,BYTE PTR [eax]
1007c664:	3a 11                	cmp    dl,BYTE PTR [ecx]
1007c666:	75 1a                	jne    0x1007c682
1007c668:	84 d2                	test   dl,dl
1007c66a:	74 12                	je     0x1007c67e
1007c66c:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1007c66f:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1007c672:	75 0e                	jne    0x1007c682
1007c674:	83 c0 02             	add    eax,0x2
1007c677:	83 c1 02             	add    ecx,0x2
1007c67a:	84 d2                	test   dl,dl
1007c67c:	75 e4                	jne    0x1007c662
1007c67e:	33 c0                	xor    eax,eax
1007c680:	eb 05                	jmp    0x1007c687
1007c682:	1b c0                	sbb    eax,eax
1007c684:	83 c8 01             	or     eax,0x1
1007c687:	85 c0                	test   eax,eax
1007c689:	75 1c                	jne    0x1007c6a7
1007c68b:	ff 77 08             	push   DWORD PTR [edi+0x8]
1007c68e:	e8 cb ee 0e 00       	call   0x1016b55e
1007c693:	83 c4 04             	add    esp,0x4
1007c696:	89 43 60             	mov    DWORD PTR [ebx+0x60],eax
1007c699:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1007c6a0:	5f                   	pop    edi
1007c6a1:	5e                   	pop    esi
1007c6a2:	5b                   	pop    ebx
1007c6a3:	5d                   	pop    ebp
1007c6a4:	c2 04 00             	ret    0x4
1007c6a7:	b8 90 24 1a 10       	mov    eax,0x101a2490
1007c6ac:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1007c6b0:	8a 0e                	mov    cl,BYTE PTR [esi]
1007c6b2:	3a 08                	cmp    cl,BYTE PTR [eax]
1007c6b4:	75 1a                	jne    0x1007c6d0
1007c6b6:	84 c9                	test   cl,cl
1007c6b8:	74 12                	je     0x1007c6cc
1007c6ba:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1007c6bd:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1007c6c0:	75 0e                	jne    0x1007c6d0
1007c6c2:	83 c6 02             	add    esi,0x2
1007c6c5:	83 c0 02             	add    eax,0x2
1007c6c8:	84 c9                	test   cl,cl
1007c6ca:	75 e4                	jne    0x1007c6b0
1007c6cc:	33 c0                	xor    eax,eax
1007c6ce:	eb 05                	jmp    0x1007c6d5
1007c6d0:	1b c0                	sbb    eax,eax
1007c6d2:	83 c8 01             	or     eax,0x1
1007c6d5:	85 c0                	test   eax,eax
1007c6d7:	75 1c                	jne    0x1007c6f5
1007c6d9:	ff 77 08             	push   DWORD PTR [edi+0x8]
1007c6dc:	e8 7d ee 0e 00       	call   0x1016b55e
1007c6e1:	83 c4 04             	add    esp,0x4
1007c6e4:	89 43 64             	mov    DWORD PTR [ebx+0x64],eax
1007c6e7:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1007c6ee:	5f                   	pop    edi
1007c6ef:	5e                   	pop    esi
1007c6f0:	5b                   	pop    ebx
1007c6f1:	5d                   	pop    ebp
1007c6f2:	c2 04 00             	ret    0x4
1007c6f5:	c7 47 0c 00 00 00 00 	mov    DWORD PTR [edi+0xc],0x0
1007c6fc:	5f                   	pop    edi
1007c6fd:	5e                   	pop    esi
1007c6fe:	5b                   	pop    ebx
1007c6ff:	5d                   	pop    ebp
1007c700:	c2 04 00             	ret    0x4
