
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107f50 <.text+0x106f50>:
10107f50:	55                   	push   ebp
10107f51:	8b ec                	mov    ebp,esp
10107f53:	56                   	push   esi
10107f54:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107f57:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107f5a:	85 f6                	test   esi,esi
10107f5c:	75 13                	jne    0x10107f71
10107f5e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107f64:	85 c0                	test   eax,eax
10107f66:	74 06                	je     0x10107f6e
10107f68:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107f6e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107f71:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107f77:	85 c9                	test   ecx,ecx
10107f79:	74 07                	je     0x10107f82
10107f7b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107f7e:	85 c0                	test   eax,eax
10107f80:	75 27                	jne    0x10107fa9
10107f82:	68 80 01 00 00       	push   0x180
10107f87:	51                   	push   ecx
10107f88:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107f8e:	83 c4 08             	add    esp,0x8
10107f91:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107f94:	85 c0                	test   eax,eax
10107f96:	74 0c                	je     0x10107fa4
10107f98:	c7 00 24 1b 1e 10    	mov    DWORD PTR [eax],0x101e1b24
10107f9e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107fa1:	5e                   	pop    esi
10107fa2:	5d                   	pop    ebp
10107fa3:	c3                   	ret
10107fa4:	33 c0                	xor    eax,eax
10107fa6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107fa9:	5e                   	pop    esi
10107faa:	5d                   	pop    ebp
10107fab:	c3                   	ret
