
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061cc0 <.text+0x60cc0>:
10061cc0:	55                   	push   ebp
10061cc1:	8b ec                	mov    ebp,esp
10061cc3:	56                   	push   esi
10061cc4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061cc7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061cca:	85 f6                	test   esi,esi
10061ccc:	75 13                	jne    0x10061ce1
10061cce:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061cd4:	85 c0                	test   eax,eax
10061cd6:	74 06                	je     0x10061cde
10061cd8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10061cde:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061ce1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061ce7:	85 c9                	test   ecx,ecx
10061ce9:	74 07                	je     0x10061cf2
10061ceb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10061cee:	85 c0                	test   eax,eax
10061cf0:	75 27                	jne    0x10061d19
10061cf2:	68 68 03 00 00       	push   0x368
10061cf7:	51                   	push   ecx
10061cf8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10061cfe:	83 c4 08             	add    esp,0x8
10061d01:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061d04:	85 c0                	test   eax,eax
10061d06:	74 0c                	je     0x10061d14
10061d08:	c7 00 c8 68 1b 10    	mov    DWORD PTR [eax],0x101b68c8
10061d0e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061d11:	5e                   	pop    esi
10061d12:	5d                   	pop    ebp
10061d13:	c3                   	ret
10061d14:	33 c0                	xor    eax,eax
10061d16:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061d19:	5e                   	pop    esi
10061d1a:	5d                   	pop    ebp
10061d1b:	c3                   	ret
