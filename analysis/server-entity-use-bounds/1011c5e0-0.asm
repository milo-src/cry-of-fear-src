
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011c5e0 <.text+0x11b5e0>:
1011c5e0:	55                   	push   ebp
1011c5e1:	8b ec                	mov    ebp,esp
1011c5e3:	56                   	push   esi
1011c5e4:	57                   	push   edi
1011c5e5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011c5e8:	8b f1                	mov    esi,ecx
1011c5ea:	8b cf                	mov    ecx,edi
1011c5ec:	8b 07                	mov    eax,DWORD PTR [edi]
1011c5ee:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011c5f4:	85 c0                	test   eax,eax
1011c5f6:	0f 84 bf 01 00 00    	je     0x1011c7bb
1011c5fc:	ff 77 04             	push   DWORD PTR [edi+0x4]
1011c5ff:	e8 dc 5f ef ff       	call   0x100125e0
1011c604:	8b d0                	mov    edx,eax
1011c606:	83 c4 04             	add    esp,0x4
1011c609:	85 d2                	test   edx,edx
1011c60b:	0f 84 aa 01 00 00    	je     0x1011c7bb
1011c611:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011c614:	83 b9 54 02 00 00 01 	cmp    DWORD PTR [ecx+0x254],0x1
1011c61b:	74 1d                	je     0x1011c63a
1011c61d:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
1011c620:	8b 81 84 01 00 00    	mov    eax,DWORD PTR [ecx+0x184]
1011c626:	0b 82 b4 22 00 00    	or     eax,DWORD PTR [edx+0x22b4]
1011c62c:	0b 82 b0 22 00 00    	or     eax,DWORD PTR [edx+0x22b0]
1011c632:	a8 20                	test   al,0x20
1011c634:	0f 84 81 01 00 00    	je     0x1011c7bb
1011c63a:	8b 06                	mov    eax,DWORD PTR [esi]
1011c63c:	8b ce                	mov    ecx,esi
1011c63e:	57                   	push   edi
1011c63f:	ff 90 1c 01 00 00    	call   DWORD PTR [eax+0x11c]
1011c645:	85 c0                	test   eax,eax
1011c647:	74 71                	je     0x1011c6ba
1011c649:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1011c64f:	85 c9                	test   ecx,ecx
1011c651:	74 1e                	je     0x1011c671
1011c653:	8b 01                	mov    eax,DWORD PTR [ecx]
1011c655:	56                   	push   esi
1011c656:	ff 90 b0 00 00 00    	call   DWORD PTR [eax+0xb0]
1011c65c:	83 f8 03             	cmp    eax,0x3
1011c65f:	75 10                	jne    0x1011c671
1011c661:	8b 06                	mov    eax,DWORD PTR [esi]
1011c663:	8b ce                	mov    ecx,esi
1011c665:	ff 90 f0 00 00 00    	call   DWORD PTR [eax+0xf0]
1011c66b:	5f                   	pop    edi
1011c66c:	5e                   	pop    esi
1011c66d:	5d                   	pop    ebp
1011c66e:	c2 04 00             	ret    0x4
1011c671:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
1011c674:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1011c67b:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
1011c682:	00 00 00 
1011c685:	85 c9                	test   ecx,ecx
1011c687:	74 0a                	je     0x1011c693
1011c689:	8b 01                	mov    eax,DWORD PTR [ecx]
1011c68b:	ff 50 40             	call   DWORD PTR [eax+0x40]
1011c68e:	83 e0 02             	and    eax,0x2
1011c691:	eb 05                	jmp    0x1011c698
1011c693:	b8 02 00 00 00       	mov    eax,0x2
1011c698:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011c69e:	8b 06                	mov    eax,DWORD PTR [esi]
1011c6a0:	51                   	push   ecx
1011c6a1:	8b ce                	mov    ecx,esi
1011c6a3:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1011c6aa:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1011c6b1:	ff 50 08             	call   DWORD PTR [eax+0x8]
1011c6b4:	5f                   	pop    edi
1011c6b5:	5e                   	pop    esi
1011c6b6:	5d                   	pop    ebp
1011c6b7:	c2 04 00             	ret    0x4
1011c6ba:	83 3d 7c 64 22 10 00 	cmp    DWORD PTR ds:0x1022647c,0x0
1011c6c1:	75 0d                	jne    0x1011c6d0
1011c6c3:	83 3d 80 64 22 10 00 	cmp    DWORD PTR ds:0x10226480,0x0
1011c6ca:	0f 84 eb 00 00 00    	je     0x1011c7bb
1011c6d0:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
1011c6d3:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1011c6da:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
1011c6e1:	00 00 00 
1011c6e4:	85 c9                	test   ecx,ecx
1011c6e6:	74 0a                	je     0x1011c6f2
1011c6e8:	8b 01                	mov    eax,DWORD PTR [ecx]
1011c6ea:	ff 50 40             	call   DWORD PTR [eax+0x40]
1011c6ed:	83 e0 02             	and    eax,0x2
1011c6f0:	eb 05                	jmp    0x1011c6f7
1011c6f2:	b8 02 00 00 00       	mov    eax,0x2
1011c6f7:	53                   	push   ebx
1011c6f8:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1011c6fb:	ba b8 8a 1a 10       	mov    edx,0x101a8ab8
1011c700:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011c706:	8b bb 0c 02 00 00    	mov    edi,DWORD PTR [ebx+0x20c]
1011c70c:	8b cf                	mov    ecx,edi
1011c70e:	f7 d9                	neg    ecx
1011c710:	1b c9                	sbb    ecx,ecx
1011c712:	8d 87 80 00 00 00    	lea    eax,[edi+0x80]
1011c718:	23 c8                	and    ecx,eax
1011c71a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011c71f:	8b 09                	mov    ecx,DWORD PTR [ecx]
1011c721:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1011c727:	8a 01                	mov    al,BYTE PTR [ecx]
1011c729:	3a 02                	cmp    al,BYTE PTR [edx]
1011c72b:	75 1a                	jne    0x1011c747
1011c72d:	84 c0                	test   al,al
1011c72f:	74 12                	je     0x1011c743
1011c731:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1011c734:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1011c737:	75 0e                	jne    0x1011c747
1011c739:	83 c1 02             	add    ecx,0x2
1011c73c:	83 c2 02             	add    edx,0x2
1011c73f:	84 c0                	test   al,al
1011c741:	75 e4                	jne    0x1011c727
1011c743:	33 c0                	xor    eax,eax
1011c745:	eb 05                	jmp    0x1011c74c
1011c747:	1b c0                	sbb    eax,eax
1011c749:	83 c8 01             	or     eax,0x1
1011c74c:	85 c0                	test   eax,eax
1011c74e:	75 54                	jne    0x1011c7a4
1011c750:	83 bb 48 02 00 00 01 	cmp    DWORD PTR [ebx+0x248],0x1
1011c757:	75 4b                	jne    0x1011c7a4
1011c759:	68 c8 8a 1a 10       	push   0x101a8ac8
1011c75e:	6a 01                	push   0x1
1011c760:	57                   	push   edi
1011c761:	e8 2a 22 f0 ff       	call   0x1001e990
1011c766:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011c769:	83 c4 0c             	add    esp,0xc
1011c76c:	c7 80 60 01 00 00 00 	mov    DWORD PTR [eax+0x160],0x0
1011c773:	00 00 00 
1011c776:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011c779:	5b                   	pop    ebx
1011c77a:	5f                   	pop    edi
1011c77b:	c7 80 4c 01 00 00 05 	mov    DWORD PTR [eax+0x14c],0x5
1011c782:	00 00 00 
1011c785:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011c788:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x0
1011c78f:	00 00 00 
1011c792:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011c795:	5e                   	pop    esi
1011c796:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
1011c79d:	00 00 00 
1011c7a0:	5d                   	pop    ebp
1011c7a1:	c2 04 00             	ret    0x4
1011c7a4:	8b 06                	mov    eax,DWORD PTR [esi]
1011c7a6:	51                   	push   ecx
1011c7a7:	8b ce                	mov    ecx,esi
1011c7a9:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1011c7b0:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1011c7b7:	ff 50 08             	call   DWORD PTR [eax+0x8]
1011c7ba:	5b                   	pop    ebx
1011c7bb:	5f                   	pop    edi
1011c7bc:	5e                   	pop    esi
1011c7bd:	5d                   	pop    ebp
1011c7be:	c2 04 00             	ret    0x4
