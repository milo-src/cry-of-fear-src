
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10118c20 <.text+0x117c20>:
10118c20:	55                   	push   ebp
10118c21:	8b ec                	mov    ebp,esp
10118c23:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10118c26:	85 c0                	test   eax,eax
10118c28:	0f 88 98 00 00 00    	js     0x10118cc6
10118c2e:	53                   	push   ebx
10118c2f:	8b 1c c5 44 b9 21 10 	mov    ebx,DWORD PTR [eax*8+0x1021b944]
10118c36:	85 db                	test   ebx,ebx
10118c38:	0f 88 87 00 00 00    	js     0x10118cc5
10118c3e:	57                   	push   edi
10118c3f:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10118c42:	f3 0f 10 47 10       	movss  xmm0,DWORD PTR [edi+0x10]
10118c47:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10118c4e:	9f                   	lahf
10118c4f:	f6 c4 44             	test   ah,0x44
10118c52:	7b 70                	jnp    0x10118cc4
10118c54:	56                   	push   esi
10118c55:	6a 00                	push   0x0
10118c57:	8d 77 14             	lea    esi,[edi+0x14]
10118c5a:	56                   	push   esi
10118c5b:	6a 17                	push   0x17
10118c5d:	6a 05                	push   0x5
10118c5f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10118c65:	6a 6d                	push   0x6d
10118c67:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10118c6d:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10118c71:	83 c4 10             	add    esp,0x10
10118c74:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10118c79:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10118c7f:	f3 0f 10 47 18       	movss  xmm0,DWORD PTR [edi+0x18]
10118c84:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10118c89:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10118c8f:	f3 0f 10 47 1c       	movss  xmm0,DWORD PTR [edi+0x1c]
10118c94:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10118c99:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10118c9f:	ff 77 30             	push   DWORD PTR [edi+0x30]
10118ca2:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10118ca8:	98                   	cwde
10118ca9:	50                   	push   eax
10118caa:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10118cb0:	53                   	push   ebx
10118cb1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10118cb7:	83 c4 10             	add    esp,0x10
10118cba:	5e                   	pop    esi
10118cbb:	5f                   	pop    edi
10118cbc:	5b                   	pop    ebx
10118cbd:	5d                   	pop    ebp
10118cbe:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
10118cc4:	5f                   	pop    edi
10118cc5:	5b                   	pop    ebx
10118cc6:	5d                   	pop    ebp
10118cc7:	c3                   	ret
