
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011a590 <.text+0x119590>:
1011a590:	55                   	push   ebp
1011a591:	8b ec                	mov    ebp,esp
1011a593:	81 ec 90 00 00 00    	sub    esp,0x90
1011a599:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1011a59e:	33 c5                	xor    eax,ebp
1011a5a0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1011a5a3:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1011a5a6:	8d 95 7c ff ff ff    	lea    edx,[ebp-0x84]
1011a5ac:	53                   	push   ebx
1011a5ad:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1011a5b0:	2b d1                	sub    edx,ecx
1011a5b2:	56                   	push   esi
1011a5b3:	57                   	push   edi
1011a5b4:	8a 01                	mov    al,BYTE PTR [ecx]
1011a5b6:	8d 49 01             	lea    ecx,[ecx+0x1]
1011a5b9:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
1011a5bd:	84 c0                	test   al,al
1011a5bf:	75 f3                	jne    0x1011a5b4
1011a5c1:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1011a5c7:	33 ff                	xor    edi,edi
1011a5c9:	8b f0                	mov    esi,eax
1011a5cb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1011a5d0:	50                   	push   eax
1011a5d1:	e8 16 50 05 00       	call   0x1016f5ec
1011a5d6:	8a 06                	mov    al,BYTE PTR [esi]
1011a5d8:	83 c4 04             	add    esp,0x4
1011a5db:	d9 1c bb             	fstp   DWORD PTR [ebx+edi*4]
1011a5de:	84 c0                	test   al,al
1011a5e0:	74 15                	je     0x1011a5f7
1011a5e2:	46                   	inc    esi
1011a5e3:	3c 20                	cmp    al,0x20
1011a5e5:	74 08                	je     0x1011a5ef
1011a5e7:	8a 06                	mov    al,BYTE PTR [esi]
1011a5e9:	84 c0                	test   al,al
1011a5eb:	75 f5                	jne    0x1011a5e2
1011a5ed:	eb 08                	jmp    0x1011a5f7
1011a5ef:	47                   	inc    edi
1011a5f0:	8b c6                	mov    eax,esi
1011a5f2:	83 ff 03             	cmp    edi,0x3
1011a5f5:	7c d9                	jl     0x1011a5d0
1011a5f7:	83 ff 02             	cmp    edi,0x2
1011a5fa:	73 28                	jae    0x1011a624
1011a5fc:	8d 57 01             	lea    edx,[edi+0x1]
1011a5ff:	b9 03 00 00 00       	mov    ecx,0x3
1011a604:	2b ca                	sub    ecx,edx
1011a606:	8d 3c 93             	lea    edi,[ebx+edx*4]
1011a609:	c1 e1 02             	shl    ecx,0x2
1011a60c:	c1 e9 02             	shr    ecx,0x2
1011a60f:	33 c0                	xor    eax,eax
1011a611:	f3 ab                	rep stos DWORD PTR es:[edi],eax
1011a613:	5f                   	pop    edi
1011a614:	5e                   	pop    esi
1011a615:	5b                   	pop    ebx
1011a616:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011a619:	33 cd                	xor    ecx,ebp
1011a61b:	e8 93 35 02 00       	call   0x1013dbb3
1011a620:	8b e5                	mov    esp,ebp
1011a622:	5d                   	pop    ebp
1011a623:	c3                   	ret
1011a624:	80 3e 2e             	cmp    BYTE PTR [esi],0x2e
1011a627:	75 7f                	jne    0x1011a6a8
1011a629:	80 7e 01 2e          	cmp    BYTE PTR [esi+0x1],0x2e
1011a62d:	75 79                	jne    0x1011a6a8
1011a62f:	83 c6 02             	add    esi,0x2
1011a632:	80 3e 20             	cmp    BYTE PTR [esi],0x20
1011a635:	75 71                	jne    0x1011a6a8
1011a637:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1011a63d:	56                   	push   esi
1011a63e:	50                   	push   eax
1011a63f:	e8 7c 00 00 00       	call   0x1011a6c0
1011a644:	f3 0f 10 85 70 ff ff 	movss  xmm0,DWORD PTR [ebp-0x90]
1011a64b:	ff 
1011a64c:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1011a652:	f3 0f 10 03          	movss  xmm0,DWORD PTR [ebx]
1011a656:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a65b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1011a661:	f3 0f 10 85 74 ff ff 	movss  xmm0,DWORD PTR [ebp-0x8c]
1011a668:	ff 
1011a669:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1011a66f:	f3 0f 10 43 04       	movss  xmm0,DWORD PTR [ebx+0x4]
1011a674:	d9 1b                	fstp   DWORD PTR [ebx]
1011a676:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a67b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1011a681:	f3 0f 10 85 78 ff ff 	movss  xmm0,DWORD PTR [ebp-0x88]
1011a688:	ff 
1011a689:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1011a68f:	f3 0f 10 43 08       	movss  xmm0,DWORD PTR [ebx+0x8]
1011a694:	d9 5b 04             	fstp   DWORD PTR [ebx+0x4]
1011a697:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1011a69c:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1011a6a2:	d9 5b 08             	fstp   DWORD PTR [ebx+0x8]
1011a6a5:	83 c4 08             	add    esp,0x8
1011a6a8:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011a6ab:	5f                   	pop    edi
1011a6ac:	5e                   	pop    esi
1011a6ad:	33 cd                	xor    ecx,ebp
1011a6af:	5b                   	pop    ebx
1011a6b0:	e8 fe 34 02 00       	call   0x1013dbb3
1011a6b5:	8b e5                	mov    esp,ebp
1011a6b7:	5d                   	pop    ebp
1011a6b8:	c3                   	ret
