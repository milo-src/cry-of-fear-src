
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065db0 <.text+0x64db0>:
10065db0:	55                   	push   ebp
10065db1:	8b ec                	mov    ebp,esp
10065db3:	56                   	push   esi
10065db4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10065db7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10065dba:	85 f6                	test   esi,esi
10065dbc:	75 13                	jne    0x10065dd1
10065dbe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10065dc4:	85 c0                	test   eax,eax
10065dc6:	74 06                	je     0x10065dce
10065dc8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10065dce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10065dd1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10065dd7:	85 c9                	test   ecx,ecx
10065dd9:	74 07                	je     0x10065de2
10065ddb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10065dde:	85 c0                	test   eax,eax
10065de0:	75 27                	jne    0x10065e09
10065de2:	68 10 02 00 00       	push   0x210
10065de7:	51                   	push   ecx
10065de8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10065dee:	83 c4 08             	add    esp,0x8
10065df1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10065df4:	85 c0                	test   eax,eax
10065df6:	74 0c                	je     0x10065e04
10065df8:	c7 00 70 74 1b 10    	mov    DWORD PTR [eax],0x101b7470
10065dfe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10065e01:	5e                   	pop    esi
10065e02:	5d                   	pop    ebp
10065e03:	c3                   	ret
10065e04:	33 c0                	xor    eax,eax
10065e06:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10065e09:	5e                   	pop    esi
10065e0a:	5d                   	pop    ebp
10065e0b:	c3                   	ret
