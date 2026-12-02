
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100834b0 <.text+0x824b0>:
100834b0:	55                   	push   ebp
100834b1:	8b ec                	mov    ebp,esp
100834b3:	56                   	push   esi
100834b4:	57                   	push   edi
100834b5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100834b8:	8b f1                	mov    esi,ecx
100834ba:	57                   	push   edi
100834bb:	e8 40 4b f9 ff       	call   0x10018000
100834c0:	85 c0                	test   eax,eax
100834c2:	75 06                	jne    0x100834ca
100834c4:	5f                   	pop    edi
100834c5:	5e                   	pop    esi
100834c6:	5d                   	pop    ebp
100834c7:	c2 04 00             	ret    0x4
100834ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100834cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100834d2:	6a 02                	push   0x2
100834d4:	68 c0 30 21 10       	push   0x102130c0
100834d9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100834df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100834e5:	56                   	push   esi
100834e6:	68 c4 e0 1b 10       	push   0x101be0c4
100834eb:	85 d2                	test   edx,edx
100834ed:	74 10                	je     0x100834ff
100834ef:	03 c2                	add    eax,edx
100834f1:	8b cf                	mov    ecx,edi
100834f3:	50                   	push   eax
100834f4:	e8 c7 78 09 00       	call   0x1011adc0
100834f9:	5f                   	pop    edi
100834fa:	5e                   	pop    esi
100834fb:	5d                   	pop    ebp
100834fc:	c2 04 00             	ret    0x4
100834ff:	03 01                	add    eax,DWORD PTR [ecx]
10083501:	8b cf                	mov    ecx,edi
10083503:	50                   	push   eax
10083504:	e8 b7 78 09 00       	call   0x1011adc0
10083509:	5f                   	pop    edi
1008350a:	5e                   	pop    esi
1008350b:	5d                   	pop    ebp
1008350c:	c2 04 00             	ret    0x4
