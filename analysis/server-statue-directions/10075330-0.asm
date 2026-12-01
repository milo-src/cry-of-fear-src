
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075330 <.text+0x74330>:
10075330:	55                   	push   ebp
10075331:	8b ec                	mov    ebp,esp
10075333:	56                   	push   esi
10075334:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10075337:	8b f1                	mov    esi,ecx
10075339:	e8 72 96 f9 ff       	call   0x1000e9b0
1007533e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075341:	83 f8 ff             	cmp    eax,0xffffffff
10075344:	7e 30                	jle    0x10075376
10075346:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1007534c:	75 09                	jne    0x10075357
1007534e:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10075355:	75 0d                	jne    0x10075364
10075357:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1007535e:	00 00 00 
10075361:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075364:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1007536a:	8b ce                	mov    ecx,esi
1007536c:	e8 6f 96 f9 ff       	call   0x1000e9e0
10075371:	5e                   	pop    esi
10075372:	5d                   	pop    ebp
10075373:	c2 04 00             	ret    0x4
10075376:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007537b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1007537e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075384:	03 01                	add    eax,DWORD PTR [ecx]
10075386:	50                   	push   eax
10075387:	68 8c 98 1a 10       	push   0x101a988c
1007538c:	6a 02                	push   0x2
1007538e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10075394:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075397:	83 c4 10             	add    esp,0x10
1007539a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100753a1:	00 00 00 
100753a4:	5e                   	pop    esi
100753a5:	5d                   	pop    ebp
100753a6:	c2 04 00             	ret    0x4
