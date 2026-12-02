
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010a4c0 <.text+0x1094c0>:
1010a4c0:	55                   	push   ebp
1010a4c1:	8b ec                	mov    ebp,esp
1010a4c3:	56                   	push   esi
1010a4c4:	8b f1                	mov    esi,ecx
1010a4c6:	57                   	push   edi
1010a4c7:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1010a4ca:	ff 8e 4c 01 00 00    	dec    DWORD PTR [esi+0x14c]
1010a4d0:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010a4d6:	e8 65 d2 f0 ff       	call   0x10017740
1010a4db:	83 be 4c 01 00 00 00 	cmp    DWORD PTR [esi+0x14c],0x0
1010a4e2:	0f 8c fe 00 00 00    	jl     0x1010a5e6
1010a4e8:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010a4ee:	e8 ad d2 f0 ff       	call   0x100177a0
1010a4f3:	ba 30 21 1a 10       	mov    edx,0x101a2130
1010a4f8:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1010a4fb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010a500:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010a506:	03 01                	add    eax,DWORD PTR [ecx]
1010a508:	8a 08                	mov    cl,BYTE PTR [eax]
1010a50a:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010a50c:	75 1a                	jne    0x1010a528
1010a50e:	84 c9                	test   cl,cl
1010a510:	74 12                	je     0x1010a524
1010a512:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010a515:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010a518:	75 0e                	jne    0x1010a528
1010a51a:	83 c0 02             	add    eax,0x2
1010a51d:	83 c2 02             	add    edx,0x2
1010a520:	84 c9                	test   cl,cl
1010a522:	75 e4                	jne    0x1010a508
1010a524:	33 c0                	xor    eax,eax
1010a526:	eb 05                	jmp    0x1010a52d
1010a528:	1b c0                	sbb    eax,eax
1010a52a:	83 c8 01             	or     eax,0x1
1010a52d:	85 c0                	test   eax,eax
1010a52f:	75 13                	jne    0x1010a544
1010a531:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010a534:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1010a53b:	75 07                	jne    0x1010a544
1010a53d:	b9 01 00 00 00       	mov    ecx,0x1
1010a542:	eb 02                	jmp    0x1010a546
1010a544:	33 c9                	xor    ecx,ecx
1010a546:	8b 86 4c 01 00 00    	mov    eax,DWORD PTR [esi+0x14c]
1010a54c:	85 c0                	test   eax,eax
1010a54e:	74 6f                	je     0x1010a5bf
1010a550:	85 c9                	test   ecx,ecx
1010a552:	0f 84 8e 00 00 00    	je     0x1010a5e6
1010a558:	83 e8 01             	sub    eax,0x1
1010a55b:	74 4c                	je     0x1010a5a9
1010a55d:	83 e8 01             	sub    eax,0x1
1010a560:	74 31                	je     0x1010a593
1010a562:	83 e8 01             	sub    eax,0x1
1010a565:	74 16                	je     0x1010a57d
1010a567:	68 e8 23 1e 10       	push   0x101e23e8
1010a56c:	6a 01                	push   0x1
1010a56e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a574:	83 c4 08             	add    esp,0x8
1010a577:	5f                   	pop    edi
1010a578:	5e                   	pop    esi
1010a579:	5d                   	pop    ebp
1010a57a:	c2 10 00             	ret    0x10
1010a57d:	68 d0 23 1e 10       	push   0x101e23d0
1010a582:	6a 01                	push   0x1
1010a584:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a58a:	83 c4 08             	add    esp,0x8
1010a58d:	5f                   	pop    edi
1010a58e:	5e                   	pop    esi
1010a58f:	5d                   	pop    ebp
1010a590:	c2 10 00             	ret    0x10
1010a593:	68 b8 23 1e 10       	push   0x101e23b8
1010a598:	6a 01                	push   0x1
1010a59a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a5a0:	83 c4 08             	add    esp,0x8
1010a5a3:	5f                   	pop    edi
1010a5a4:	5e                   	pop    esi
1010a5a5:	5d                   	pop    ebp
1010a5a6:	c2 10 00             	ret    0x10
1010a5a9:	68 a0 23 1e 10       	push   0x101e23a0
1010a5ae:	6a 01                	push   0x1
1010a5b0:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a5b6:	83 c4 08             	add    esp,0x8
1010a5b9:	5f                   	pop    edi
1010a5ba:	5e                   	pop    esi
1010a5bb:	5d                   	pop    ebp
1010a5bc:	c2 10 00             	ret    0x10
1010a5bf:	85 c9                	test   ecx,ecx
1010a5c1:	74 10                	je     0x1010a5d3
1010a5c3:	68 00 24 1e 10       	push   0x101e2400
1010a5c8:	6a 01                	push   0x1
1010a5ca:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a5d0:	83 c4 08             	add    esp,0x8
1010a5d3:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010a5d9:	e8 b2 d1 f0 ff       	call   0x10017790
1010a5de:	50                   	push   eax
1010a5df:	8b ce                	mov    ecx,esi
1010a5e1:	e8 da e5 ff ff       	call   0x10108bc0
1010a5e6:	5f                   	pop    edi
1010a5e7:	5e                   	pop    esi
1010a5e8:	5d                   	pop    ebp
1010a5e9:	c2 10 00             	ret    0x10
