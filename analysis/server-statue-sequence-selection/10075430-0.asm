
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075430 <.text+0x74430>:
10075430:	55                   	push   ebp
10075431:	8b ec                	mov    ebp,esp
10075433:	56                   	push   esi
10075434:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10075437:	8b f1                	mov    esi,ecx
10075439:	e8 72 95 f9 ff       	call   0x1000e9b0
1007543e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075441:	83 f8 ff             	cmp    eax,0xffffffff
10075444:	7e 30                	jle    0x10075476
10075446:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1007544c:	75 09                	jne    0x10075457
1007544e:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10075455:	75 0d                	jne    0x10075464
10075457:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1007545e:	00 00 00 
10075461:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075464:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1007546a:	8b ce                	mov    ecx,esi
1007546c:	e8 6f 95 f9 ff       	call   0x1000e9e0
10075471:	5e                   	pop    esi
10075472:	5d                   	pop    ebp
10075473:	c2 04 00             	ret    0x4
10075476:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007547b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1007547e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075484:	03 01                	add    eax,DWORD PTR [ecx]
10075486:	50                   	push   eax
10075487:	68 8c 98 1a 10       	push   0x101a988c
1007548c:	6a 02                	push   0x2
1007548e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10075494:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075497:	83 c4 10             	add    esp,0x10
1007549a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100754a1:	00 00 00 
100754a4:	5e                   	pop    esi
100754a5:	5d                   	pop    ebp
100754a6:	c2 04 00             	ret    0x4
