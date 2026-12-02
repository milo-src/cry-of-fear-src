
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe770 <.text+0xfd770>:
100fe770:	55                   	push   ebp
100fe771:	8b ec                	mov    ebp,esp
100fe773:	56                   	push   esi
100fe774:	57                   	push   edi
100fe775:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fe778:	8b f1                	mov    esi,ecx
100fe77a:	57                   	push   edi
100fe77b:	e8 80 98 f1 ff       	call   0x10018000
100fe780:	85 c0                	test   eax,eax
100fe782:	75 06                	jne    0x100fe78a
100fe784:	5f                   	pop    edi
100fe785:	5e                   	pop    esi
100fe786:	5d                   	pop    ebp
100fe787:	c2 04 00             	ret    0x4
100fe78a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100fe78d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fe792:	6a 01                	push   0x1
100fe794:	68 d8 8e 21 10       	push   0x10218ed8
100fe799:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100fe79f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100fe7a5:	56                   	push   esi
100fe7a6:	68 88 eb 1d 10       	push   0x101deb88
100fe7ab:	85 d2                	test   edx,edx
100fe7ad:	74 10                	je     0x100fe7bf
100fe7af:	03 c2                	add    eax,edx
100fe7b1:	8b cf                	mov    ecx,edi
100fe7b3:	50                   	push   eax
100fe7b4:	e8 07 c6 01 00       	call   0x1011adc0
100fe7b9:	5f                   	pop    edi
100fe7ba:	5e                   	pop    esi
100fe7bb:	5d                   	pop    ebp
100fe7bc:	c2 04 00             	ret    0x4
100fe7bf:	03 01                	add    eax,DWORD PTR [ecx]
100fe7c1:	8b cf                	mov    ecx,edi
100fe7c3:	50                   	push   eax
100fe7c4:	e8 f7 c5 01 00       	call   0x1011adc0
100fe7c9:	5f                   	pop    edi
100fe7ca:	5e                   	pop    esi
100fe7cb:	5d                   	pop    ebp
100fe7cc:	c2 04 00             	ret    0x4
