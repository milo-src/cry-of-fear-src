
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a9ce0 <.text+0xa8ce0>:
100a9ce0:	55                   	push   ebp
100a9ce1:	8b ec                	mov    ebp,esp
100a9ce3:	83 ec 08             	sub    esp,0x8
100a9ce6:	57                   	push   edi
100a9ce7:	8b f9                	mov    edi,ecx
100a9ce9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a9cec:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100a9cf3:	0f 84 10 01 00 00    	je     0x100a9e09
100a9cf9:	53                   	push   ebx
100a9cfa:	56                   	push   esi
100a9cfb:	68 60 11 1c 10       	push   0x101c1160
100a9d00:	32 db                	xor    bl,bl
100a9d02:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100a9d08:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
100a9d0b:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100a9d10:	83 c4 04             	add    esp,0x4
100a9d13:	0f 57 c9             	xorps  xmm1,xmm1
100a9d16:	0f b6 db             	movzx  ebx,bl
100a9d19:	0f 2f c1             	comiss xmm0,xmm1
100a9d1c:	b8 01 00 00 00       	mov    eax,0x1
100a9d21:	8b f0                	mov    esi,eax
100a9d23:	0f 47 d8             	cmova  ebx,eax
100a9d26:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9d2b:	8a d3                	mov    dl,bl
100a9d2d:	88 5d fd             	mov    BYTE PTR [ebp-0x3],bl
100a9d30:	8a f3                	mov    dh,bl
100a9d32:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
100a9d38:	0f 8c 97 00 00 00    	jl     0x100a9dd5
100a9d3e:	88 5d ff             	mov    BYTE PTR [ebp-0x1],bl
100a9d41:	88 5d fe             	mov    BYTE PTR [ebp-0x2],bl
100a9d44:	88 5d fd             	mov    BYTE PTR [ebp-0x3],bl
100a9d47:	56                   	push   esi
100a9d48:	e8 33 f9 06 00       	call   0x10119680
100a9d4d:	83 c4 04             	add    esp,0x4
100a9d50:	85 c0                	test   eax,eax
100a9d52:	74 69                	je     0x100a9dbd
100a9d54:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a9d57:	0f 57 c9             	xorps  xmm1,xmm1
100a9d5a:	f3 0f 10 80 64 02 00 	movss  xmm0,DWORD PTR [eax+0x264]
100a9d61:	00 
100a9d62:	0f 2e c1             	ucomiss xmm0,xmm1
100a9d65:	9f                   	lahf
100a9d66:	f6 c4 44             	test   ah,0x44
100a9d69:	7a 52                	jp     0x100a9dbd
100a9d6b:	8d 46 ff             	lea    eax,[esi-0x1]
100a9d6e:	83 f8 03             	cmp    eax,0x3
100a9d71:	77 4a                	ja     0x100a9dbd
100a9d73:	8d 46 ff             	lea    eax,[esi-0x1]
100a9d76:	ff 24 85 10 9e 0a 10 	jmp    DWORD PTR [eax*4+0x100a9e10]
100a9d7d:	b3 01                	mov    bl,0x1
100a9d7f:	eb 2f                	jmp    0x100a9db0
100a9d81:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a9d84:	b2 01                	mov    dl,0x1
100a9d86:	88 55 ff             	mov    BYTE PTR [ebp-0x1],dl
100a9d89:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100a9d90:	ff ff ff 
100a9d93:	eb 2b                	jmp    0x100a9dc0
100a9d95:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a9d98:	b6 01                	mov    dh,0x1
100a9d9a:	8a 55 ff             	mov    dl,BYTE PTR [ebp-0x1]
100a9d9d:	88 75 fe             	mov    BYTE PTR [ebp-0x2],dh
100a9da0:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100a9da7:	ff ff ff 
100a9daa:	eb 17                	jmp    0x100a9dc3
100a9dac:	c6 45 fd 01          	mov    BYTE PTR [ebp-0x3],0x1
100a9db0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a9db3:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100a9dba:	ff ff ff 
100a9dbd:	8a 55 ff             	mov    dl,BYTE PTR [ebp-0x1]
100a9dc0:	8a 75 fe             	mov    dh,BYTE PTR [ebp-0x2]
100a9dc3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a9dc8:	46                   	inc    esi
100a9dc9:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100a9dcf:	0f 8e 72 ff ff ff    	jle    0x100a9d47
100a9dd5:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a9dd8:	8b 81 48 02 00 00    	mov    eax,DWORD PTR [ecx+0x248]
100a9dde:	48                   	dec    eax
100a9ddf:	83 f8 03             	cmp    eax,0x3
100a9de2:	77 23                	ja     0x100a9e07
100a9de4:	ff 24 85 20 9e 0a 10 	jmp    DWORD PTR [eax*4+0x100a9e20]
100a9deb:	84 db                	test   bl,bl
100a9ded:	eb 0c                	jmp    0x100a9dfb
100a9def:	84 d2                	test   dl,dl
100a9df1:	eb 08                	jmp    0x100a9dfb
100a9df3:	84 f6                	test   dh,dh
100a9df5:	eb 04                	jmp    0x100a9dfb
100a9df7:	80 7d fd 00          	cmp    BYTE PTR [ebp-0x3],0x0
100a9dfb:	75 0a                	jne    0x100a9e07
100a9dfd:	81 89 18 01 00 00 80 	or     DWORD PTR [ecx+0x118],0x80
100a9e04:	00 00 00 
100a9e07:	5e                   	pop    esi
100a9e08:	5b                   	pop    ebx
100a9e09:	5f                   	pop    edi
100a9e0a:	8b e5                	mov    esp,ebp
100a9e0c:	5d                   	pop    ebp
100a9e0d:	c3                   	ret
