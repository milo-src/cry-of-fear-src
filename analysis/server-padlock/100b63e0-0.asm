
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b63e0 <.text+0xb53e0>:
100b63e0:	55                   	push   ebp
100b63e1:	8b ec                	mov    ebp,esp
100b63e3:	56                   	push   esi
100b63e4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b63e7:	8b f1                	mov    esi,ecx
100b63e9:	e8 c2 85 f5 ff       	call   0x1000e9b0
100b63ee:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b63f1:	83 f8 ff             	cmp    eax,0xffffffff
100b63f4:	7e 30                	jle    0x100b6426
100b63f6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
100b63fc:	75 09                	jne    0x100b6407
100b63fe:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
100b6405:	75 0d                	jne    0x100b6414
100b6407:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
100b640e:	00 00 00 
100b6411:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b6414:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
100b641a:	8b ce                	mov    ecx,esi
100b641c:	e8 bf 85 f5 ff       	call   0x1000e9e0
100b6421:	5e                   	pop    esi
100b6422:	5d                   	pop    ebp
100b6423:	c2 04 00             	ret    0x4
100b6426:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b642b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b642e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b6434:	03 01                	add    eax,DWORD PTR [ecx]
100b6436:	50                   	push   eax
100b6437:	68 8c 98 1a 10       	push   0x101a988c
100b643c:	6a 02                	push   0x2
100b643e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100b6444:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6447:	83 c4 10             	add    esp,0x10
100b644a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100b6451:	00 00 00 
100b6454:	5e                   	pop    esi
100b6455:	5d                   	pop    ebp
100b6456:	c2 04 00             	ret    0x4
