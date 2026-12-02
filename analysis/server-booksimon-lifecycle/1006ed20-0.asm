
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ed20 <.text+0x6dd20>:
1006ed20:	55                   	push   ebp
1006ed21:	8b ec                	mov    ebp,esp
1006ed23:	56                   	push   esi
1006ed24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1006ed27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ed2a:	85 f6                	test   esi,esi
1006ed2c:	75 13                	jne    0x1006ed41
1006ed2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1006ed34:	85 c0                	test   eax,eax
1006ed36:	74 06                	je     0x1006ed3e
1006ed38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1006ed3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ed41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1006ed47:	85 c9                	test   ecx,ecx
1006ed49:	74 07                	je     0x1006ed52
1006ed4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1006ed4e:	85 c0                	test   eax,eax
1006ed50:	75 27                	jne    0x1006ed79
1006ed52:	68 90 03 00 00       	push   0x390
1006ed57:	51                   	push   ecx
1006ed58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1006ed5e:	83 c4 08             	add    esp,0x8
1006ed61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1006ed64:	85 c0                	test   eax,eax
1006ed66:	74 0c                	je     0x1006ed74
1006ed68:	c7 00 80 94 1b 10    	mov    DWORD PTR [eax],0x101b9480
1006ed6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006ed71:	5e                   	pop    esi
1006ed72:	5d                   	pop    ebp
1006ed73:	c3                   	ret
1006ed74:	33 c0                	xor    eax,eax
1006ed76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006ed79:	5e                   	pop    esi
1006ed7a:	5d                   	pop    ebp
1006ed7b:	c3                   	ret
