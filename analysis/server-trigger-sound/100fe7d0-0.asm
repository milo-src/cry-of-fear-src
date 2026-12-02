
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe7d0 <.text+0xfd7d0>:
100fe7d0:	55                   	push   ebp
100fe7d1:	8b ec                	mov    ebp,esp
100fe7d3:	56                   	push   esi
100fe7d4:	57                   	push   edi
100fe7d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fe7d8:	8b f1                	mov    esi,ecx
100fe7da:	57                   	push   edi
100fe7db:	e8 e0 42 00 00       	call   0x10102ac0
100fe7e0:	85 c0                	test   eax,eax
100fe7e2:	75 06                	jne    0x100fe7ea
100fe7e4:	5f                   	pop    edi
100fe7e5:	5e                   	pop    esi
100fe7e6:	5d                   	pop    ebp
100fe7e7:	c2 04 00             	ret    0x4
100fe7ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100fe7ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fe7f2:	6a 02                	push   0x2
100fe7f4:	68 f8 99 21 10       	push   0x102199f8
100fe7f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100fe7ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100fe805:	56                   	push   esi
100fe806:	68 68 e9 1d 10       	push   0x101de968
100fe80b:	85 d2                	test   edx,edx
100fe80d:	74 10                	je     0x100fe81f
100fe80f:	03 c2                	add    eax,edx
100fe811:	8b cf                	mov    ecx,edi
100fe813:	50                   	push   eax
100fe814:	e8 a7 c5 01 00       	call   0x1011adc0
100fe819:	5f                   	pop    edi
100fe81a:	5e                   	pop    esi
100fe81b:	5d                   	pop    ebp
100fe81c:	c2 04 00             	ret    0x4
100fe81f:	03 01                	add    eax,DWORD PTR [ecx]
100fe821:	8b cf                	mov    ecx,edi
100fe823:	50                   	push   eax
100fe824:	e8 97 c5 01 00       	call   0x1011adc0
100fe829:	5f                   	pop    edi
100fe82a:	5e                   	pop    esi
100fe82b:	5d                   	pop    ebp
100fe82c:	c2 04 00             	ret    0x4
