
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad8b0 <.text+0xac8b0>:
100ad8b0:	55                   	push   ebp
100ad8b1:	8b ec                	mov    ebp,esp
100ad8b3:	56                   	push   esi
100ad8b4:	57                   	push   edi
100ad8b5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100ad8b8:	8b f1                	mov    esi,ecx
100ad8ba:	57                   	push   edi
100ad8bb:	e8 90 ff ff ff       	call   0x100ad850
100ad8c0:	85 c0                	test   eax,eax
100ad8c2:	75 06                	jne    0x100ad8ca
100ad8c4:	5f                   	pop    edi
100ad8c5:	5e                   	pop    esi
100ad8c6:	5d                   	pop    ebp
100ad8c7:	c2 04 00             	ret    0x4
100ad8ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad8cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad8d2:	6a 02                	push   0x2
100ad8d4:	68 c8 45 21 10       	push   0x102145c8
100ad8d9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100ad8df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ad8e5:	56                   	push   esi
100ad8e6:	68 08 b5 1c 10       	push   0x101cb508
100ad8eb:	85 d2                	test   edx,edx
100ad8ed:	74 10                	je     0x100ad8ff
100ad8ef:	03 c2                	add    eax,edx
100ad8f1:	8b cf                	mov    ecx,edi
100ad8f3:	50                   	push   eax
100ad8f4:	e8 c7 d4 06 00       	call   0x1011adc0
100ad8f9:	5f                   	pop    edi
100ad8fa:	5e                   	pop    esi
100ad8fb:	5d                   	pop    ebp
100ad8fc:	c2 04 00             	ret    0x4
100ad8ff:	03 01                	add    eax,DWORD PTR [ecx]
100ad901:	8b cf                	mov    ecx,edi
100ad903:	50                   	push   eax
100ad904:	e8 b7 d4 06 00       	call   0x1011adc0
100ad909:	5f                   	pop    edi
100ad90a:	5e                   	pop    esi
100ad90b:	5d                   	pop    ebp
100ad90c:	c2 04 00             	ret    0x4
