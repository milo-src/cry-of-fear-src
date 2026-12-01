
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091ba0 <.text+0x90ba0>:
10091ba0:	55                   	push   ebp
10091ba1:	8b ec                	mov    ebp,esp
10091ba3:	56                   	push   esi
10091ba4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091ba7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091baa:	85 f6                	test   esi,esi
10091bac:	75 13                	jne    0x10091bc1
10091bae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091bb4:	85 c0                	test   eax,eax
10091bb6:	74 06                	je     0x10091bbe
10091bb8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10091bbe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091bc1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091bc7:	85 c9                	test   ecx,ecx
10091bc9:	74 07                	je     0x10091bd2
10091bcb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10091bce:	85 c0                	test   eax,eax
10091bd0:	75 27                	jne    0x10091bf9
10091bd2:	68 38 01 00 00       	push   0x138
10091bd7:	51                   	push   ecx
10091bd8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10091bde:	83 c4 08             	add    esp,0x8
10091be1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091be4:	85 c0                	test   eax,eax
10091be6:	74 0c                	je     0x10091bf4
10091be8:	c7 00 d0 14 1c 10    	mov    DWORD PTR [eax],0x101c14d0
10091bee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091bf1:	5e                   	pop    esi
10091bf2:	5d                   	pop    ebp
10091bf3:	c3                   	ret
10091bf4:	33 c0                	xor    eax,eax
10091bf6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091bf9:	5e                   	pop    esi
10091bfa:	5d                   	pop    ebp
10091bfb:	c3                   	ret
