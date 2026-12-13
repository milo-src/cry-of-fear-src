
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101085b0 <.text+0x1075b0>:
101085b0:	55                   	push   ebp
101085b1:	8b ec                	mov    ebp,esp
101085b3:	56                   	push   esi
101085b4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101085b7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101085ba:	85 f6                	test   esi,esi
101085bc:	75 13                	jne    0x101085d1
101085be:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101085c4:	85 c0                	test   eax,eax
101085c6:	74 06                	je     0x101085ce
101085c8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101085ce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101085d1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101085d7:	85 c9                	test   ecx,ecx
101085d9:	74 07                	je     0x101085e2
101085db:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101085de:	85 c0                	test   eax,eax
101085e0:	75 27                	jne    0x10108609
101085e2:	68 fc 00 00 00       	push   0xfc
101085e7:	51                   	push   ecx
101085e8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101085ee:	83 c4 08             	add    esp,0x8
101085f1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101085f4:	85 c0                	test   eax,eax
101085f6:	74 0c                	je     0x10108604
101085f8:	c7 00 6c 36 1e 10    	mov    DWORD PTR [eax],0x101e366c
101085fe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108601:	5e                   	pop    esi
10108602:	5d                   	pop    ebp
10108603:	c3                   	ret
10108604:	33 c0                	xor    eax,eax
10108606:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108609:	5e                   	pop    esi
1010860a:	5d                   	pop    ebp
1010860b:	c3                   	ret
