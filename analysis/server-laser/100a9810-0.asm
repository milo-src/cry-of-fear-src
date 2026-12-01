
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a9810 <.text+0xa8810>:
100a9810:	55                   	push   ebp
100a9811:	8b ec                	mov    ebp,esp
100a9813:	53                   	push   ebx
100a9814:	56                   	push   esi
100a9815:	8b f1                	mov    esi,ecx
100a9817:	8b 06                	mov    eax,DWORD PTR [esi]
100a9819:	ff 50 5c             	call   DWORD PTR [eax+0x5c]
100a981c:	33 db                	xor    ebx,ebx
100a981e:	8b ce                	mov    ecx,esi
100a9820:	83 f8 02             	cmp    eax,0x2
100a9823:	0f 94 c3             	sete   bl
100a9826:	53                   	push   ebx
100a9827:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a982a:	e8 71 eb f6 ff       	call   0x100183a0
100a982f:	85 c0                	test   eax,eax
100a9831:	74 16                	je     0x100a9849
100a9833:	8b ce                	mov    ecx,esi
100a9835:	85 db                	test   ebx,ebx
100a9837:	74 0b                	je     0x100a9844
100a9839:	e8 72 80 ff ff       	call   0x100a18b0
100a983e:	5e                   	pop    esi
100a983f:	5b                   	pop    ebx
100a9840:	5d                   	pop    ebp
100a9841:	c2 10 00             	ret    0x10
100a9844:	e8 37 82 ff ff       	call   0x100a1a80
100a9849:	5e                   	pop    esi
100a984a:	5b                   	pop    ebx
100a984b:	5d                   	pop    ebp
100a984c:	c2 10 00             	ret    0x10
