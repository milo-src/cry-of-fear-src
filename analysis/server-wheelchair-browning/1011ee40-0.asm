
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011ee40 <.text+0x11de40>:
1011ee40:	55                   	push   ebp
1011ee41:	8b ec                	mov    ebp,esp
1011ee43:	56                   	push   esi
1011ee44:	57                   	push   edi
1011ee45:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011ee48:	8b f1                	mov    esi,ecx
1011ee4a:	57                   	push   edi
1011ee4b:	e8 90 ff ff ff       	call   0x1011ede0
1011ee50:	85 c0                	test   eax,eax
1011ee52:	75 06                	jne    0x1011ee5a
1011ee54:	5f                   	pop    edi
1011ee55:	5e                   	pop    esi
1011ee56:	5d                   	pop    ebp
1011ee57:	c2 04 00             	ret    0x4
1011ee5a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011ee5d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011ee62:	6a 03                	push   0x3
1011ee64:	68 e0 b5 21 10       	push   0x1021b5e0
1011ee69:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011ee6f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011ee75:	56                   	push   esi
1011ee76:	68 d0 67 1e 10       	push   0x101e67d0
1011ee7b:	85 d2                	test   edx,edx
1011ee7d:	74 10                	je     0x1011ee8f
1011ee7f:	03 c2                	add    eax,edx
1011ee81:	8b cf                	mov    ecx,edi
1011ee83:	50                   	push   eax
1011ee84:	e8 37 bf ff ff       	call   0x1011adc0
1011ee89:	5f                   	pop    edi
1011ee8a:	5e                   	pop    esi
1011ee8b:	5d                   	pop    ebp
1011ee8c:	c2 04 00             	ret    0x4
1011ee8f:	03 01                	add    eax,DWORD PTR [ecx]
1011ee91:	8b cf                	mov    ecx,edi
1011ee93:	50                   	push   eax
1011ee94:	e8 27 bf ff ff       	call   0x1011adc0
1011ee99:	5f                   	pop    edi
1011ee9a:	5e                   	pop    esi
1011ee9b:	5d                   	pop    ebp
1011ee9c:	c2 04 00             	ret    0x4
