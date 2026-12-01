
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100753b0 <.text+0x743b0>:
100753b0:	55                   	push   ebp
100753b1:	8b ec                	mov    ebp,esp
100753b3:	56                   	push   esi
100753b4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100753b7:	8b f1                	mov    esi,ecx
100753b9:	e8 f2 95 f9 ff       	call   0x1000e9b0
100753be:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100753c1:	83 f8 ff             	cmp    eax,0xffffffff
100753c4:	7e 30                	jle    0x100753f6
100753c6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
100753cc:	75 09                	jne    0x100753d7
100753ce:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
100753d5:	75 0d                	jne    0x100753e4
100753d7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
100753de:	00 00 00 
100753e1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100753e4:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
100753ea:	8b ce                	mov    ecx,esi
100753ec:	e8 ef 95 f9 ff       	call   0x1000e9e0
100753f1:	5e                   	pop    esi
100753f2:	5d                   	pop    ebp
100753f3:	c2 04 00             	ret    0x4
100753f6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100753fb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100753fe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075404:	03 01                	add    eax,DWORD PTR [ecx]
10075406:	50                   	push   eax
10075407:	68 8c 98 1a 10       	push   0x101a988c
1007540c:	6a 02                	push   0x2
1007540e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10075414:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075417:	83 c4 10             	add    esp,0x10
1007541a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10075421:	00 00 00 
10075424:	5e                   	pop    esi
10075425:	5d                   	pop    ebp
10075426:	c2 04 00             	ret    0x4
