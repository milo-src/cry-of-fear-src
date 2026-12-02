
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091cc0 <.text+0x90cc0>:
10091cc0:	55                   	push   ebp
10091cc1:	8b ec                	mov    ebp,esp
10091cc3:	56                   	push   esi
10091cc4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091cc7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091cca:	85 f6                	test   esi,esi
10091ccc:	75 13                	jne    0x10091ce1
10091cce:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091cd4:	85 c0                	test   eax,eax
10091cd6:	74 06                	je     0x10091cde
10091cd8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091cde:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091ce1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091ce7:	85 c9                	test   ecx,ecx
10091ce9:	74 07                	je     0x10091cf2
10091ceb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091cee:	85 c0                	test   eax,eax
10091cf0:	75 27                	jne    0x10091d19
10091cf2:	68 e0 00 00 00       	push   0xe0
10091cf7:	51                   	push   ecx
10091cf8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091cfe:	83 c4 08             	add    esp,0x8
10091d01:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091d04:	85 c0                	test   eax,eax
10091d06:	74 0c                	je     0x10091d14
10091d08:	c7 00 bc 19 1c 10    	mov    DWORD PTR [eax],0x101c19bc
10091d0e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091d11:	5e                   	pop    esi
10091d12:	5d                   	pop    ebp
10091d13:	c3                   	ret
10091d14:	33 c0                	xor    eax,eax
10091d16:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091d19:	5e                   	pop    esi
10091d1a:	5d                   	pop    ebp
10091d1b:	c3                   	ret
