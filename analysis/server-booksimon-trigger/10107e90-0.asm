
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107e90 <.text+0x106e90>:
10107e90:	55                   	push   ebp
10107e91:	8b ec                	mov    ebp,esp
10107e93:	56                   	push   esi
10107e94:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107e97:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107e9a:	85 f6                	test   esi,esi
10107e9c:	75 13                	jne    0x10107eb1
10107e9e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107ea4:	85 c0                	test   eax,eax
10107ea6:	74 06                	je     0x10107eae
10107ea8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107eae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107eb1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107eb7:	85 c9                	test   ecx,ecx
10107eb9:	74 07                	je     0x10107ec2
10107ebb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107ebe:	85 c0                	test   eax,eax
10107ec0:	75 27                	jne    0x10107ee9
10107ec2:	68 80 01 00 00       	push   0x180
10107ec7:	51                   	push   ecx
10107ec8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107ece:	83 c4 08             	add    esp,0x8
10107ed1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107ed4:	85 c0                	test   eax,eax
10107ed6:	74 0c                	je     0x10107ee4
10107ed8:	c7 00 44 4d 1e 10    	mov    DWORD PTR [eax],0x101e4d44
10107ede:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ee1:	5e                   	pop    esi
10107ee2:	5d                   	pop    ebp
10107ee3:	c3                   	ret
10107ee4:	33 c0                	xor    eax,eax
10107ee6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ee9:	5e                   	pop    esi
10107eea:	5d                   	pop    ebp
10107eeb:	c3                   	ret
