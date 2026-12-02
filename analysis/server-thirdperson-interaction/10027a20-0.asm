
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027a20 <.text+0x26a20>:
10027a20:	55                   	push   ebp
10027a21:	8b ec                	mov    ebp,esp
10027a23:	56                   	push   esi
10027a24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10027a27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10027a2a:	85 f6                	test   esi,esi
10027a2c:	75 13                	jne    0x10027a41
10027a2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10027a34:	85 c0                	test   eax,eax
10027a36:	74 06                	je     0x10027a3e
10027a38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10027a3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10027a41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10027a47:	85 c9                	test   ecx,ecx
10027a49:	74 07                	je     0x10027a52
10027a4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10027a4e:	85 c0                	test   eax,eax
10027a50:	75 27                	jne    0x10027a79
10027a52:	68 7c 03 00 00       	push   0x37c
10027a57:	51                   	push   ecx
10027a58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10027a5e:	83 c4 08             	add    esp,0x8
10027a61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10027a64:	85 c0                	test   eax,eax
10027a66:	74 0c                	je     0x10027a74
10027a68:	c7 00 bc bc 1a 10    	mov    DWORD PTR [eax],0x101abcbc
10027a6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10027a71:	5e                   	pop    esi
10027a72:	5d                   	pop    ebp
10027a73:	c3                   	ret
10027a74:	33 c0                	xor    eax,eax
10027a76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10027a79:	5e                   	pop    esi
10027a7a:	5d                   	pop    ebp
10027a7b:	c3                   	ret
