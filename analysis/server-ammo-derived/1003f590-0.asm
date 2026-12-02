
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f590 <.text+0x3e590>:
1003f590:	55                   	push   ebp
1003f591:	8b ec                	mov    ebp,esp
1003f593:	56                   	push   esi
1003f594:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1003f597:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003f59a:	85 f6                	test   esi,esi
1003f59c:	75 13                	jne    0x1003f5b1
1003f59e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1003f5a4:	85 c0                	test   eax,eax
1003f5a6:	74 06                	je     0x1003f5ae
1003f5a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1003f5ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003f5b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1003f5b7:	85 c9                	test   ecx,ecx
1003f5b9:	74 07                	je     0x1003f5c2
1003f5bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1003f5be:	85 c0                	test   eax,eax
1003f5c0:	75 27                	jne    0x1003f5e9
1003f5c2:	68 e0 00 00 00       	push   0xe0
1003f5c7:	51                   	push   ecx
1003f5c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1003f5ce:	83 c4 08             	add    esp,0x8
1003f5d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1003f5d4:	85 c0                	test   eax,eax
1003f5d6:	74 0c                	je     0x1003f5e4
1003f5d8:	c7 00 38 f5 1a 10    	mov    DWORD PTR [eax],0x101af538
1003f5de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003f5e1:	5e                   	pop    esi
1003f5e2:	5d                   	pop    ebp
1003f5e3:	c3                   	ret
1003f5e4:	33 c0                	xor    eax,eax
1003f5e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003f5e9:	5e                   	pop    esi
1003f5ea:	5d                   	pop    ebp
1003f5eb:	c3                   	ret
