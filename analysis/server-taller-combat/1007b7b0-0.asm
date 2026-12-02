
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b7b0 <.text+0x7a7b0>:
1007b7b0:	55                   	push   ebp
1007b7b1:	8b ec                	mov    ebp,esp
1007b7b3:	56                   	push   esi
1007b7b4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007b7b7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007b7ba:	85 f6                	test   esi,esi
1007b7bc:	75 13                	jne    0x1007b7d1
1007b7be:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007b7c4:	85 c0                	test   eax,eax
1007b7c6:	74 06                	je     0x1007b7ce
1007b7c8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007b7ce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007b7d1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007b7d7:	85 c9                	test   ecx,ecx
1007b7d9:	74 07                	je     0x1007b7e2
1007b7db:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007b7de:	85 c0                	test   eax,eax
1007b7e0:	75 27                	jne    0x1007b809
1007b7e2:	68 6c 03 00 00       	push   0x36c
1007b7e7:	51                   	push   ecx
1007b7e8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007b7ee:	83 c4 08             	add    esp,0x8
1007b7f1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007b7f4:	85 c0                	test   eax,eax
1007b7f6:	74 0c                	je     0x1007b804
1007b7f8:	c7 00 74 bf 1b 10    	mov    DWORD PTR [eax],0x101bbf74
1007b7fe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007b801:	5e                   	pop    esi
1007b802:	5d                   	pop    ebp
1007b803:	c3                   	ret
1007b804:	33 c0                	xor    eax,eax
1007b806:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007b809:	5e                   	pop    esi
1007b80a:	5d                   	pop    ebp
1007b80b:	c3                   	ret
