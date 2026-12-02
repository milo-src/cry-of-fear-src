
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d0a0 <.text+0x7c0a0>:
1007d0a0:	55                   	push   ebp
1007d0a1:	8b ec                	mov    ebp,esp
1007d0a3:	56                   	push   esi
1007d0a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007d0a7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d0aa:	85 f6                	test   esi,esi
1007d0ac:	75 13                	jne    0x1007d0c1
1007d0ae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007d0b4:	85 c0                	test   eax,eax
1007d0b6:	74 06                	je     0x1007d0be
1007d0b8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007d0be:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d0c1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007d0c7:	85 c9                	test   ecx,ecx
1007d0c9:	74 07                	je     0x1007d0d2
1007d0cb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007d0ce:	85 c0                	test   eax,eax
1007d0d0:	75 27                	jne    0x1007d0f9
1007d0d2:	68 dc 00 00 00       	push   0xdc
1007d0d7:	51                   	push   ecx
1007d0d8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007d0de:	83 c4 08             	add    esp,0x8
1007d0e1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007d0e4:	85 c0                	test   eax,eax
1007d0e6:	74 0c                	je     0x1007d0f4
1007d0e8:	c7 00 20 ca 1b 10    	mov    DWORD PTR [eax],0x101bca20
1007d0ee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d0f1:	5e                   	pop    esi
1007d0f2:	5d                   	pop    ebp
1007d0f3:	c3                   	ret
1007d0f4:	33 c0                	xor    eax,eax
1007d0f6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d0f9:	5e                   	pop    esi
1007d0fa:	5d                   	pop    ebp
1007d0fb:	c3                   	ret
