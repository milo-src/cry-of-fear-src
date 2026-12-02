
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd470 <.text+0xfc470>:
100fd470:	55                   	push   ebp
100fd471:	8b ec                	mov    ebp,esp
100fd473:	53                   	push   ebx
100fd474:	56                   	push   esi
100fd475:	57                   	push   edi
100fd476:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fd479:	8b d9                	mov    ebx,ecx
100fd47b:	be b0 19 1c 10       	mov    esi,0x101c19b0
100fd480:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100fd483:	8b c2                	mov    eax,edx
100fd485:	8a 08                	mov    cl,BYTE PTR [eax]
100fd487:	3a 0e                	cmp    cl,BYTE PTR [esi]
100fd489:	75 1a                	jne    0x100fd4a5
100fd48b:	84 c9                	test   cl,cl
100fd48d:	74 12                	je     0x100fd4a1
100fd48f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100fd492:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
100fd495:	75 0e                	jne    0x100fd4a5
100fd497:	83 c0 02             	add    eax,0x2
100fd49a:	83 c6 02             	add    esi,0x2
100fd49d:	84 c9                	test   cl,cl
100fd49f:	75 e4                	jne    0x100fd485
100fd4a1:	33 c0                	xor    eax,eax
100fd4a3:	eb 05                	jmp    0x100fd4aa
100fd4a5:	1b c0                	sbb    eax,eax
100fd4a7:	83 c8 01             	or     eax,0x1
100fd4aa:	85 c0                	test   eax,eax
100fd4ac:	75 1b                	jne    0x100fd4c9
100fd4ae:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd4b1:	e8 36 21 07 00       	call   0x1016f5ec
100fd4b6:	d9 9b dc 00 00 00    	fstp   DWORD PTR [ebx+0xdc]
100fd4bc:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100fd4bf:	83 c4 04             	add    esp,0x4
100fd4c2:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd4c9:	b8 3c e8 1d 10       	mov    eax,0x101de83c
100fd4ce:	66 90                	xchg   ax,ax
100fd4d0:	8a 0a                	mov    cl,BYTE PTR [edx]
100fd4d2:	3a 08                	cmp    cl,BYTE PTR [eax]
100fd4d4:	75 1a                	jne    0x100fd4f0
100fd4d6:	84 c9                	test   cl,cl
100fd4d8:	74 12                	je     0x100fd4ec
100fd4da:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
100fd4dd:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
100fd4e0:	75 0e                	jne    0x100fd4f0
100fd4e2:	83 c2 02             	add    edx,0x2
100fd4e5:	83 c0 02             	add    eax,0x2
100fd4e8:	84 c9                	test   cl,cl
100fd4ea:	75 e4                	jne    0x100fd4d0
100fd4ec:	33 c0                	xor    eax,eax
100fd4ee:	eb 05                	jmp    0x100fd4f5
100fd4f0:	1b c0                	sbb    eax,eax
100fd4f2:	83 c8 01             	or     eax,0x1
100fd4f5:	85 c0                	test   eax,eax
100fd4f7:	75 18                	jne    0x100fd511
100fd4f9:	ff 77 08             	push   DWORD PTR [edi+0x8]
100fd4fc:	e8 eb 20 07 00       	call   0x1016f5ec
100fd501:	d9 9b e0 00 00 00    	fstp   DWORD PTR [ebx+0xe0]
100fd507:	83 c4 04             	add    esp,0x4
100fd50a:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100fd511:	5f                   	pop    edi
100fd512:	5e                   	pop    esi
100fd513:	5b                   	pop    ebx
100fd514:	5d                   	pop    ebp
100fd515:	c2 04 00             	ret    0x4
