
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008fe60 <.text+0x8ee60>:
1008fe60:	55                   	push   ebp
1008fe61:	8b ec                	mov    ebp,esp
1008fe63:	56                   	push   esi
1008fe64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008fe67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fe6a:	85 f6                	test   esi,esi
1008fe6c:	75 13                	jne    0x1008fe81
1008fe6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fe74:	85 c0                	test   eax,eax
1008fe76:	74 06                	je     0x1008fe7e
1008fe78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fe7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fe81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fe87:	85 c9                	test   ecx,ecx
1008fe89:	74 07                	je     0x1008fe92
1008fe8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fe8e:	85 c0                	test   eax,eax
1008fe90:	75 27                	jne    0x1008feb9
1008fe92:	68 dc 00 00 00       	push   0xdc
1008fe97:	51                   	push   ecx
1008fe98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fe9e:	83 c4 08             	add    esp,0x8
1008fea1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fea4:	85 c0                	test   eax,eax
1008fea6:	74 0c                	je     0x1008feb4
1008fea8:	c7 00 a0 76 1c 10    	mov    DWORD PTR [eax],0x101c76a0
1008feae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008feb1:	5e                   	pop    esi
1008feb2:	5d                   	pop    ebp
1008feb3:	c3                   	ret
1008feb4:	33 c0                	xor    eax,eax
1008feb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008feb9:	5e                   	pop    esi
1008feba:	5d                   	pop    ebp
1008febb:	c3                   	ret
