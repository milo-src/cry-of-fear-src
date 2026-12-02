
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001c4d1 <.text+0x1b4d1>:
1001c4d1:	68 e4 8c 1a 10       	push   0x101a8ce4
1001c4d6:	57                   	push   edi
1001c4d7:	e8 c4 e6 fe ff       	call   0x1000aba0
1001c4dc:	83 c4 08             	add    esp,0x8
1001c4df:	85 c0                	test   eax,eax
1001c4e1:	0f 84 4a 02 00 00    	je     0x1001c731
1001c4e7:	53                   	push   ebx
1001c4e8:	e8 f3 60 ff ff       	call   0x100125e0
1001c4ed:	8b f8                	mov    edi,eax
1001c4ef:	83 c4 04             	add    esp,0x4
1001c4f2:	89 bd 78 ff ff ff    	mov    DWORD PTR [ebp-0x88],edi
1001c4f8:	85 ff                	test   edi,edi
1001c4fa:	0f 84 40 07 00 00    	je     0x1001cc40
1001c500:	ba 01 00 00 00       	mov    edx,0x1
1001c505:	8d b7 e8 07 00 00    	lea    esi,[edi+0x7e8]
1001c50b:	89 95 74 ff ff ff    	mov    DWORD PTR [ebp-0x8c],edx
1001c511:	8b ce                	mov    ecx,esi
1001c513:	8d 59 01             	lea    ebx,[ecx+0x1]
1001c516:	8a 01                	mov    al,BYTE PTR [ecx]
1001c518:	41                   	inc    ecx
1001c519:	84 c0                	test   al,al
1001c51b:	75 f9                	jne    0x1001c516
1001c51d:	2b cb                	sub    ecx,ebx
1001c51f:	83 f9 01             	cmp    ecx,0x1
1001c522:	72 17                	jb     0x1001c53b
1001c524:	42                   	inc    edx
1001c525:	81 c6 20 01 00 00    	add    esi,0x120
1001c52b:	89 95 74 ff ff ff    	mov    DWORD PTR [ebp-0x8c],edx
1001c531:	83 fa 10             	cmp    edx,0x10
1001c534:	7e db                	jle    0x1001c511
1001c536:	e9 99 01 00 00       	jmp    0x1001c6d4
1001c53b:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1001c540:	8d 14 d2             	lea    edx,[edx+edx*8]
1001c543:	8b 9d 78 ff ff ff    	mov    ebx,DWORD PTR [ebp-0x88]
1001c549:	8d b7 c8 06 00 00    	lea    esi,[edi+0x6c8]
1001c54f:	c1 e2 05             	shl    edx,0x5
1001c552:	81 c7 88 06 00 00    	add    edi,0x688
1001c558:	03 f2                	add    esi,edx
1001c55a:	89 95 70 ff ff ff    	mov    DWORD PTR [ebp-0x90],edx
1001c560:	03 fa                	add    edi,edx
1001c562:	8d 0c 1a             	lea    ecx,[edx+ebx*1]
1001c565:	89 06                	mov    DWORD PTR [esi],eax
1001c567:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
1001c56e:	66 89 46 04          	mov    WORD PTR [esi+0x4],ax
1001c572:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1001c577:	89 07                	mov    DWORD PTR [edi],eax
1001c579:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
1001c580:	66 89 47 04          	mov    WORD PTR [edi+0x4],ax
1001c584:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1001c589:	89 81 08 07 00 00    	mov    DWORD PTR [ecx+0x708],eax
1001c58f:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
1001c596:	66 89 81 0c 07 00 00 	mov    WORD PTR [ecx+0x70c],ax
1001c59d:	8d 0c 1a             	lea    ecx,[edx+ebx*1]
1001c5a0:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1001c5a5:	81 c3 78 07 00 00    	add    ebx,0x778
1001c5ab:	89 81 38 07 00 00    	mov    DWORD PTR [ecx+0x738],eax
1001c5b1:	03 da                	add    ebx,edx
1001c5b3:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
1001c5ba:	66 89 81 3c 07 00 00 	mov    WORD PTR [ecx+0x73c],ax
1001c5c1:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
1001c5c6:	89 03                	mov    DWORD PTR [ebx],eax
1001c5c8:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
1001c5cf:	66 89 43 04          	mov    WORD PTR [ebx+0x4],ax
1001c5d3:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
1001c5d9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001c5dc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001c5e2:	6a 00                	push   0x0
1001c5e4:	ff 35 48 66 22 10    	push   DWORD PTR ds:0x10226648
1001c5ea:	6a 01                	push   0x1
1001c5ec:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1001c5f2:	ff b5 74 ff ff ff    	push   DWORD PTR [ebp-0x8c]
1001c5f8:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001c5fe:	6a 01                	push   0x1
1001c600:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001c606:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
1001c60c:	ff b0 40 20 00 00    	push   DWORD PTR [eax+0x2040]
1001c612:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1001c618:	6a 03                	push   0x3
1001c61a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001c620:	56                   	push   esi
1001c621:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c627:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
1001c62d:	8b b5 70 ff ff ff    	mov    esi,DWORD PTR [ebp-0x90]
1001c633:	05 d8 06 00 00       	add    eax,0x6d8
1001c638:	03 c6                	add    eax,esi
1001c63a:	50                   	push   eax
1001c63b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c641:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
1001c647:	05 e8 06 00 00       	add    eax,0x6e8
1001c64c:	03 c6                	add    eax,esi
1001c64e:	50                   	push   eax
1001c64f:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c655:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
1001c65b:	05 f8 06 00 00       	add    eax,0x6f8
1001c660:	03 c6                	add    eax,esi
1001c662:	50                   	push   eax
1001c663:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c669:	57                   	push   edi
1001c66a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c670:	8b bd 78 ff ff ff    	mov    edi,DWORD PTR [ebp-0x88]
1001c676:	8d 87 98 06 00 00    	lea    eax,[edi+0x698]
1001c67c:	03 c6                	add    eax,esi
1001c67e:	50                   	push   eax
1001c67f:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c685:	8d 87 a8 06 00 00    	lea    eax,[edi+0x6a8]
1001c68b:	03 c6                	add    eax,esi
1001c68d:	50                   	push   eax
1001c68e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c694:	8d 87 b8 06 00 00    	lea    eax,[edi+0x6b8]
1001c69a:	03 c6                	add    eax,esi
1001c69c:	50                   	push   eax
1001c69d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c6a3:	83 c4 40             	add    esp,0x40
1001c6a6:	8d 87 08 07 00 00    	lea    eax,[edi+0x708]
1001c6ac:	03 c6                	add    eax,esi
1001c6ae:	50                   	push   eax
1001c6af:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c6b5:	8d 87 38 07 00 00    	lea    eax,[edi+0x738]
1001c6bb:	03 c6                	add    eax,esi
1001c6bd:	50                   	push   eax
1001c6be:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c6c4:	53                   	push   ebx
1001c6c5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001c6cb:	83 c4 0c             	add    esp,0xc
1001c6ce:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1001c6d4:	81 c7 70 03 00 00    	add    edi,0x370
1001c6da:	8b cf                	mov    ecx,edi
1001c6dc:	e8 9f b0 ff ff       	call   0x10017780
1001c6e1:	85 c0                	test   eax,eax
1001c6e3:	0f 84 57 05 00 00    	je     0x1001cc40
1001c6e9:	8b cf                	mov    ecx,edi
1001c6eb:	e8 b0 b0 ff ff       	call   0x100177a0
1001c6f0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001c6f3:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
1001c6fa:	00 
1001c6fb:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1001c702:	9f                   	lahf
1001c703:	f6 c4 44             	test   ah,0x44
1001c706:	0f 8b 34 05 00 00    	jnp    0x1001cc40
1001c70c:	8b cf                	mov    ecx,edi
1001c70e:	e8 8d b0 ff ff       	call   0x100177a0
1001c713:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001c716:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x3f800000
1001c71d:	00 80 3f 
1001c720:	5f                   	pop    edi
1001c721:	5e                   	pop    esi
1001c722:	5b                   	pop    ebx
1001c723:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001c726:	33 cd                	xor    ecx,ebp
1001c728:	e8 86 14 12 00       	call   0x1013dbb3
1001c72d:	8b e5                	mov    esp,ebp
1001c72f:	5d                   	pop    ebp
1001c730:	c3                   	ret
