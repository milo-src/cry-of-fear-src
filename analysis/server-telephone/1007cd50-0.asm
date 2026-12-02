
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007cd50 <.text+0x7bd50>:
1007cd50:	55                   	push   ebp
1007cd51:	8b ec                	mov    ebp,esp
1007cd53:	56                   	push   esi
1007cd54:	57                   	push   edi
1007cd55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007cd58:	8b f1                	mov    esi,ecx
1007cd5a:	57                   	push   edi
1007cd5b:	e8 a0 b2 f9 ff       	call   0x10018000
1007cd60:	85 c0                	test   eax,eax
1007cd62:	75 06                	jne    0x1007cd6a
1007cd64:	5f                   	pop    edi
1007cd65:	5e                   	pop    esi
1007cd66:	5d                   	pop    ebp
1007cd67:	c2 04 00             	ret    0x4
1007cd6a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007cd6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cd72:	6a 01                	push   0x1
1007cd74:	68 50 2f 21 10       	push   0x10212f50
1007cd79:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007cd7f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007cd85:	56                   	push   esi
1007cd86:	68 68 c5 1b 10       	push   0x101bc568
1007cd8b:	85 d2                	test   edx,edx
1007cd8d:	74 10                	je     0x1007cd9f
1007cd8f:	03 c2                	add    eax,edx
1007cd91:	8b cf                	mov    ecx,edi
1007cd93:	50                   	push   eax
1007cd94:	e8 27 e0 09 00       	call   0x1011adc0
1007cd99:	5f                   	pop    edi
1007cd9a:	5e                   	pop    esi
1007cd9b:	5d                   	pop    ebp
1007cd9c:	c2 04 00             	ret    0x4
1007cd9f:	03 01                	add    eax,DWORD PTR [ecx]
1007cda1:	8b cf                	mov    ecx,edi
1007cda3:	50                   	push   eax
1007cda4:	e8 17 e0 09 00       	call   0x1011adc0
1007cda9:	5f                   	pop    edi
1007cdaa:	5e                   	pop    esi
1007cdab:	5d                   	pop    ebp
1007cdac:	c2 04 00             	ret    0x4
