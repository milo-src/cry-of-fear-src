
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041b30 <.text+0x40b30>:
10041b30:	55                   	push   ebp
10041b31:	8b ec                	mov    ebp,esp
10041b33:	56                   	push   esi
10041b34:	57                   	push   edi
10041b35:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10041b38:	8b f1                	mov    esi,ecx
10041b3a:	57                   	push   edi
10041b3b:	e8 c0 64 fd ff       	call   0x10018000
10041b40:	85 c0                	test   eax,eax
10041b42:	75 06                	jne    0x10041b4a
10041b44:	5f                   	pop    edi
10041b45:	5e                   	pop    esi
10041b46:	5d                   	pop    ebp
10041b47:	c2 04 00             	ret    0x4
10041b4a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041b4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10041b52:	6a 01                	push   0x1
10041b54:	68 00 24 21 10       	push   0x10212400
10041b59:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10041b5f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10041b65:	56                   	push   esi
10041b66:	68 28 fb 1a 10       	push   0x101afb28
10041b6b:	85 d2                	test   edx,edx
10041b6d:	74 10                	je     0x10041b7f
10041b6f:	03 c2                	add    eax,edx
10041b71:	8b cf                	mov    ecx,edi
10041b73:	50                   	push   eax
10041b74:	e8 47 92 0d 00       	call   0x1011adc0
10041b79:	5f                   	pop    edi
10041b7a:	5e                   	pop    esi
10041b7b:	5d                   	pop    ebp
10041b7c:	c2 04 00             	ret    0x4
10041b7f:	03 01                	add    eax,DWORD PTR [ecx]
10041b81:	8b cf                	mov    ecx,edi
10041b83:	50                   	push   eax
10041b84:	e8 37 92 0d 00       	call   0x1011adc0
10041b89:	5f                   	pop    edi
10041b8a:	5e                   	pop    esi
10041b8b:	5d                   	pop    ebp
10041b8c:	c2 04 00             	ret    0x4
