
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7f90 <.text+0xb6f90>:
100b7f90:	55                   	push   ebp
100b7f91:	8b ec                	mov    ebp,esp
100b7f93:	56                   	push   esi
100b7f94:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7f97:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7f9a:	85 f6                	test   esi,esi
100b7f9c:	75 13                	jne    0x100b7fb1
100b7f9e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b7fa4:	85 c0                	test   eax,eax
100b7fa6:	74 06                	je     0x100b7fae
100b7fa8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b7fae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7fb1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b7fb7:	85 c9                	test   ecx,ecx
100b7fb9:	74 07                	je     0x100b7fc2
100b7fbb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b7fbe:	85 c0                	test   eax,eax
100b7fc0:	75 27                	jne    0x100b7fe9
100b7fc2:	68 f0 00 00 00       	push   0xf0
100b7fc7:	51                   	push   ecx
100b7fc8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b7fce:	83 c4 08             	add    esp,0x8
100b7fd1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b7fd4:	85 c0                	test   eax,eax
100b7fd6:	74 0c                	je     0x100b7fe4
100b7fd8:	c7 00 44 2c 1d 10    	mov    DWORD PTR [eax],0x101d2c44
100b7fde:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7fe1:	5e                   	pop    esi
100b7fe2:	5d                   	pop    ebp
100b7fe3:	c3                   	ret
100b7fe4:	33 c0                	xor    eax,eax
100b7fe6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7fe9:	5e                   	pop    esi
100b7fea:	5d                   	pop    ebp
100b7feb:	c3                   	ret
