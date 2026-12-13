
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050ae0 <.text+0x4fae0>:
10050ae0:	55                   	push   ebp
10050ae1:	8b ec                	mov    ebp,esp
10050ae3:	56                   	push   esi
10050ae4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10050ae7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10050aea:	85 f6                	test   esi,esi
10050aec:	75 13                	jne    0x10050b01
10050aee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10050af4:	85 c0                	test   eax,eax
10050af6:	74 06                	je     0x10050afe
10050af8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10050afe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10050b01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10050b07:	85 c9                	test   ecx,ecx
10050b09:	74 07                	je     0x10050b12
10050b0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10050b0e:	85 c0                	test   eax,eax
10050b10:	75 27                	jne    0x10050b39
10050b12:	68 04 02 00 00       	push   0x204
10050b17:	51                   	push   ecx
10050b18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10050b1e:	83 c4 08             	add    esp,0x8
10050b21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10050b24:	85 c0                	test   eax,eax
10050b26:	74 0c                	je     0x10050b34
10050b28:	c7 00 64 22 1b 10    	mov    DWORD PTR [eax],0x101b2264
10050b2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10050b31:	5e                   	pop    esi
10050b32:	5d                   	pop    ebp
10050b33:	c3                   	ret
10050b34:	33 c0                	xor    eax,eax
10050b36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10050b39:	5e                   	pop    esi
10050b3a:	5d                   	pop    ebp
10050b3b:	c3                   	ret
