
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010faf0 <.text+0x10eaf0>:
1010faf0:	55                   	push   ebp
1010faf1:	8b ec                	mov    ebp,esp
1010faf3:	56                   	push   esi
1010faf4:	57                   	push   edi
1010faf5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010faf8:	8b f1                	mov    esi,ecx
1010fafa:	57                   	push   edi
1010fafb:	e8 00 85 f0 ff       	call   0x10018000
1010fb00:	85 c0                	test   eax,eax
1010fb02:	75 06                	jne    0x1010fb0a
1010fb04:	5f                   	pop    edi
1010fb05:	5e                   	pop    esi
1010fb06:	5d                   	pop    ebp
1010fb07:	c2 04 00             	ret    0x4
1010fb0a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fb0d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fb12:	6a 01                	push   0x1
1010fb14:	68 70 a5 21 10       	push   0x1021a570
1010fb19:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fb1f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fb25:	56                   	push   esi
1010fb26:	68 40 03 1e 10       	push   0x101e0340
1010fb2b:	85 d2                	test   edx,edx
1010fb2d:	74 10                	je     0x1010fb3f
1010fb2f:	03 c2                	add    eax,edx
1010fb31:	8b cf                	mov    ecx,edi
1010fb33:	50                   	push   eax
1010fb34:	e8 87 b2 00 00       	call   0x1011adc0
1010fb39:	5f                   	pop    edi
1010fb3a:	5e                   	pop    esi
1010fb3b:	5d                   	pop    ebp
1010fb3c:	c2 04 00             	ret    0x4
1010fb3f:	03 01                	add    eax,DWORD PTR [ecx]
1010fb41:	8b cf                	mov    ecx,edi
1010fb43:	50                   	push   eax
1010fb44:	e8 77 b2 00 00       	call   0x1011adc0
1010fb49:	5f                   	pop    edi
1010fb4a:	5e                   	pop    esi
1010fb4b:	5d                   	pop    ebp
1010fb4c:	c2 04 00             	ret    0x4
