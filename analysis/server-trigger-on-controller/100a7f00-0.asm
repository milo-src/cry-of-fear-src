
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a7f00 <.text+0xa6f00>:
100a7f00:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100a7f03:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100a7f09:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a7f0e:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a7f14:	51                   	push   ecx
100a7f15:	6a 00                	push   0x0
100a7f17:	e8 74 06 07 00       	call   0x10118590
100a7f1c:	83 c4 08             	add    esp,0x8
100a7f1f:	85 c0                	test   eax,eax
100a7f21:	0f 84 7d 00 00 00    	je     0x100a7fa4
100a7f27:	56                   	push   esi
100a7f28:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100a7f2b:	ba c4 5f 1c 10       	mov    edx,0x101c5fc4
100a7f30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a7f35:	53                   	push   ebx
100a7f36:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
100a7f3c:	03 0e                	add    ecx,DWORD PTR [esi]
100a7f3e:	8b c1                	mov    eax,ecx
100a7f40:	8a 18                	mov    bl,BYTE PTR [eax]
100a7f42:	3a 1a                	cmp    bl,BYTE PTR [edx]
100a7f44:	75 1a                	jne    0x100a7f60
100a7f46:	84 db                	test   bl,bl
100a7f48:	74 12                	je     0x100a7f5c
100a7f4a:	8a 58 01             	mov    bl,BYTE PTR [eax+0x1]
100a7f4d:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100a7f50:	75 0e                	jne    0x100a7f60
100a7f52:	83 c0 02             	add    eax,0x2
100a7f55:	83 c2 02             	add    edx,0x2
100a7f58:	84 db                	test   bl,bl
100a7f5a:	75 e4                	jne    0x100a7f40
100a7f5c:	33 c0                	xor    eax,eax
100a7f5e:	eb 05                	jmp    0x100a7f65
100a7f60:	1b c0                	sbb    eax,eax
100a7f62:	83 c8 01             	or     eax,0x1
100a7f65:	5b                   	pop    ebx
100a7f66:	85 c0                	test   eax,eax
100a7f68:	74 2f                	je     0x100a7f99
100a7f6a:	b8 d4 5f 1c 10       	mov    eax,0x101c5fd4
100a7f6f:	90                   	nop
100a7f70:	8a 11                	mov    dl,BYTE PTR [ecx]
100a7f72:	3a 10                	cmp    dl,BYTE PTR [eax]
100a7f74:	75 1a                	jne    0x100a7f90
100a7f76:	84 d2                	test   dl,dl
100a7f78:	74 12                	je     0x100a7f8c
100a7f7a:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
100a7f7d:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
100a7f80:	75 0e                	jne    0x100a7f90
100a7f82:	83 c1 02             	add    ecx,0x2
100a7f85:	83 c0 02             	add    eax,0x2
100a7f88:	84 d2                	test   dl,dl
100a7f8a:	75 e4                	jne    0x100a7f70
100a7f8c:	33 c0                	xor    eax,eax
100a7f8e:	eb 05                	jmp    0x100a7f95
100a7f90:	1b c0                	sbb    eax,eax
100a7f92:	83 c8 01             	or     eax,0x1
100a7f95:	85 c0                	test   eax,eax
100a7f97:	75 0a                	jne    0x100a7fa3
100a7f99:	c7 86 48 02 00 00 00 	mov    DWORD PTR [esi+0x248],0x0
100a7fa0:	00 00 00 
100a7fa3:	5e                   	pop    esi
100a7fa4:	c2 10 00             	ret    0x10
