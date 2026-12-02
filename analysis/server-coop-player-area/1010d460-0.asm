
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d460 <.text+0x10c460>:
1010d460:	55                   	push   ebp
1010d461:	8b ec                	mov    ebp,esp
1010d463:	53                   	push   ebx
1010d464:	56                   	push   esi
1010d465:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010d468:	ba e0 50 1e 10       	mov    edx,0x101e50e0
1010d46d:	57                   	push   edi
1010d46e:	8b f9                	mov    edi,ecx
1010d470:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1010d473:	8b c3                	mov    eax,ebx
1010d475:	8a 08                	mov    cl,BYTE PTR [eax]
1010d477:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010d479:	75 1a                	jne    0x1010d495
1010d47b:	84 c9                	test   cl,cl
1010d47d:	74 12                	je     0x1010d491
1010d47f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d482:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010d485:	75 0e                	jne    0x1010d495
1010d487:	83 c0 02             	add    eax,0x2
1010d48a:	83 c2 02             	add    edx,0x2
1010d48d:	84 c9                	test   cl,cl
1010d48f:	75 e4                	jne    0x1010d475
1010d491:	33 c0                	xor    eax,eax
1010d493:	eb 05                	jmp    0x1010d49a
1010d495:	1b c0                	sbb    eax,eax
1010d497:	83 c8 01             	or     eax,0x1
1010d49a:	85 c0                	test   eax,eax
1010d49c:	75 20                	jne    0x1010d4be
1010d49e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d4a1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d4a7:	83 c4 04             	add    esp,0x4
1010d4aa:	89 87 80 01 00 00    	mov    DWORD PTR [edi+0x180],eax
1010d4b0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d4b7:	5f                   	pop    edi
1010d4b8:	5e                   	pop    esi
1010d4b9:	5b                   	pop    ebx
1010d4ba:	5d                   	pop    ebp
1010d4bb:	c2 04 00             	ret    0x4
1010d4be:	b9 ec 50 1e 10       	mov    ecx,0x101e50ec
1010d4c3:	8b c3                	mov    eax,ebx
1010d4c5:	8a 10                	mov    dl,BYTE PTR [eax]
1010d4c7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d4c9:	75 1a                	jne    0x1010d4e5
1010d4cb:	84 d2                	test   dl,dl
1010d4cd:	74 12                	je     0x1010d4e1
1010d4cf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d4d2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d4d5:	75 0e                	jne    0x1010d4e5
1010d4d7:	83 c0 02             	add    eax,0x2
1010d4da:	83 c1 02             	add    ecx,0x2
1010d4dd:	84 d2                	test   dl,dl
1010d4df:	75 e4                	jne    0x1010d4c5
1010d4e1:	33 c0                	xor    eax,eax
1010d4e3:	eb 05                	jmp    0x1010d4ea
1010d4e5:	1b c0                	sbb    eax,eax
1010d4e7:	83 c8 01             	or     eax,0x1
1010d4ea:	85 c0                	test   eax,eax
1010d4ec:	75 20                	jne    0x1010d50e
1010d4ee:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d4f1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d4f7:	83 c4 04             	add    esp,0x4
1010d4fa:	89 87 84 01 00 00    	mov    DWORD PTR [edi+0x184],eax
1010d500:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d507:	5f                   	pop    edi
1010d508:	5e                   	pop    esi
1010d509:	5b                   	pop    ebx
1010d50a:	5d                   	pop    ebp
1010d50b:	c2 04 00             	ret    0x4
1010d50e:	b9 f8 50 1e 10       	mov    ecx,0x101e50f8
1010d513:	8b c3                	mov    eax,ebx
1010d515:	8a 10                	mov    dl,BYTE PTR [eax]
1010d517:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d519:	75 1a                	jne    0x1010d535
1010d51b:	84 d2                	test   dl,dl
1010d51d:	74 12                	je     0x1010d531
1010d51f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d522:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d525:	75 0e                	jne    0x1010d535
1010d527:	83 c0 02             	add    eax,0x2
1010d52a:	83 c1 02             	add    ecx,0x2
1010d52d:	84 d2                	test   dl,dl
1010d52f:	75 e4                	jne    0x1010d515
1010d531:	33 c0                	xor    eax,eax
1010d533:	eb 05                	jmp    0x1010d53a
1010d535:	1b c0                	sbb    eax,eax
1010d537:	83 c8 01             	or     eax,0x1
1010d53a:	85 c0                	test   eax,eax
1010d53c:	75 20                	jne    0x1010d55e
1010d53e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d541:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d547:	83 c4 04             	add    esp,0x4
1010d54a:	89 87 88 01 00 00    	mov    DWORD PTR [edi+0x188],eax
1010d550:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d557:	5f                   	pop    edi
1010d558:	5e                   	pop    esi
1010d559:	5b                   	pop    ebx
1010d55a:	5d                   	pop    ebp
1010d55b:	c2 04 00             	ret    0x4
1010d55e:	68 08 51 1e 10       	push   0x101e5108
1010d563:	53                   	push   ebx
1010d564:	e8 37 d6 ef ff       	call   0x1000aba0
1010d569:	83 c4 08             	add    esp,0x8
1010d56c:	85 c0                	test   eax,eax
1010d56e:	74 20                	je     0x1010d590
1010d570:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d573:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d579:	83 c4 04             	add    esp,0x4
1010d57c:	89 87 8c 01 00 00    	mov    DWORD PTR [edi+0x18c],eax
1010d582:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d589:	5f                   	pop    edi
1010d58a:	5e                   	pop    esi
1010d58b:	5b                   	pop    ebx
1010d58c:	5d                   	pop    ebp
1010d58d:	c2 04 00             	ret    0x4
1010d590:	56                   	push   esi
1010d591:	8b cf                	mov    ecx,edi
1010d593:	e8 28 4e ff ff       	call   0x101023c0
1010d598:	5f                   	pop    edi
1010d599:	5e                   	pop    esi
1010d59a:	5b                   	pop    ebx
1010d59b:	5d                   	pop    ebp
1010d59c:	c2 04 00             	ret    0x4
