
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100754b0 <.text+0x744b0>:
100754b0:	55                   	push   ebp
100754b1:	8b ec                	mov    ebp,esp
100754b3:	56                   	push   esi
100754b4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100754b7:	8b f1                	mov    esi,ecx
100754b9:	e8 f2 94 f9 ff       	call   0x1000e9b0
100754be:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100754c1:	83 f8 ff             	cmp    eax,0xffffffff
100754c4:	7e 30                	jle    0x100754f6
100754c6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
100754cc:	75 09                	jne    0x100754d7
100754ce:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
100754d5:	75 0d                	jne    0x100754e4
100754d7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
100754de:	00 00 00 
100754e1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100754e4:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
100754ea:	8b ce                	mov    ecx,esi
100754ec:	e8 ef 94 f9 ff       	call   0x1000e9e0
100754f1:	5e                   	pop    esi
100754f2:	5d                   	pop    ebp
100754f3:	c2 04 00             	ret    0x4
100754f6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100754fb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100754fe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075504:	03 01                	add    eax,DWORD PTR [ecx]
10075506:	50                   	push   eax
10075507:	68 8c 98 1a 10       	push   0x101a988c
1007550c:	6a 02                	push   0x2
1007550e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10075514:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075517:	83 c4 10             	add    esp,0x10
1007551a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10075521:	00 00 00 
10075524:	5e                   	pop    esi
10075525:	5d                   	pop    ebp
10075526:	c2 04 00             	ret    0x4
