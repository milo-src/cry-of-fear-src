
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e530 <.text+0x4d530>:
1004e530:	55                   	push   ebp
1004e531:	8b ec                	mov    ebp,esp
1004e533:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1004e536:	83 b8 8c 00 00 00 01 	cmp    DWORD PTR [eax+0x8c],0x1
1004e53d:	75 25                	jne    0x1004e564
1004e53f:	6a 02                	push   0x2
1004e541:	6a 00                	push   0x0
1004e543:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1004e549:	40                   	inc    eax
1004e54a:	50                   	push   eax
1004e54b:	68 90 98 14 10       	push   0x10149890
1004e550:	68 10 a5 1b 10       	push   0x101ba510
1004e555:	e8 a6 e3 fb ff       	call   0x1000c900
1004e55a:	83 c4 14             	add    esp,0x14
1004e55d:	b8 10 a5 1b 10       	mov    eax,0x101ba510
1004e562:	5d                   	pop    ebp
1004e563:	c3                   	ret
1004e564:	83 78 68 00          	cmp    DWORD PTR [eax+0x68],0x0
1004e568:	74 19                	je     0x1004e583
1004e56a:	68 9c 98 14 10       	push   0x1014989c
1004e56f:	68 10 a5 1b 10       	push   0x101ba510
1004e574:	e8 87 e3 fb ff       	call   0x1000c900
1004e579:	83 c4 08             	add    esp,0x8
1004e57c:	b8 10 a5 1b 10       	mov    eax,0x101ba510
1004e581:	5d                   	pop    ebp
1004e582:	c3                   	ret
1004e583:	6a 04                	push   0x4
1004e585:	6a 00                	push   0x0
1004e587:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1004e58d:	40                   	inc    eax
1004e58e:	50                   	push   eax
1004e58f:	68 a8 98 14 10       	push   0x101498a8
1004e594:	68 10 a5 1b 10       	push   0x101ba510
1004e599:	e8 62 e3 fb ff       	call   0x1000c900
1004e59e:	83 c4 14             	add    esp,0x14
1004e5a1:	b8 10 a5 1b 10       	mov    eax,0x101ba510
1004e5a6:	5d                   	pop    ebp
1004e5a7:	c3                   	ret
