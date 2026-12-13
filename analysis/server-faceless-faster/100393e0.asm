
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100393e0 <.text+0x383e0>:
100393e0:	55                   	push   ebp
100393e1:	8b ec                	mov    ebp,esp
100393e3:	56                   	push   esi
100393e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100393e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100393ea:	85 f6                	test   esi,esi
100393ec:	75 13                	jne    0x10039401
100393ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100393f4:	85 c0                	test   eax,eax
100393f6:	74 06                	je     0x100393fe
100393f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100393fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10039401:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10039407:	85 c9                	test   ecx,ecx
10039409:	74 07                	je     0x10039412
1003940b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1003940e:	85 c0                	test   eax,eax
10039410:	75 27                	jne    0x10039439
10039412:	68 6c 03 00 00       	push   0x36c
10039417:	51                   	push   ecx
10039418:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1003941e:	83 c4 08             	add    esp,0x8
10039421:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10039424:	85 c0                	test   eax,eax
10039426:	74 0c                	je     0x10039434
10039428:	c7 00 8c e3 1a 10    	mov    DWORD PTR [eax],0x101ae38c
1003942e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10039431:	5e                   	pop    esi
10039432:	5d                   	pop    ebp
10039433:	c3                   	ret
10039434:	33 c0                	xor    eax,eax
10039436:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10039439:	5e                   	pop    esi
1003943a:	5d                   	pop    ebp
1003943b:	c3                   	ret
