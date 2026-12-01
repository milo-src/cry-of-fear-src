
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100751b0 <.text+0x741b0>:
100751b0:	55                   	push   ebp
100751b1:	8b ec                	mov    ebp,esp
100751b3:	56                   	push   esi
100751b4:	57                   	push   edi
100751b5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100751b8:	8b f1                	mov    esi,ecx
100751ba:	57                   	push   edi
100751bb:	e8 e0 98 f9 ff       	call   0x1000eaa0
100751c0:	85 c0                	test   eax,eax
100751c2:	75 06                	jne    0x100751ca
100751c4:	5f                   	pop    edi
100751c5:	5e                   	pop    esi
100751c6:	5d                   	pop    ebp
100751c7:	c2 04 00             	ret    0x4
100751ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100751cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100751d2:	6a 01                	push   0x1
100751d4:	68 90 2d 21 10       	push   0x10212d90
100751d9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100751df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100751e5:	56                   	push   esi
100751e6:	68 b0 a9 1b 10       	push   0x101ba9b0
100751eb:	85 d2                	test   edx,edx
100751ed:	74 10                	je     0x100751ff
100751ef:	03 c2                	add    eax,edx
100751f1:	8b cf                	mov    ecx,edi
100751f3:	50                   	push   eax
100751f4:	e8 c7 5b 0a 00       	call   0x1011adc0
100751f9:	5f                   	pop    edi
100751fa:	5e                   	pop    esi
100751fb:	5d                   	pop    ebp
100751fc:	c2 04 00             	ret    0x4
100751ff:	03 01                	add    eax,DWORD PTR [ecx]
10075201:	8b cf                	mov    ecx,edi
10075203:	50                   	push   eax
10075204:	e8 b7 5b 0a 00       	call   0x1011adc0
10075209:	5f                   	pop    edi
1007520a:	5e                   	pop    esi
1007520b:	5d                   	pop    ebp
1007520c:	c2 04 00             	ret    0x4
