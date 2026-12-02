
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100900a0 <.text+0x8f0a0>:
100900a0:	55                   	push   ebp
100900a1:	8b ec                	mov    ebp,esp
100900a3:	56                   	push   esi
100900a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100900a7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100900aa:	85 f6                	test   esi,esi
100900ac:	75 13                	jne    0x100900c1
100900ae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100900b4:	85 c0                	test   eax,eax
100900b6:	74 06                	je     0x100900be
100900b8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100900be:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100900c1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100900c7:	85 c9                	test   ecx,ecx
100900c9:	74 07                	je     0x100900d2
100900cb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100900ce:	85 c0                	test   eax,eax
100900d0:	75 27                	jne    0x100900f9
100900d2:	68 ec 00 00 00       	push   0xec
100900d7:	51                   	push   ecx
100900d8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100900de:	83 c4 08             	add    esp,0x8
100900e1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100900e4:	85 c0                	test   eax,eax
100900e6:	74 0c                	je     0x100900f4
100900e8:	c7 00 c0 a6 1c 10    	mov    DWORD PTR [eax],0x101ca6c0
100900ee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100900f1:	5e                   	pop    esi
100900f2:	5d                   	pop    ebp
100900f3:	c3                   	ret
100900f4:	33 c0                	xor    eax,eax
100900f6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100900f9:	5e                   	pop    esi
100900fa:	5d                   	pop    ebp
100900fb:	c3                   	ret
