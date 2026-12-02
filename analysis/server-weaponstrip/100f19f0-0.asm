
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f19f0 <.text+0xf09f0>:
100f19f0:	55                   	push   ebp
100f19f1:	8b ec                	mov    ebp,esp
100f19f3:	56                   	push   esi
100f19f4:	57                   	push   edi
100f19f5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100f19f8:	8b f1                	mov    esi,ecx
100f19fa:	57                   	push   edi
100f19fb:	e8 00 66 f2 ff       	call   0x10018000
100f1a00:	85 c0                	test   eax,eax
100f1a02:	75 06                	jne    0x100f1a0a
100f1a04:	5f                   	pop    edi
100f1a05:	5e                   	pop    esi
100f1a06:	5d                   	pop    ebp
100f1a07:	c2 04 00             	ret    0x4
100f1a0a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f1a0d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f1a12:	6a 13                	push   0x13
100f1a14:	68 e8 8c 21 10       	push   0x10218ce8
100f1a19:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100f1a1f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100f1a25:	56                   	push   esi
100f1a26:	68 f0 c0 1d 10       	push   0x101dc0f0
100f1a2b:	85 d2                	test   edx,edx
100f1a2d:	74 10                	je     0x100f1a3f
100f1a2f:	03 c2                	add    eax,edx
100f1a31:	8b cf                	mov    ecx,edi
100f1a33:	50                   	push   eax
100f1a34:	e8 87 93 02 00       	call   0x1011adc0
100f1a39:	5f                   	pop    edi
100f1a3a:	5e                   	pop    esi
100f1a3b:	5d                   	pop    ebp
100f1a3c:	c2 04 00             	ret    0x4
100f1a3f:	03 01                	add    eax,DWORD PTR [ecx]
100f1a41:	8b cf                	mov    ecx,edi
100f1a43:	50                   	push   eax
100f1a44:	e8 77 93 02 00       	call   0x1011adc0
100f1a49:	5f                   	pop    edi
100f1a4a:	5e                   	pop    esi
100f1a4b:	5d                   	pop    ebp
100f1a4c:	c2 04 00             	ret    0x4
