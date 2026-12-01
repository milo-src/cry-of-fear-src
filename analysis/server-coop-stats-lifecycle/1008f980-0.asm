
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008f980 <.text+0x8e980>:
1008f980:	55                   	push   ebp
1008f981:	8b ec                	mov    ebp,esp
1008f983:	56                   	push   esi
1008f984:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008f987:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f98a:	85 f6                	test   esi,esi
1008f98c:	75 13                	jne    0x1008f9a1
1008f98e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008f994:	85 c0                	test   eax,eax
1008f996:	74 06                	je     0x1008f99e
1008f998:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008f99e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f9a1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008f9a7:	85 c9                	test   ecx,ecx
1008f9a9:	74 07                	je     0x1008f9b2
1008f9ab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008f9ae:	85 c0                	test   eax,eax
1008f9b0:	75 27                	jne    0x1008f9d9
1008f9b2:	68 dc 00 00 00       	push   0xdc
1008f9b7:	51                   	push   ecx
1008f9b8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008f9be:	83 c4 08             	add    esp,0x8
1008f9c1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008f9c4:	85 c0                	test   eax,eax
1008f9c6:	74 0c                	je     0x1008f9d4
1008f9c8:	c7 00 68 9f 1c 10    	mov    DWORD PTR [eax],0x101c9f68
1008f9ce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f9d1:	5e                   	pop    esi
1008f9d2:	5d                   	pop    ebp
1008f9d3:	c3                   	ret
1008f9d4:	33 c0                	xor    eax,eax
1008f9d6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f9d9:	5e                   	pop    esi
1008f9da:	5d                   	pop    ebp
1008f9db:	c3                   	ret
