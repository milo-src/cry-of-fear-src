
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10044e60 <.text+0x43e60>:
10044e60:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044e65:	56                   	push   esi
10044e66:	8b f1                	mov    esi,ecx
10044e68:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10044e6c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10044e73:	00 
10044e74:	0f 2f c1             	comiss xmm0,xmm1
10044e77:	0f 87 bc 00 00 00    	ja     0x10044f39
10044e7d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10044e84:	00 
10044e85:	0f 2f c1             	comiss xmm0,xmm1
10044e88:	0f 87 ab 00 00 00    	ja     0x10044f39
10044e8e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10044e95:	0f 85 9e 00 00 00    	jne    0x10044f39
10044e9b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10044ea2:	0f 85 91 00 00 00    	jne    0x10044f39
10044ea8:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10044eaf:	0f 85 84 00 00 00    	jne    0x10044f39
10044eb5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10044ebb:	0f 57 c0             	xorps  xmm0,xmm0
10044ebe:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
10044ec5:	73 72                	jae    0x10044f39
10044ec7:	8b 01                	mov    eax,DWORD PTR [ecx]
10044ec9:	51                   	push   ecx
10044eca:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
10044ed1:	ff 50 08             	call   DWORD PTR [eax+0x8]
10044ed4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044eda:	8b ce                	mov    ecx,esi
10044edc:	6a 00                	push   0x0
10044ede:	6a 01                	push   0x1
10044ee0:	c7 40 78 40 8b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8b40
10044ee7:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10044eee:	8b 06                	mov    eax,DWORD PTR [esi]
10044ef0:	74 04                	je     0x10044ef6
10044ef2:	6a 1a                	push   0x1a
10044ef4:	eb 02                	jmp    0x10044ef8
10044ef6:	6a 1b                	push   0x1b
10044ef8:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10044efe:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10044f04:	6a 00                	push   0x0
10044f06:	68 98 03 1b 10       	push   0x101b0398
10044f0b:	e8 30 53 0a 00       	call   0x100ea240
10044f10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044f15:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044f19:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10044f20:	10 
10044f21:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10044f28:	00 
10044f29:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10044f30:	00 
10044f31:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10044f38:	00 
10044f39:	5e                   	pop    esi
10044f3a:	c3                   	ret
