
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe710 <.text+0xfd710>:
100fe710:	55                   	push   ebp
100fe711:	8b ec                	mov    ebp,esp
100fe713:	56                   	push   esi
100fe714:	57                   	push   edi
100fe715:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100fe718:	8b f1                	mov    esi,ecx
100fe71a:	57                   	push   edi
100fe71b:	e8 e0 98 f1 ff       	call   0x10018000
100fe720:	85 c0                	test   eax,eax
100fe722:	75 06                	jne    0x100fe72a
100fe724:	5f                   	pop    edi
100fe725:	5e                   	pop    esi
100fe726:	5d                   	pop    ebp
100fe727:	c2 04 00             	ret    0x4
100fe72a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100fe72d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fe732:	6a 02                	push   0x2
100fe734:	68 d8 99 21 10       	push   0x102199d8
100fe739:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100fe73f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100fe745:	56                   	push   esi
100fe746:	68 30 e8 1d 10       	push   0x101de830
100fe74b:	85 d2                	test   edx,edx
100fe74d:	74 10                	je     0x100fe75f
100fe74f:	03 c2                	add    eax,edx
100fe751:	8b cf                	mov    ecx,edi
100fe753:	50                   	push   eax
100fe754:	e8 67 c6 01 00       	call   0x1011adc0
100fe759:	5f                   	pop    edi
100fe75a:	5e                   	pop    esi
100fe75b:	5d                   	pop    ebp
100fe75c:	c2 04 00             	ret    0x4
100fe75f:	03 01                	add    eax,DWORD PTR [ecx]
100fe761:	8b cf                	mov    ecx,edi
100fe763:	50                   	push   eax
100fe764:	e8 57 c6 01 00       	call   0x1011adc0
100fe769:	5f                   	pop    edi
100fe76a:	5e                   	pop    esi
100fe76b:	5d                   	pop    ebp
100fe76c:	c2 04 00             	ret    0x4
