
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10115c30 <.text+0x114c30>:
10115c30:	57                   	push   edi
10115c31:	53                   	push   ebx
10115c32:	8b ce                	mov    ecx,esi
10115c34:	e8 e7 3d ff ff       	call   0x10109a20
10115c39:	85 c0                	test   eax,eax
10115c3b:	75 2a                	jne    0x10115c67
10115c3d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115c42:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10115c45:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115c4b:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
10115c51:	50                   	push   eax
10115c52:	57                   	push   edi
10115c53:	e8 38 29 00 00       	call   0x10118590
10115c58:	8b f8                	mov    edi,eax
10115c5a:	83 c4 08             	add    esp,0x8
10115c5d:	85 ff                	test   edi,edi
10115c5f:	75 cf                	jne    0x10115c30
10115c61:	5f                   	pop    edi
10115c62:	5e                   	pop    esi
10115c63:	33 c0                	xor    eax,eax
10115c65:	5b                   	pop    ebx
10115c66:	c3                   	ret
10115c67:	5f                   	pop    edi
10115c68:	5e                   	pop    esi
10115c69:	b8 01 00 00 00       	mov    eax,0x1
10115c6e:	5b                   	pop    ebx
10115c6f:	c3                   	ret
10115c70:	56                   	push   esi
10115c71:	53                   	push   ebx
10115c72:	8b ce                	mov    ecx,esi
10115c74:	e8 a7 3d ff ff       	call   0x10109a20
10115c79:	5f                   	pop    edi
10115c7a:	5e                   	pop    esi
10115c7b:	5b                   	pop    ebx
10115c7c:	c3                   	ret
