
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002bf50 <.text+0x2af50>:
1002bf50:	55                   	push   ebp
1002bf51:	8b ec                	mov    ebp,esp
1002bf53:	56                   	push   esi
1002bf54:	57                   	push   edi
1002bf55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1002bf58:	8b f1                	mov    esi,ecx
1002bf5a:	57                   	push   edi
1002bf5b:	e8 40 2b fe ff       	call   0x1000eaa0
1002bf60:	85 c0                	test   eax,eax
1002bf62:	75 06                	jne    0x1002bf6a
1002bf64:	5f                   	pop    edi
1002bf65:	5e                   	pop    esi
1002bf66:	5d                   	pop    ebp
1002bf67:	c2 04 00             	ret    0x4
1002bf6a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002bf6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002bf72:	6a 04                	push   0x4
1002bf74:	68 d8 20 21 10       	push   0x102120d8
1002bf79:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1002bf7f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002bf85:	56                   	push   esi
1002bf86:	68 10 ca 1a 10       	push   0x101aca10
1002bf8b:	85 d2                	test   edx,edx
1002bf8d:	74 10                	je     0x1002bf9f
1002bf8f:	03 c2                	add    eax,edx
1002bf91:	8b cf                	mov    ecx,edi
1002bf93:	50                   	push   eax
1002bf94:	e8 27 ee 0e 00       	call   0x1011adc0
1002bf99:	5f                   	pop    edi
1002bf9a:	5e                   	pop    esi
1002bf9b:	5d                   	pop    ebp
1002bf9c:	c2 04 00             	ret    0x4
1002bf9f:	03 01                	add    eax,DWORD PTR [ecx]
1002bfa1:	8b cf                	mov    ecx,edi
1002bfa3:	50                   	push   eax
1002bfa4:	e8 17 ee 0e 00       	call   0x1011adc0
1002bfa9:	5f                   	pop    edi
1002bfaa:	5e                   	pop    esi
1002bfab:	5d                   	pop    ebp
1002bfac:	c2 04 00             	ret    0x4
