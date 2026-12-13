
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fe50 <.text+0x10ee50>:
1010fe50:	55                   	push   ebp
1010fe51:	8b ec                	mov    ebp,esp
1010fe53:	56                   	push   esi
1010fe54:	57                   	push   edi
1010fe55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fe58:	8b f1                	mov    esi,ecx
1010fe5a:	57                   	push   edi
1010fe5b:	e8 c0 2c ff ff       	call   0x10102b20
1010fe60:	85 c0                	test   eax,eax
1010fe62:	75 06                	jne    0x1010fe6a
1010fe64:	5f                   	pop    edi
1010fe65:	5e                   	pop    esi
1010fe66:	5d                   	pop    ebp
1010fe67:	c2 04 00             	ret    0x4
1010fe6a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fe6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fe72:	6a 03                	push   0x3
1010fe74:	68 c0 9f 21 10       	push   0x10219fc0
1010fe79:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fe7f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fe85:	56                   	push   esi
1010fe86:	68 d0 0e 1e 10       	push   0x101e0ed0
1010fe8b:	85 d2                	test   edx,edx
1010fe8d:	74 10                	je     0x1010fe9f
1010fe8f:	03 c2                	add    eax,edx
1010fe91:	8b cf                	mov    ecx,edi
1010fe93:	50                   	push   eax
1010fe94:	e8 27 af 00 00       	call   0x1011adc0
1010fe99:	5f                   	pop    edi
1010fe9a:	5e                   	pop    esi
1010fe9b:	5d                   	pop    ebp
1010fe9c:	c2 04 00             	ret    0x4
1010fe9f:	03 01                	add    eax,DWORD PTR [ecx]
1010fea1:	8b cf                	mov    ecx,edi
1010fea3:	50                   	push   eax
1010fea4:	e8 17 af 00 00       	call   0x1011adc0
1010fea9:	5f                   	pop    edi
1010feaa:	5e                   	pop    esi
1010feab:	5d                   	pop    ebp
1010feac:	c2 04 00             	ret    0x4
