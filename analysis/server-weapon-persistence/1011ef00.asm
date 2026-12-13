
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011ef00 <.text+0x11df00>:
1011ef00:	55                   	push   ebp
1011ef01:	8b ec                	mov    ebp,esp
1011ef03:	56                   	push   esi
1011ef04:	57                   	push   edi
1011ef05:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011ef08:	8b f1                	mov    esi,ecx
1011ef0a:	57                   	push   edi
1011ef0b:	e8 d0 fe ff ff       	call   0x1011ede0
1011ef10:	85 c0                	test   eax,eax
1011ef12:	75 06                	jne    0x1011ef1a
1011ef14:	5f                   	pop    edi
1011ef15:	5e                   	pop    esi
1011ef16:	5d                   	pop    ebp
1011ef17:	c2 04 00             	ret    0x4
1011ef1a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011ef1d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011ef22:	6a 01                	push   0x1
1011ef24:	68 40 b7 21 10       	push   0x1021b740
1011ef29:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011ef2f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011ef35:	56                   	push   esi
1011ef36:	68 00 68 1e 10       	push   0x101e6800
1011ef3b:	85 d2                	test   edx,edx
1011ef3d:	74 10                	je     0x1011ef4f
1011ef3f:	03 c2                	add    eax,edx
1011ef41:	8b cf                	mov    ecx,edi
1011ef43:	50                   	push   eax
1011ef44:	e8 77 be ff ff       	call   0x1011adc0
1011ef49:	5f                   	pop    edi
1011ef4a:	5e                   	pop    esi
1011ef4b:	5d                   	pop    ebp
1011ef4c:	c2 04 00             	ret    0x4
1011ef4f:	03 01                	add    eax,DWORD PTR [ecx]
1011ef51:	8b cf                	mov    ecx,edi
1011ef53:	50                   	push   eax
1011ef54:	e8 67 be ff ff       	call   0x1011adc0
1011ef59:	5f                   	pop    edi
1011ef5a:	5e                   	pop    esi
1011ef5b:	5d                   	pop    ebp
1011ef5c:	c2 04 00             	ret    0x4
