
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7db0 <.text+0xb6db0>:
100b7db0:	55                   	push   ebp
100b7db1:	8b ec                	mov    ebp,esp
100b7db3:	56                   	push   esi
100b7db4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7db7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7dba:	85 f6                	test   esi,esi
100b7dbc:	75 13                	jne    0x100b7dd1
100b7dbe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b7dc4:	85 c0                	test   eax,eax
100b7dc6:	74 06                	je     0x100b7dce
100b7dc8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b7dce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7dd1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b7dd7:	85 c9                	test   ecx,ecx
100b7dd9:	74 07                	je     0x100b7de2
100b7ddb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b7dde:	85 c0                	test   eax,eax
100b7de0:	75 27                	jne    0x100b7e09
100b7de2:	68 dc 00 00 00       	push   0xdc
100b7de7:	51                   	push   ecx
100b7de8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b7dee:	83 c4 08             	add    esp,0x8
100b7df1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b7df4:	85 c0                	test   eax,eax
100b7df6:	74 0c                	je     0x100b7e04
100b7df8:	c7 00 ac 2e 1d 10    	mov    DWORD PTR [eax],0x101d2eac
100b7dfe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7e01:	5e                   	pop    esi
100b7e02:	5d                   	pop    ebp
100b7e03:	c3                   	ret
100b7e04:	33 c0                	xor    eax,eax
100b7e06:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7e09:	5e                   	pop    esi
100b7e0a:	5d                   	pop    ebp
100b7e0b:	c3                   	ret
