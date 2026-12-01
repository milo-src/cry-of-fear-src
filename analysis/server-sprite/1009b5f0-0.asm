
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b5f0 <.text+0x9a5f0>:
1009b5f0:	55                   	push   ebp
1009b5f1:	8b ec                	mov    ebp,esp
1009b5f3:	56                   	push   esi
1009b5f4:	57                   	push   edi
1009b5f5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b5f8:	8b f1                	mov    esi,ecx
1009b5fa:	57                   	push   edi
1009b5fb:	e8 00 ca f7 ff       	call   0x10018000
1009b600:	85 c0                	test   eax,eax
1009b602:	75 06                	jne    0x1009b60a
1009b604:	5f                   	pop    edi
1009b605:	5e                   	pop    esi
1009b606:	5d                   	pop    ebp
1009b607:	c2 04 00             	ret    0x4
1009b60a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b60d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b612:	6a 02                	push   0x2
1009b614:	68 30 43 21 10       	push   0x10214330
1009b619:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b61f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b625:	56                   	push   esi
1009b626:	68 40 11 1c 10       	push   0x101c1140
1009b62b:	85 d2                	test   edx,edx
1009b62d:	74 10                	je     0x1009b63f
1009b62f:	03 c2                	add    eax,edx
1009b631:	8b cf                	mov    ecx,edi
1009b633:	50                   	push   eax
1009b634:	e8 87 f7 07 00       	call   0x1011adc0
1009b639:	5f                   	pop    edi
1009b63a:	5e                   	pop    esi
1009b63b:	5d                   	pop    ebp
1009b63c:	c2 04 00             	ret    0x4
1009b63f:	03 01                	add    eax,DWORD PTR [ecx]
1009b641:	8b cf                	mov    ecx,edi
1009b643:	50                   	push   eax
1009b644:	e8 77 f7 07 00       	call   0x1011adc0
1009b649:	5f                   	pop    edi
1009b64a:	5e                   	pop    esi
1009b64b:	5d                   	pop    ebp
1009b64c:	c2 04 00             	ret    0x4
