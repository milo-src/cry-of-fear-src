
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f1990 <.text+0xf0990>:
100f1990:	55                   	push   ebp
100f1991:	8b ec                	mov    ebp,esp
100f1993:	56                   	push   esi
100f1994:	57                   	push   edi
100f1995:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100f1998:	8b f1                	mov    esi,ecx
100f199a:	57                   	push   edi
100f199b:	e8 60 66 f2 ff       	call   0x10018000
100f19a0:	85 c0                	test   eax,eax
100f19a2:	75 06                	jne    0x100f19aa
100f19a4:	5f                   	pop    edi
100f19a5:	5e                   	pop    esi
100f19a6:	5d                   	pop    ebp
100f19a7:	c2 04 00             	ret    0x4
100f19aa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f19ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f19b2:	6a 02                	push   0x2
100f19b4:	68 18 8e 21 10       	push   0x10218e18
100f19b9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100f19bf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100f19c5:	56                   	push   esi
100f19c6:	68 84 c2 1d 10       	push   0x101dc284
100f19cb:	85 d2                	test   edx,edx
100f19cd:	74 10                	je     0x100f19df
100f19cf:	03 c2                	add    eax,edx
100f19d1:	8b cf                	mov    ecx,edi
100f19d3:	50                   	push   eax
100f19d4:	e8 e7 93 02 00       	call   0x1011adc0
100f19d9:	5f                   	pop    edi
100f19da:	5e                   	pop    esi
100f19db:	5d                   	pop    ebp
100f19dc:	c2 04 00             	ret    0x4
100f19df:	03 01                	add    eax,DWORD PTR [ecx]
100f19e1:	8b cf                	mov    ecx,edi
100f19e3:	50                   	push   eax
100f19e4:	e8 d7 93 02 00       	call   0x1011adc0
100f19e9:	5f                   	pop    edi
100f19ea:	5e                   	pop    esi
100f19eb:	5d                   	pop    ebp
100f19ec:	c2 04 00             	ret    0x4
