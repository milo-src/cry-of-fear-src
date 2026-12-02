
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe6b0 <.text+0xfd6b0>:
100fe6b0:	55                   	push   ebp
100fe6b1:	8b ec                	mov    ebp,esp
100fe6b3:	56                   	push   esi
100fe6b4:	57                   	push   edi
100fe6b5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fe6b8:	8b f1                	mov    esi,ecx
100fe6ba:	57                   	push   edi
100fe6bb:	e8 40 99 f1 ff       	call   0x10018000
100fe6c0:	85 c0                	test   eax,eax
100fe6c2:	75 06                	jne    0x100fe6ca
100fe6c4:	5f                   	pop    edi
100fe6c5:	5e                   	pop    esi
100fe6c6:	5d                   	pop    ebp
100fe6c7:	c2 04 00             	ret    0x4
100fe6ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100fe6cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fe6d2:	6a 06                	push   0x6
100fe6d4:	68 78 99 21 10       	push   0x10219978
100fe6d9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100fe6df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100fe6e5:	56                   	push   esi
100fe6e6:	68 18 e6 1d 10       	push   0x101de618
100fe6eb:	85 d2                	test   edx,edx
100fe6ed:	74 10                	je     0x100fe6ff
100fe6ef:	03 c2                	add    eax,edx
100fe6f1:	8b cf                	mov    ecx,edi
100fe6f3:	50                   	push   eax
100fe6f4:	e8 c7 c6 01 00       	call   0x1011adc0
100fe6f9:	5f                   	pop    edi
100fe6fa:	5e                   	pop    esi
100fe6fb:	5d                   	pop    ebp
100fe6fc:	c2 04 00             	ret    0x4
100fe6ff:	03 01                	add    eax,DWORD PTR [ecx]
100fe701:	8b cf                	mov    ecx,edi
100fe703:	50                   	push   eax
100fe704:	e8 b7 c6 01 00       	call   0x1011adc0
100fe709:	5f                   	pop    edi
100fe70a:	5e                   	pop    esi
100fe70b:	5d                   	pop    ebp
100fe70c:	c2 04 00             	ret    0x4
