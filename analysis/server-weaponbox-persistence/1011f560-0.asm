
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f560 <.text+0x11e560>:
1011f560:	55                   	push   ebp
1011f561:	8b ec                	mov    ebp,esp
1011f563:	56                   	push   esi
1011f564:	57                   	push   edi
1011f565:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f568:	8b f1                	mov    esi,ecx
1011f56a:	57                   	push   edi
1011f56b:	e8 90 8a ef ff       	call   0x10018000
1011f570:	85 c0                	test   eax,eax
1011f572:	75 06                	jne    0x1011f57a
1011f574:	5f                   	pop    edi
1011f575:	5e                   	pop    esi
1011f576:	5d                   	pop    ebp
1011f577:	c2 04 00             	ret    0x4
1011f57a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f57d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f582:	6a 05                	push   0x5
1011f584:	68 f0 b4 21 10       	push   0x1021b4f0
1011f589:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f58f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f595:	56                   	push   esi
1011f596:	68 b8 66 1e 10       	push   0x101e66b8
1011f59b:	85 d2                	test   edx,edx
1011f59d:	74 10                	je     0x1011f5af
1011f59f:	03 c2                	add    eax,edx
1011f5a1:	8b cf                	mov    ecx,edi
1011f5a3:	50                   	push   eax
1011f5a4:	e8 17 b8 ff ff       	call   0x1011adc0
1011f5a9:	5f                   	pop    edi
1011f5aa:	5e                   	pop    esi
1011f5ab:	5d                   	pop    ebp
1011f5ac:	c2 04 00             	ret    0x4
1011f5af:	03 01                	add    eax,DWORD PTR [ecx]
1011f5b1:	8b cf                	mov    ecx,edi
1011f5b3:	50                   	push   eax
1011f5b4:	e8 07 b8 ff ff       	call   0x1011adc0
1011f5b9:	5f                   	pop    edi
1011f5ba:	5e                   	pop    esi
1011f5bb:	5d                   	pop    ebp
1011f5bc:	c2 04 00             	ret    0x4
