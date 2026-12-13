
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107b90 <.text+0x106b90>:
10107b90:	55                   	push   ebp
10107b91:	8b ec                	mov    ebp,esp
10107b93:	56                   	push   esi
10107b94:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107b97:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107b9a:	85 f6                	test   esi,esi
10107b9c:	75 13                	jne    0x10107bb1
10107b9e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107ba4:	85 c0                	test   eax,eax
10107ba6:	74 06                	je     0x10107bae
10107ba8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107bae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107bb1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107bb7:	85 c9                	test   ecx,ecx
10107bb9:	74 07                	je     0x10107bc2
10107bbb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107bbe:	85 c0                	test   eax,eax
10107bc0:	75 27                	jne    0x10107be9
10107bc2:	68 ec 00 00 00       	push   0xec
10107bc7:	51                   	push   ecx
10107bc8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107bce:	83 c4 08             	add    esp,0x8
10107bd1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107bd4:	85 c0                	test   eax,eax
10107bd6:	74 0c                	je     0x10107be4
10107bd8:	c7 00 d4 3a 1e 10    	mov    DWORD PTR [eax],0x101e3ad4
10107bde:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107be1:	5e                   	pop    esi
10107be2:	5d                   	pop    ebp
10107be3:	c3                   	ret
10107be4:	33 c0                	xor    eax,eax
10107be6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107be9:	5e                   	pop    esi
10107bea:	5d                   	pop    ebp
10107beb:	c3                   	ret
