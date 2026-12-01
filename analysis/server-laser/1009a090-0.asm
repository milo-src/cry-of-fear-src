
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009a090 <.text+0x99090>:
1009a090:	55                   	push   ebp
1009a091:	8b ec                	mov    ebp,esp
1009a093:	53                   	push   ebx
1009a094:	56                   	push   esi
1009a095:	57                   	push   edi
1009a096:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1009a099:	33 f6                	xor    esi,esi
1009a09b:	33 db                	xor    ebx,ebx
1009a09d:	56                   	push   esi
1009a09e:	e8 ed e4 07 00       	call   0x10118590
1009a0a3:	8b f8                	mov    edi,eax
1009a0a5:	83 c4 08             	add    esp,0x8
1009a0a8:	85 ff                	test   edi,edi
1009a0aa:	74 26                	je     0x1009a0d2
1009a0ac:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1009a0b0:	53                   	push   ebx
1009a0b1:	6a 00                	push   0x0
1009a0b3:	43                   	inc    ebx
1009a0b4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1009a0ba:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1009a0bd:	83 f8 01             	cmp    eax,0x1
1009a0c0:	57                   	push   edi
1009a0c1:	0f 4c f7             	cmovl  esi,edi
1009a0c4:	e8 c7 e4 07 00       	call   0x10118590
1009a0c9:	8b f8                	mov    edi,eax
1009a0cb:	83 c4 10             	add    esp,0x10
1009a0ce:	85 ff                	test   edi,edi
1009a0d0:	75 de                	jne    0x1009a0b0
1009a0d2:	5f                   	pop    edi
1009a0d3:	8b c6                	mov    eax,esi
1009a0d5:	5e                   	pop    esi
1009a0d6:	5b                   	pop    ebx
1009a0d7:	5d                   	pop    ebp
1009a0d8:	c2 04 00             	ret    0x4
