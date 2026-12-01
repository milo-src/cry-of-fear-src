
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008b390 <.text+0x8a390>:
1008b390:	55                   	push   ebp
1008b391:	8b ec                	mov    ebp,esp
1008b393:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
1008b39a:	75 1c                	jne    0x1008b3b8
1008b39c:	b9 58 ec 1b 10       	mov    ecx,0x101bec58
1008b3a1:	b8 01 00 00 00       	mov    eax,0x1
1008b3a6:	51                   	push   ecx
1008b3a7:	50                   	push   eax
1008b3a8:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1008b3ab:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1008b3ae:	e8 4d 00 00 00       	call   0x1008b400
1008b3b3:	83 c4 10             	add    esp,0x10
1008b3b6:	5d                   	pop    ebp
1008b3b7:	c3                   	ret
1008b3b8:	83 7d 10 00          	cmp    DWORD PTR [ebp+0x10],0x0
1008b3bc:	74 1c                	je     0x1008b3da
1008b3be:	b9 70 ec 1b 10       	mov    ecx,0x101bec70
1008b3c3:	b8 01 00 00 00       	mov    eax,0x1
1008b3c8:	51                   	push   ecx
1008b3c9:	50                   	push   eax
1008b3ca:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1008b3cd:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1008b3d0:	e8 2b 00 00 00       	call   0x1008b400
1008b3d5:	83 c4 10             	add    esp,0x10
1008b3d8:	5d                   	pop    ebp
1008b3d9:	c3                   	ret
1008b3da:	b9 84 ec 1b 10       	mov    ecx,0x101bec84
1008b3df:	33 c0                	xor    eax,eax
1008b3e1:	51                   	push   ecx
1008b3e2:	50                   	push   eax
1008b3e3:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1008b3e6:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1008b3e9:	e8 12 00 00 00       	call   0x1008b400
1008b3ee:	83 c4 10             	add    esp,0x10
1008b3f1:	5d                   	pop    ebp
1008b3f2:	c3                   	ret
