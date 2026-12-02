
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad850 <.text+0xac850>:
100ad850:	55                   	push   ebp
100ad851:	8b ec                	mov    ebp,esp
100ad853:	56                   	push   esi
100ad854:	57                   	push   edi
100ad855:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100ad858:	8b f1                	mov    esi,ecx
100ad85a:	57                   	push   edi
100ad85b:	e8 a0 a7 f6 ff       	call   0x10018000
100ad860:	85 c0                	test   eax,eax
100ad862:	75 06                	jne    0x100ad86a
100ad864:	5f                   	pop    edi
100ad865:	5e                   	pop    esi
100ad866:	5d                   	pop    ebp
100ad867:	c2 04 00             	ret    0x4
100ad86a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad86d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad872:	6a 0a                	push   0xa
100ad874:	68 28 45 21 10       	push   0x10214528
100ad879:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100ad87f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ad885:	56                   	push   esi
100ad886:	68 08 b2 1c 10       	push   0x101cb208
100ad88b:	85 d2                	test   edx,edx
100ad88d:	74 10                	je     0x100ad89f
100ad88f:	03 c2                	add    eax,edx
100ad891:	8b cf                	mov    ecx,edi
100ad893:	50                   	push   eax
100ad894:	e8 27 d5 06 00       	call   0x1011adc0
100ad899:	5f                   	pop    edi
100ad89a:	5e                   	pop    esi
100ad89b:	5d                   	pop    ebp
100ad89c:	c2 04 00             	ret    0x4
100ad89f:	03 01                	add    eax,DWORD PTR [ecx]
100ad8a1:	8b cf                	mov    ecx,edi
100ad8a3:	50                   	push   eax
100ad8a4:	e8 17 d5 06 00       	call   0x1011adc0
100ad8a9:	5f                   	pop    edi
100ad8aa:	5e                   	pop    esi
100ad8ab:	5d                   	pop    ebp
100ad8ac:	c2 04 00             	ret    0x4
