
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007dc50 <.text+0x7cc50>:
1007dc50:	55                   	push   ebp
1007dc51:	8b ec                	mov    ebp,esp
1007dc53:	56                   	push   esi
1007dc54:	57                   	push   edi
1007dc55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007dc58:	8b f1                	mov    esi,ecx
1007dc5a:	57                   	push   edi
1007dc5b:	e8 60 42 04 00       	call   0x100c1ec0
1007dc60:	85 c0                	test   eax,eax
1007dc62:	75 06                	jne    0x1007dc6a
1007dc64:	5f                   	pop    edi
1007dc65:	5e                   	pop    esi
1007dc66:	5d                   	pop    ebp
1007dc67:	c2 04 00             	ret    0x4
1007dc6a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007dc6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007dc72:	6a 03                	push   0x3
1007dc74:	68 90 2f 21 10       	push   0x10212f90
1007dc79:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007dc7f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007dc85:	56                   	push   esi
1007dc86:	68 60 cb 1b 10       	push   0x101bcb60
1007dc8b:	85 d2                	test   edx,edx
1007dc8d:	74 10                	je     0x1007dc9f
1007dc8f:	03 c2                	add    eax,edx
1007dc91:	8b cf                	mov    ecx,edi
1007dc93:	50                   	push   eax
1007dc94:	e8 27 d1 09 00       	call   0x1011adc0
1007dc99:	5f                   	pop    edi
1007dc9a:	5e                   	pop    esi
1007dc9b:	5d                   	pop    ebp
1007dc9c:	c2 04 00             	ret    0x4
1007dc9f:	03 01                	add    eax,DWORD PTR [ecx]
1007dca1:	8b cf                	mov    ecx,edi
1007dca3:	50                   	push   eax
1007dca4:	e8 17 d1 09 00       	call   0x1011adc0
1007dca9:	5f                   	pop    edi
1007dcaa:	5e                   	pop    esi
1007dcab:	5d                   	pop    ebp
1007dcac:	c2 04 00             	ret    0x4
