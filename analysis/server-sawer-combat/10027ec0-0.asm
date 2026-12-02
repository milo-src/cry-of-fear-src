
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027ec0 <.text+0x26ec0>:
10027ec0:	80 b9 68 03 00 00 00 	cmp    BYTE PTR [ecx+0x368],0x0
10027ec7:	75 26                	jne    0x10027eef
10027ec9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027ece:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10027ed2:	0f 2f 81 6c 03 00 00 	comiss xmm0,DWORD PTR [ecx+0x36c]
10027ed9:	76 14                	jbe    0x10027eef
10027edb:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10027ede:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
10027ee5:	00 00 00 
10027ee8:	c6 81 68 03 00 00 01 	mov    BYTE PTR [ecx+0x368],0x1
10027eef:	83 b9 14 02 00 00 19 	cmp    DWORD PTR [ecx+0x214],0x19
10027ef6:	74 16                	je     0x10027f0e
10027ef8:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10027efb:	83 b8 10 01 00 00 01 	cmp    DWORD PTR [eax+0x110],0x1
10027f02:	75 0a                	jne    0x10027f0e
10027f04:	c7 80 10 01 00 00 00 	mov    DWORD PTR [eax+0x110],0x0
10027f0b:	00 00 00 
10027f0e:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10027f11:	83 ba 10 01 00 00 01 	cmp    DWORD PTR [edx+0x110],0x1
10027f18:	75 23                	jne    0x10027f3d
10027f1a:	f3 0f 10 8a b0 00 00 	movss  xmm1,DWORD PTR [edx+0xb0]
10027f21:	00 
10027f22:	0f 57 c0             	xorps  xmm0,xmm0
10027f25:	0f 2e c8             	ucomiss xmm1,xmm0
10027f28:	56                   	push   esi
10027f29:	9f                   	lahf
10027f2a:	f6 c4 44             	test   ah,0x44
10027f2d:	7b 0d                	jnp    0x10027f3c
10027f2f:	c7 82 b0 00 00 00 00 	mov    DWORD PTR [edx+0xb0],0x0
10027f36:	00 00 00 
10027f39:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10027f3c:	5e                   	pop    esi
10027f3d:	83 ba 10 01 00 00 00 	cmp    DWORD PTR [edx+0x110],0x0
10027f44:	75 1f                	jne    0x10027f65
10027f46:	f3 0f 10 82 b0 00 00 	movss  xmm0,DWORD PTR [edx+0xb0]
10027f4d:	00 
10027f4e:	0f 2e 05 20 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f20
10027f55:	9f                   	lahf
10027f56:	f6 c4 44             	test   ah,0x44
10027f59:	7b 0a                	jnp    0x10027f65
10027f5b:	c7 82 b0 00 00 00 00 	mov    DWORD PTR [edx+0xb0],0x42f00000
10027f62:	00 f0 42 
10027f65:	e9 c6 84 09 00       	jmp    0x100c0430
