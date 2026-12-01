
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061d20 <.text+0x60d20>:
10061d20:	55                   	push   ebp
10061d21:	8b ec                	mov    ebp,esp
10061d23:	56                   	push   esi
10061d24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061d27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061d2a:	85 f6                	test   esi,esi
10061d2c:	75 13                	jne    0x10061d41
10061d2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061d34:	85 c0                	test   eax,eax
10061d36:	74 06                	je     0x10061d3e
10061d38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10061d3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061d41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061d47:	85 c9                	test   ecx,ecx
10061d49:	74 07                	je     0x10061d52
10061d4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10061d4e:	85 c0                	test   eax,eax
10061d50:	75 27                	jne    0x10061d79
10061d52:	68 68 03 00 00       	push   0x368
10061d57:	51                   	push   ecx
10061d58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10061d5e:	83 c4 08             	add    esp,0x8
10061d61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061d64:	85 c0                	test   eax,eax
10061d66:	74 0c                	je     0x10061d74
10061d68:	c7 00 10 6b 1b 10    	mov    DWORD PTR [eax],0x101b6b10
10061d6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061d71:	5e                   	pop    esi
10061d72:	5d                   	pop    ebp
10061d73:	c3                   	ret
10061d74:	33 c0                	xor    eax,eax
10061d76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061d79:	5e                   	pop    esi
10061d7a:	5d                   	pop    ebp
10061d7b:	c3                   	ret
