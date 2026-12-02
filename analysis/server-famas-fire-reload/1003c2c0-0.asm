
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c2c0 <.text+0x3b2c0>:
1003c2c0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c2c5:	f3 0f 10 81 cc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1cc]
1003c2cc:	00 
1003c2cd:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1003c2d0:	0f 87 98 00 00 00    	ja     0x1003c36e
1003c2d6:	8b 81 28 01 00 00    	mov    eax,DWORD PTR [ecx+0x128]
1003c2dc:	83 f8 01             	cmp    eax,0x1
1003c2df:	0f 84 89 00 00 00    	je     0x1003c36e
1003c2e5:	83 f8 02             	cmp    eax,0x2
1003c2e8:	0f 8f 80 00 00 00    	jg     0x1003c36e
1003c2ee:	83 b9 40 01 00 00 00 	cmp    DWORD PTR [ecx+0x140],0x0
1003c2f5:	75 77                	jne    0x1003c36e
1003c2f7:	6b 81 68 01 00 00 2c 	imul   eax,DWORD PTR [ecx+0x168],0x2c
1003c2fe:	8b 91 e4 01 00 00    	mov    edx,DWORD PTR [ecx+0x1e4]
1003c304:	3b 90 a4 18 23 10    	cmp    edx,DWORD PTR [eax+0x102318a4]
1003c30a:	74 62                	je     0x1003c36e
1003c30c:	80 b9 a4 01 00 00 00 	cmp    BYTE PTR [ecx+0x1a4],0x0
1003c313:	75 59                	jne    0x1003c36e
1003c315:	80 b9 78 01 00 00 00 	cmp    BYTE PTR [ecx+0x178],0x0
1003c31c:	74 08                	je     0x1003c326
1003c31e:	c6 81 a4 01 00 00 01 	mov    BYTE PTR [ecx+0x1a4],0x1
1003c325:	c3                   	ret
1003c326:	c7 81 38 01 00 00 00 	mov    DWORD PTR [ecx+0x138],0x0
1003c32d:	00 00 00 
1003c330:	c7 81 28 01 00 00 02 	mov    DWORD PTR [ecx+0x128],0x2
1003c337:	00 00 00 
1003c33a:	c7 81 e4 01 00 00 00 	mov    DWORD PTR [ecx+0x1e4],0x0
1003c341:	00 00 00 
1003c344:	6a 00                	push   0x0
1003c346:	6a 01                	push   0x1
1003c348:	51                   	push   ecx
1003c349:	85 d2                	test   edx,edx
1003c34b:	74 11                	je     0x1003c35e
1003c34d:	c7 04 24 00 00 20 40 	mov    DWORD PTR [esp],0x40200000
1003c354:	6a 05                	push   0x5
1003c356:	6a 1e                	push   0x1e
1003c358:	e8 03 02 0e 00       	call   0x1011c560
1003c35d:	c3                   	ret
1003c35e:	c7 04 24 66 66 66 40 	mov    DWORD PTR [esp],0x40666666
1003c365:	6a 06                	push   0x6
1003c367:	6a 1e                	push   0x1e
1003c369:	e8 f2 01 0e 00       	call   0x1011c560
1003c36e:	c3                   	ret
