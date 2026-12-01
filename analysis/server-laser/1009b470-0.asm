
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b470 <.text+0x9a470>:
1009b470:	55                   	push   ebp
1009b471:	8b ec                	mov    ebp,esp
1009b473:	56                   	push   esi
1009b474:	57                   	push   edi
1009b475:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b478:	8b f1                	mov    esi,ecx
1009b47a:	57                   	push   edi
1009b47b:	e8 80 cb f7 ff       	call   0x10018000
1009b480:	85 c0                	test   eax,eax
1009b482:	75 06                	jne    0x1009b48a
1009b484:	5f                   	pop    edi
1009b485:	5e                   	pop    esi
1009b486:	5d                   	pop    ebp
1009b487:	c2 04 00             	ret    0x4
1009b48a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b48d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b492:	6a 08                	push   0x8
1009b494:	68 50 43 21 10       	push   0x10214350
1009b499:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b49f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b4a5:	56                   	push   esi
1009b4a6:	68 28 0f 1c 10       	push   0x101c0f28
1009b4ab:	85 d2                	test   edx,edx
1009b4ad:	74 10                	je     0x1009b4bf
1009b4af:	03 c2                	add    eax,edx
1009b4b1:	8b cf                	mov    ecx,edi
1009b4b3:	50                   	push   eax
1009b4b4:	e8 07 f9 07 00       	call   0x1011adc0
1009b4b9:	5f                   	pop    edi
1009b4ba:	5e                   	pop    esi
1009b4bb:	5d                   	pop    ebp
1009b4bc:	c2 04 00             	ret    0x4
1009b4bf:	03 01                	add    eax,DWORD PTR [ecx]
1009b4c1:	8b cf                	mov    ecx,edi
1009b4c3:	50                   	push   eax
1009b4c4:	e8 f7 f8 07 00       	call   0x1011adc0
1009b4c9:	5f                   	pop    edi
1009b4ca:	5e                   	pop    esi
1009b4cb:	5d                   	pop    ebp
1009b4cc:	c2 04 00             	ret    0x4
