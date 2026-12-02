
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010b68d <.text+0x10a68d>:
1010b68d:	8b ff                	mov    edi,edi
1010b68f:	55                   	push   ebp
1010b690:	8b ec                	mov    ebp,esp
1010b692:	51                   	push   ecx
1010b693:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1010b696:	53                   	push   ebx
1010b697:	56                   	push   esi
1010b698:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b69b:	2b c6                	sub    eax,esi
1010b69d:	83 c0 03             	add    eax,0x3
1010b6a0:	57                   	push   edi
1010b6a1:	33 ff                	xor    edi,edi
1010b6a3:	c1 e8 02             	shr    eax,0x2
1010b6a6:	39 75 0c             	cmp    DWORD PTR [ebp+0xc],esi
1010b6a9:	1b db                	sbb    ebx,ebx
1010b6ab:	f7 d3                	not    ebx
1010b6ad:	23 d8                	and    ebx,eax
1010b6af:	74 1c                	je     0x1010b6cd
1010b6b1:	8b 06                	mov    eax,DWORD PTR [esi]
1010b6b3:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010b6b6:	85 c0                	test   eax,eax
1010b6b8:	74 0b                	je     0x1010b6c5
1010b6ba:	8b c8                	mov    ecx,eax
1010b6bc:	ff 15 e8 ab 13 10    	call   DWORD PTR ds:0x1013abe8
1010b6c2:	ff 55 fc             	call   DWORD PTR [ebp-0x4]
1010b6c5:	83 c6 04             	add    esi,0x4
1010b6c8:	47                   	inc    edi
1010b6c9:	3b fb                	cmp    edi,ebx
1010b6cb:	75 e4                	jne    0x1010b6b1
1010b6cd:	5f                   	pop    edi
1010b6ce:	5e                   	pop    esi
1010b6cf:	5b                   	pop    ebx
1010b6d0:	c9                   	leave
1010b6d1:	c3                   	ret
