
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d5a0 <.text+0x10c5a0>:
1010d5a0:	55                   	push   ebp
1010d5a1:	8b ec                	mov    ebp,esp
1010d5a3:	53                   	push   ebx
1010d5a4:	56                   	push   esi
1010d5a5:	57                   	push   edi
1010d5a6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010d5a9:	8b d9                	mov    ebx,ecx
1010d5ab:	be 18 fe 1d 10       	mov    esi,0x101dfe18
1010d5b0:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1010d5b3:	8b c2                	mov    eax,edx
1010d5b5:	8a 08                	mov    cl,BYTE PTR [eax]
1010d5b7:	3a 0e                	cmp    cl,BYTE PTR [esi]
1010d5b9:	75 1a                	jne    0x1010d5d5
1010d5bb:	84 c9                	test   cl,cl
1010d5bd:	74 12                	je     0x1010d5d1
1010d5bf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d5c2:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
1010d5c5:	75 0e                	jne    0x1010d5d5
1010d5c7:	83 c0 02             	add    eax,0x2
1010d5ca:	83 c6 02             	add    esi,0x2
1010d5cd:	84 c9                	test   cl,cl
1010d5cf:	75 e4                	jne    0x1010d5b5
1010d5d1:	33 c0                	xor    eax,eax
1010d5d3:	eb 05                	jmp    0x1010d5da
1010d5d5:	1b c0                	sbb    eax,eax
1010d5d7:	83 c8 01             	or     eax,0x1
1010d5da:	85 c0                	test   eax,eax
1010d5dc:	75 20                	jne    0x1010d5fe
1010d5de:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010d5e1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d5e7:	83 c4 04             	add    esp,0x4
1010d5ea:	89 83 84 01 00 00    	mov    DWORD PTR [ebx+0x184],eax
1010d5f0:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010d5f7:	5f                   	pop    edi
1010d5f8:	5e                   	pop    esi
1010d5f9:	5b                   	pop    ebx
1010d5fa:	5d                   	pop    ebp
1010d5fb:	c2 04 00             	ret    0x4
1010d5fe:	b8 08 fe 1d 10       	mov    eax,0x101dfe08
1010d603:	8a 0a                	mov    cl,BYTE PTR [edx]
1010d605:	3a 08                	cmp    cl,BYTE PTR [eax]
1010d607:	75 1a                	jne    0x1010d623
1010d609:	84 c9                	test   cl,cl
1010d60b:	74 12                	je     0x1010d61f
1010d60d:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
1010d610:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1010d613:	75 0e                	jne    0x1010d623
1010d615:	83 c2 02             	add    edx,0x2
1010d618:	83 c0 02             	add    eax,0x2
1010d61b:	84 c9                	test   cl,cl
1010d61d:	75 e4                	jne    0x1010d603
1010d61f:	33 c0                	xor    eax,eax
1010d621:	eb 05                	jmp    0x1010d628
1010d623:	1b c0                	sbb    eax,eax
1010d625:	83 c8 01             	or     eax,0x1
1010d628:	85 c0                	test   eax,eax
1010d62a:	75 20                	jne    0x1010d64c
1010d62c:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010d62f:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d635:	83 c4 04             	add    esp,0x4
1010d638:	89 83 80 01 00 00    	mov    DWORD PTR [ebx+0x180],eax
1010d63e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010d645:	5f                   	pop    edi
1010d646:	5e                   	pop    esi
1010d647:	5b                   	pop    ebx
1010d648:	5d                   	pop    ebp
1010d649:	c2 04 00             	ret    0x4
1010d64c:	57                   	push   edi
1010d64d:	8b cb                	mov    ecx,ebx
1010d64f:	e8 2c 4e ff ff       	call   0x10102480
1010d654:	5f                   	pop    edi
1010d655:	5e                   	pop    esi
1010d656:	5b                   	pop    ebx
1010d657:	5d                   	pop    ebp
1010d658:	c2 04 00             	ret    0x4
