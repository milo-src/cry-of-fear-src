
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028b30 <.text+0x27b30>:
10028b30:	55                   	push   ebp
10028b31:	8b ec                	mov    ebp,esp
10028b33:	56                   	push   esi
10028b34:	57                   	push   edi
10028b35:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10028b38:	8b f1                	mov    esi,ecx
10028b3a:	57                   	push   edi
10028b3b:	e8 c0 f4 fe ff       	call   0x10018000
10028b40:	85 c0                	test   eax,eax
10028b42:	75 06                	jne    0x10028b4a
10028b44:	5f                   	pop    edi
10028b45:	5e                   	pop    esi
10028b46:	5d                   	pop    ebp
10028b47:	c2 04 00             	ret    0x4
10028b4a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028b4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028b52:	6a 03                	push   0x3
10028b54:	68 3c 20 21 10       	push   0x1021203c
10028b59:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10028b5f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10028b65:	56                   	push   esi
10028b66:	68 f0 c0 1a 10       	push   0x101ac0f0
10028b6b:	85 d2                	test   edx,edx
10028b6d:	74 10                	je     0x10028b7f
10028b6f:	03 c2                	add    eax,edx
10028b71:	8b cf                	mov    ecx,edi
10028b73:	50                   	push   eax
10028b74:	e8 47 22 0f 00       	call   0x1011adc0
10028b79:	5f                   	pop    edi
10028b7a:	5e                   	pop    esi
10028b7b:	5d                   	pop    ebp
10028b7c:	c2 04 00             	ret    0x4
10028b7f:	03 01                	add    eax,DWORD PTR [ecx]
10028b81:	8b cf                	mov    ecx,edi
10028b83:	50                   	push   eax
10028b84:	e8 37 22 0f 00       	call   0x1011adc0
10028b89:	5f                   	pop    edi
10028b8a:	5e                   	pop    esi
10028b8b:	5d                   	pop    ebp
10028b8c:	c2 04 00             	ret    0x4
