
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c3e0 <.text+0x7b3e0>:
1007c3e0:	55                   	push   ebp
1007c3e1:	8b ec                	mov    ebp,esp
1007c3e3:	56                   	push   esi
1007c3e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007c3e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007c3ea:	85 f6                	test   esi,esi
1007c3ec:	75 13                	jne    0x1007c401
1007c3ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007c3f4:	85 c0                	test   eax,eax
1007c3f6:	74 06                	je     0x1007c3fe
1007c3f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007c3fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007c401:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007c407:	85 c9                	test   ecx,ecx
1007c409:	74 07                	je     0x1007c412
1007c40b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007c40e:	85 c0                	test   eax,eax
1007c410:	75 27                	jne    0x1007c439
1007c412:	68 10 01 00 00       	push   0x110
1007c417:	51                   	push   ecx
1007c418:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007c41e:	83 c4 08             	add    esp,0x8
1007c421:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007c424:	85 c0                	test   eax,eax
1007c426:	74 0c                	je     0x1007c434
1007c428:	c7 00 50 c2 1b 10    	mov    DWORD PTR [eax],0x101bc250
1007c42e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007c431:	5e                   	pop    esi
1007c432:	5d                   	pop    ebp
1007c433:	c3                   	ret
1007c434:	33 c0                	xor    eax,eax
1007c436:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007c439:	5e                   	pop    esi
1007c43a:	5d                   	pop    ebp
1007c43b:	c3                   	ret
