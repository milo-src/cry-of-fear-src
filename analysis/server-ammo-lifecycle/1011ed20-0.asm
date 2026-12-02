
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011ed20 <.text+0x11dd20>:
1011ed20:	55                   	push   ebp
1011ed21:	8b ec                	mov    ebp,esp
1011ed23:	56                   	push   esi
1011ed24:	57                   	push   edi
1011ed25:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011ed28:	8b f1                	mov    esi,ecx
1011ed2a:	57                   	push   edi
1011ed2b:	e8 d0 92 ef ff       	call   0x10018000
1011ed30:	85 c0                	test   eax,eax
1011ed32:	75 06                	jne    0x1011ed3a
1011ed34:	5f                   	pop    edi
1011ed35:	5e                   	pop    esi
1011ed36:	5d                   	pop    ebp
1011ed37:	c2 04 00             	ret    0x4
1011ed3a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011ed3d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011ed42:	6a 01                	push   0x1
1011ed44:	68 d8 b4 21 10       	push   0x1021b4d8
1011ed49:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011ed4f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011ed55:	56                   	push   esi
1011ed56:	68 88 66 1e 10       	push   0x101e6688
1011ed5b:	85 d2                	test   edx,edx
1011ed5d:	74 10                	je     0x1011ed6f
1011ed5f:	03 c2                	add    eax,edx
1011ed61:	8b cf                	mov    ecx,edi
1011ed63:	50                   	push   eax
1011ed64:	e8 57 c0 ff ff       	call   0x1011adc0
1011ed69:	5f                   	pop    edi
1011ed6a:	5e                   	pop    esi
1011ed6b:	5d                   	pop    ebp
1011ed6c:	c2 04 00             	ret    0x4
1011ed6f:	03 01                	add    eax,DWORD PTR [ecx]
1011ed71:	8b cf                	mov    ecx,edi
1011ed73:	50                   	push   eax
1011ed74:	e8 47 c0 ff ff       	call   0x1011adc0
1011ed79:	5f                   	pop    edi
1011ed7a:	5e                   	pop    esi
1011ed7b:	5d                   	pop    ebp
1011ed7c:	c2 04 00             	ret    0x4
