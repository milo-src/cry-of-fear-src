
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100767d0 <.text+0x757d0>:
100767d0:	55                   	push   ebp
100767d1:	8b ec                	mov    ebp,esp
100767d3:	56                   	push   esi
100767d4:	57                   	push   edi
100767d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100767d8:	8b f1                	mov    esi,ecx
100767da:	57                   	push   edi
100767db:	e8 20 18 fa ff       	call   0x10018000
100767e0:	85 c0                	test   eax,eax
100767e2:	75 06                	jne    0x100767ea
100767e4:	5f                   	pop    edi
100767e5:	5e                   	pop    esi
100767e6:	5d                   	pop    ebp
100767e7:	c2 04 00             	ret    0x4
100767ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100767ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100767f2:	6a 02                	push   0x2
100767f4:	68 f8 2d 21 10       	push   0x10212df8
100767f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100767ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10076805:	56                   	push   esi
10076806:	68 e4 af 1b 10       	push   0x101bafe4
1007680b:	85 d2                	test   edx,edx
1007680d:	74 10                	je     0x1007681f
1007680f:	03 c2                	add    eax,edx
10076811:	8b cf                	mov    ecx,edi
10076813:	50                   	push   eax
10076814:	e8 a7 45 0a 00       	call   0x1011adc0
10076819:	5f                   	pop    edi
1007681a:	5e                   	pop    esi
1007681b:	5d                   	pop    ebp
1007681c:	c2 04 00             	ret    0x4
1007681f:	03 01                	add    eax,DWORD PTR [ecx]
10076821:	8b cf                	mov    ecx,edi
10076823:	50                   	push   eax
10076824:	e8 97 45 0a 00       	call   0x1011adc0
10076829:	5f                   	pop    edi
1007682a:	5e                   	pop    esi
1007682b:	5d                   	pop    ebp
1007682c:	c2 04 00             	ret    0x4
