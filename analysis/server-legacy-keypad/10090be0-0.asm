
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090be0 <.text+0x8fbe0>:
10090be0:	55                   	push   ebp
10090be1:	8b ec                	mov    ebp,esp
10090be3:	56                   	push   esi
10090be4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090be7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090bea:	85 f6                	test   esi,esi
10090bec:	75 13                	jne    0x10090c01
10090bee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090bf4:	85 c0                	test   eax,eax
10090bf6:	74 06                	je     0x10090bfe
10090bf8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10090bfe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090c01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090c07:	85 c9                	test   ecx,ecx
10090c09:	74 07                	je     0x10090c12
10090c0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10090c0e:	85 c0                	test   eax,eax
10090c10:	75 27                	jne    0x10090c39
10090c12:	68 e0 00 00 00       	push   0xe0
10090c17:	51                   	push   ecx
10090c18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10090c1e:	83 c4 08             	add    esp,0x8
10090c21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10090c24:	85 c0                	test   eax,eax
10090c26:	74 0c                	je     0x10090c34
10090c28:	c7 00 a4 09 1c 10    	mov    DWORD PTR [eax],0x101c09a4
10090c2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090c31:	5e                   	pop    esi
10090c32:	5d                   	pop    ebp
10090c33:	c3                   	ret
10090c34:	33 c0                	xor    eax,eax
10090c36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090c39:	5e                   	pop    esi
10090c3a:	5d                   	pop    ebp
10090c3b:	c3                   	ret
