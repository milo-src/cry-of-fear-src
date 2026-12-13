
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b710 <.text+0x4a710>:
1004b710:	55                   	push   ebp
1004b711:	8b ec                	mov    ebp,esp
1004b713:	56                   	push   esi
1004b714:	57                   	push   edi
1004b715:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1004b718:	8b f1                	mov    esi,ecx
1004b71a:	57                   	push   edi
1004b71b:	e8 80 33 fc ff       	call   0x1000eaa0
1004b720:	85 c0                	test   eax,eax
1004b722:	75 06                	jne    0x1004b72a
1004b724:	5f                   	pop    edi
1004b725:	5e                   	pop    esi
1004b726:	5d                   	pop    ebp
1004b727:	c2 04 00             	ret    0x4
1004b72a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004b72d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b732:	6a 0d                	push   0xd
1004b734:	68 40 25 21 10       	push   0x10212540
1004b739:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1004b73f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004b745:	56                   	push   esi
1004b746:	68 80 11 1b 10       	push   0x101b1180
1004b74b:	85 d2                	test   edx,edx
1004b74d:	74 10                	je     0x1004b75f
1004b74f:	03 c2                	add    eax,edx
1004b751:	8b cf                	mov    ecx,edi
1004b753:	50                   	push   eax
1004b754:	e8 67 f6 0c 00       	call   0x1011adc0
1004b759:	5f                   	pop    edi
1004b75a:	5e                   	pop    esi
1004b75b:	5d                   	pop    ebp
1004b75c:	c2 04 00             	ret    0x4
1004b75f:	03 01                	add    eax,DWORD PTR [ecx]
1004b761:	8b cf                	mov    ecx,edi
1004b763:	50                   	push   eax
1004b764:	e8 57 f6 0c 00       	call   0x1011adc0
1004b769:	5f                   	pop    edi
1004b76a:	5e                   	pop    esi
1004b76b:	5d                   	pop    ebp
1004b76c:	c2 04 00             	ret    0x4
