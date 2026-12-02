
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100702b0 <.text+0x6f2b0>:
100702b0:	55                   	push   ebp
100702b1:	8b ec                	mov    ebp,esp
100702b3:	56                   	push   esi
100702b4:	57                   	push   edi
100702b5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100702b8:	8b f1                	mov    esi,ecx
100702ba:	57                   	push   edi
100702bb:	e8 00 1c 05 00       	call   0x100c1ec0
100702c0:	85 c0                	test   eax,eax
100702c2:	75 06                	jne    0x100702ca
100702c4:	5f                   	pop    edi
100702c5:	5e                   	pop    esi
100702c6:	5d                   	pop    ebp
100702c7:	c2 04 00             	ret    0x4
100702ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100702cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100702d2:	6a 07                	push   0x7
100702d4:	68 60 2c 21 10       	push   0x10212c60
100702d9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100702df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100702e5:	56                   	push   esi
100702e6:	68 c4 96 1b 10       	push   0x101b96c4
100702eb:	85 d2                	test   edx,edx
100702ed:	74 10                	je     0x100702ff
100702ef:	03 c2                	add    eax,edx
100702f1:	8b cf                	mov    ecx,edi
100702f3:	50                   	push   eax
100702f4:	e8 c7 aa 0a 00       	call   0x1011adc0
100702f9:	5f                   	pop    edi
100702fa:	5e                   	pop    esi
100702fb:	5d                   	pop    ebp
100702fc:	c2 04 00             	ret    0x4
100702ff:	03 01                	add    eax,DWORD PTR [ecx]
10070301:	8b cf                	mov    ecx,edi
10070303:	50                   	push   eax
10070304:	e8 b7 aa 0a 00       	call   0x1011adc0
10070309:	5f                   	pop    edi
1007030a:	5e                   	pop    esi
1007030b:	5d                   	pop    ebp
1007030c:	c2 04 00             	ret    0x4
