
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad0b0 <.text+0xac0b0>:
100ad0b0:	55                   	push   ebp
100ad0b1:	8b ec                	mov    ebp,esp
100ad0b3:	51                   	push   ecx
100ad0b4:	53                   	push   ebx
100ad0b5:	56                   	push   esi
100ad0b6:	57                   	push   edi
100ad0b7:	8d 45 fc             	lea    eax,[ebp-0x4]
100ad0ba:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100ad0c1:	50                   	push   eax
100ad0c2:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100ad0c5:	e8 46 ff ff ff       	call   0x100ad010
100ad0ca:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
100ad0cd:	83 c4 08             	add    esp,0x8
100ad0d0:	33 f6                	xor    esi,esi
100ad0d2:	8b d8                	mov    ebx,eax
100ad0d4:	85 ff                	test   edi,edi
100ad0d6:	7e 10                	jle    0x100ad0e8
100ad0d8:	ff 34 b3             	push   DWORD PTR [ebx+esi*4]
100ad0db:	e8 50 99 06 00       	call   0x10116a30
100ad0e0:	46                   	inc    esi
100ad0e1:	83 c4 04             	add    esp,0x4
100ad0e4:	3b f7                	cmp    esi,edi
100ad0e6:	7c f0                	jl     0x100ad0d8
100ad0e8:	5f                   	pop    edi
100ad0e9:	5e                   	pop    esi
100ad0ea:	5b                   	pop    ebx
100ad0eb:	8b e5                	mov    esp,ebp
100ad0ed:	5d                   	pop    ebp
100ad0ee:	c3                   	ret
