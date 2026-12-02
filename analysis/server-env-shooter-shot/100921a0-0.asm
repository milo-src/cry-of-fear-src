
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100921a0 <.text+0x911a0>:
100921a0:	55                   	push   ebp
100921a1:	8b ec                	mov    ebp,esp
100921a3:	56                   	push   esi
100921a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100921a7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100921aa:	85 f6                	test   esi,esi
100921ac:	75 13                	jne    0x100921c1
100921ae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100921b4:	85 c0                	test   eax,eax
100921b6:	74 06                	je     0x100921be
100921b8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100921be:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100921c1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100921c7:	85 c9                	test   ecx,ecx
100921c9:	74 07                	je     0x100921d2
100921cb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100921ce:	85 c0                	test   eax,eax
100921d0:	75 27                	jne    0x100921f9
100921d2:	68 e4 00 00 00       	push   0xe4
100921d7:	51                   	push   ecx
100921d8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100921de:	83 c4 08             	add    esp,0x8
100921e1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100921e4:	85 c0                	test   eax,eax
100921e6:	74 0c                	je     0x100921f4
100921e8:	c7 00 b0 13 1c 10    	mov    DWORD PTR [eax],0x101c13b0
100921ee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100921f1:	5e                   	pop    esi
100921f2:	5d                   	pop    ebp
100921f3:	c3                   	ret
100921f4:	33 c0                	xor    eax,eax
100921f6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100921f9:	5e                   	pop    esi
100921fa:	5d                   	pop    ebp
100921fb:	c3                   	ret
