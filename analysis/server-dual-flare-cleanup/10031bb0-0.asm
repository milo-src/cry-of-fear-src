
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031bb0 <.text+0x30bb0>:
10031bb0:	56                   	push   esi
10031bb1:	8b f1                	mov    esi,ecx
10031bb3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031bb9:	85 c9                	test   ecx,ecx
10031bbb:	0f 84 d8 00 00 00    	je     0x10031c99
10031bc1:	57                   	push   edi
10031bc2:	6a 0d                	push   0xd
10031bc4:	e8 47 e7 0a 00       	call   0x100e0310
10031bc9:	8b f8                	mov    edi,eax
10031bcb:	85 ff                	test   edi,edi
10031bcd:	0f 84 c5 00 00 00    	je     0x10031c98
10031bd3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031bd9:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10031bdc:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10031be2:	6a 00                	push   0x0
10031be4:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10031bea:	6a 08                	push   0x8
10031bec:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10031bf2:	6a 01                	push   0x1
10031bf4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10031bfa:	83 c4 14             	add    esp,0x14
10031bfd:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031c03:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031c09:	8b ce                	mov    ecx,esi
10031c0b:	6a 00                	push   0x0
10031c0d:	6a 01                	push   0x1
10031c0f:	6a 00                	push   0x0
10031c11:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
10031c18:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10031c1b:	c6 87 fa 01 00 00 00 	mov    BYTE PTR [edi+0x1fa],0x0
10031c22:	c6 87 f8 01 00 00 00 	mov    BYTE PTR [edi+0x1f8],0x0
10031c29:	c7 80 60 01 00 00 00 	mov    DWORD PTR [eax+0x160],0x0
10031c30:	00 00 00 
10031c33:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10031c36:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10031c3d:	00 00 00 
10031c40:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10031c43:	c7 80 b8 01 00 00 00 	mov    DWORD PTR [eax+0x1b8],0x0
10031c4a:	00 00 00 
10031c4d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10031c50:	c7 80 08 02 00 00 00 	mov    DWORD PTR [eax+0x208],0x0
10031c57:	00 00 00 
10031c5a:	8b 06                	mov    eax,DWORD PTR [esi]
10031c5c:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10031c62:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031c67:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031c6b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031c71:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031c74:	f2 0f 58 05 b8 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b8
10031c7b:	10 
10031c7c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031c80:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10031c87:	00 
10031c88:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10031c8f:	00 
10031c90:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10031c97:	00 
10031c98:	5f                   	pop    edi
10031c99:	5e                   	pop    esi
10031c9a:	c3                   	ret
