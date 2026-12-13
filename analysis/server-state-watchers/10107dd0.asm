
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107dd0 <.text+0x106dd0>:
10107dd0:	55                   	push   ebp
10107dd1:	8b ec                	mov    ebp,esp
10107dd3:	56                   	push   esi
10107dd4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107dd7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107dda:	85 f6                	test   esi,esi
10107ddc:	75 13                	jne    0x10107df1
10107dde:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107de4:	85 c0                	test   eax,eax
10107de6:	74 06                	je     0x10107dee
10107de8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107dee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107df1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107df7:	85 c9                	test   ecx,ecx
10107df9:	74 07                	je     0x10107e02
10107dfb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107dfe:	85 c0                	test   eax,eax
10107e00:	75 27                	jne    0x10107e29
10107e02:	68 c8 01 00 00       	push   0x1c8
10107e07:	51                   	push   ecx
10107e08:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107e0e:	83 c4 08             	add    esp,0x8
10107e11:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107e14:	85 c0                	test   eax,eax
10107e16:	74 0c                	je     0x10107e24
10107e18:	c7 00 b0 0d 1e 10    	mov    DWORD PTR [eax],0x101e0db0
10107e1e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107e21:	5e                   	pop    esi
10107e22:	5d                   	pop    ebp
10107e23:	c3                   	ret
10107e24:	33 c0                	xor    eax,eax
10107e26:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107e29:	5e                   	pop    esi
10107e2a:	5d                   	pop    ebp
10107e2b:	c3                   	ret
