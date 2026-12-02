
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038d60 <.text+0x37d60>:
10038d60:	55                   	push   ebp
10038d61:	8b ec                	mov    ebp,esp
10038d63:	56                   	push   esi
10038d64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10038d67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10038d6a:	85 f6                	test   esi,esi
10038d6c:	75 13                	jne    0x10038d81
10038d6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10038d74:	85 c0                	test   eax,eax
10038d76:	74 06                	je     0x10038d7e
10038d78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10038d7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10038d81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10038d87:	85 c9                	test   ecx,ecx
10038d89:	74 07                	je     0x10038d92
10038d8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10038d8e:	85 c0                	test   eax,eax
10038d90:	75 27                	jne    0x10038db9
10038d92:	68 34 01 00 00       	push   0x134
10038d97:	51                   	push   ecx
10038d98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10038d9e:	83 c4 08             	add    esp,0x8
10038da1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10038da4:	85 c0                	test   eax,eax
10038da6:	74 0c                	je     0x10038db4
10038da8:	c7 00 74 5f 1a 10    	mov    DWORD PTR [eax],0x101a5f74
10038dae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10038db1:	5e                   	pop    esi
10038db2:	5d                   	pop    ebp
10038db3:	c3                   	ret
10038db4:	33 c0                	xor    eax,eax
10038db6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10038db9:	5e                   	pop    esi
10038dba:	5d                   	pop    ebp
10038dbb:	c3                   	ret
