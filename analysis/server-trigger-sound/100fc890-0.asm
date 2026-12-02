
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fc890 <.text+0xfb890>:
100fc890:	55                   	push   ebp
100fc891:	8b ec                	mov    ebp,esp
100fc893:	56                   	push   esi
100fc894:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100fc897:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc89a:	85 f6                	test   esi,esi
100fc89c:	75 13                	jne    0x100fc8b1
100fc89e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100fc8a4:	85 c0                	test   eax,eax
100fc8a6:	74 06                	je     0x100fc8ae
100fc8a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100fc8ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc8b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100fc8b7:	85 c9                	test   ecx,ecx
100fc8b9:	74 07                	je     0x100fc8c2
100fc8bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100fc8be:	85 c0                	test   eax,eax
100fc8c0:	75 27                	jne    0x100fc8e9
100fc8c2:	68 f4 00 00 00       	push   0xf4
100fc8c7:	51                   	push   ecx
100fc8c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100fc8ce:	83 c4 08             	add    esp,0x8
100fc8d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100fc8d4:	85 c0                	test   eax,eax
100fc8d6:	74 0c                	je     0x100fc8e4
100fc8d8:	c7 00 4c e8 1d 10    	mov    DWORD PTR [eax],0x101de84c
100fc8de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc8e1:	5e                   	pop    esi
100fc8e2:	5d                   	pop    ebp
100fc8e3:	c3                   	ret
100fc8e4:	33 c0                	xor    eax,eax
100fc8e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc8e9:	5e                   	pop    esi
100fc8ea:	5d                   	pop    ebp
100fc8eb:	c3                   	ret
