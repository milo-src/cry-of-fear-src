
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c7d0 <.text+0x7b7d0>:
1007c7d0:	55                   	push   ebp
1007c7d1:	8b ec                	mov    ebp,esp
1007c7d3:	56                   	push   esi
1007c7d4:	57                   	push   edi
1007c7d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007c7d8:	8b f1                	mov    esi,ecx
1007c7da:	57                   	push   edi
1007c7db:	e8 c0 22 f9 ff       	call   0x1000eaa0
1007c7e0:	85 c0                	test   eax,eax
1007c7e2:	75 06                	jne    0x1007c7ea
1007c7e4:	5f                   	pop    edi
1007c7e5:	5e                   	pop    esi
1007c7e6:	5d                   	pop    ebp
1007c7e7:	c2 04 00             	ret    0x4
1007c7ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c7ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c7f2:	6a 04                	push   0x4
1007c7f4:	68 10 2f 21 10       	push   0x10212f10
1007c7f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007c7ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c805:	56                   	push   esi
1007c806:	68 70 c3 1b 10       	push   0x101bc370
1007c80b:	85 d2                	test   edx,edx
1007c80d:	74 10                	je     0x1007c81f
1007c80f:	03 c2                	add    eax,edx
1007c811:	8b cf                	mov    ecx,edi
1007c813:	50                   	push   eax
1007c814:	e8 a7 e5 09 00       	call   0x1011adc0
1007c819:	5f                   	pop    edi
1007c81a:	5e                   	pop    esi
1007c81b:	5d                   	pop    ebp
1007c81c:	c2 04 00             	ret    0x4
1007c81f:	03 01                	add    eax,DWORD PTR [ecx]
1007c821:	8b cf                	mov    ecx,edi
1007c823:	50                   	push   eax
1007c824:	e8 97 e5 09 00       	call   0x1011adc0
1007c829:	5f                   	pop    edi
1007c82a:	5e                   	pop    esi
1007c82b:	5d                   	pop    ebp
1007c82c:	c2 04 00             	ret    0x4
