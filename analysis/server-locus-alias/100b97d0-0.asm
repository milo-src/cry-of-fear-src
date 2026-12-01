
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b97d0 <.text+0xb87d0>:
100b97d0:	55                   	push   ebp
100b97d1:	8b ec                	mov    ebp,esp
100b97d3:	56                   	push   esi
100b97d4:	57                   	push   edi
100b97d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100b97d8:	8b f1                	mov    esi,ecx
100b97da:	57                   	push   edi
100b97db:	e8 e0 48 f5 ff       	call   0x1000e0c0
100b97e0:	85 c0                	test   eax,eax
100b97e2:	75 06                	jne    0x100b97ea
100b97e4:	5f                   	pop    edi
100b97e5:	5e                   	pop    esi
100b97e6:	5d                   	pop    ebp
100b97e7:	c2 04 00             	ret    0x4
100b97ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b97ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b97f2:	6a 02                	push   0x2
100b97f4:	68 18 6c 21 10       	push   0x10216c18
100b97f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100b97ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9805:	56                   	push   esi
100b9806:	68 70 2d 1d 10       	push   0x101d2d70
100b980b:	85 d2                	test   edx,edx
100b980d:	74 10                	je     0x100b981f
100b980f:	03 c2                	add    eax,edx
100b9811:	8b cf                	mov    ecx,edi
100b9813:	50                   	push   eax
100b9814:	e8 a7 15 06 00       	call   0x1011adc0
100b9819:	5f                   	pop    edi
100b981a:	5e                   	pop    esi
100b981b:	5d                   	pop    ebp
100b981c:	c2 04 00             	ret    0x4
100b981f:	03 01                	add    eax,DWORD PTR [ecx]
100b9821:	8b cf                	mov    ecx,edi
100b9823:	50                   	push   eax
100b9824:	e8 97 15 06 00       	call   0x1011adc0
100b9829:	5f                   	pop    edi
100b982a:	5e                   	pop    esi
100b982b:	5d                   	pop    ebp
100b982c:	c2 04 00             	ret    0x4
