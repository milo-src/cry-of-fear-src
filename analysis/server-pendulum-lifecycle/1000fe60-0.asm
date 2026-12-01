
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1000fe60 <.text+0xee60>:
1000fe60:	55                   	push   ebp
1000fe61:	8b ec                	mov    ebp,esp
1000fe63:	56                   	push   esi
1000fe64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1000fe67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fe6a:	85 f6                	test   esi,esi
1000fe6c:	75 13                	jne    0x1000fe81
1000fe6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1000fe74:	85 c0                	test   eax,eax
1000fe76:	74 06                	je     0x1000fe7e
1000fe78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1000fe7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fe81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1000fe87:	85 c9                	test   ecx,ecx
1000fe89:	74 07                	je     0x1000fe92
1000fe8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1000fe8e:	85 c0                	test   eax,eax
1000fe90:	75 27                	jne    0x1000feb9
1000fe92:	68 0c 01 00 00       	push   0x10c
1000fe97:	51                   	push   ecx
1000fe98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1000fe9e:	83 c4 08             	add    esp,0x8
1000fea1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1000fea4:	85 c0                	test   eax,eax
1000fea6:	74 0c                	je     0x1000feb4
1000fea8:	c7 00 7c 40 1a 10    	mov    DWORD PTR [eax],0x101a407c
1000feae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000feb1:	5e                   	pop    esi
1000feb2:	5d                   	pop    ebp
1000feb3:	c3                   	ret
1000feb4:	33 c0                	xor    eax,eax
1000feb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000feb9:	5e                   	pop    esi
1000feba:	5d                   	pop    ebp
1000febb:	c3                   	ret
