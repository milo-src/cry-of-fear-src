
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10067d80 <.text+0x66d80>:
10067d80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067d85:	56                   	push   esi
10067d86:	8b f1                	mov    esi,ecx
10067d88:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10067d8c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10067d93:	00 
10067d94:	0f 2f c1             	comiss xmm0,xmm1
10067d97:	0f 87 a7 00 00 00    	ja     0x10067e44
10067d9d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10067da4:	00 
10067da5:	0f 2f c1             	comiss xmm0,xmm1
10067da8:	0f 87 96 00 00 00    	ja     0x10067e44
10067dae:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
10067db5:	00 
10067db6:	0f 2f c1             	comiss xmm0,xmm1
10067db9:	0f 87 85 00 00 00    	ja     0x10067e44
10067dbf:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10067dc6:	75 7c                	jne    0x10067e44
10067dc8:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10067dcf:	75 73                	jne    0x10067e44
10067dd1:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
10067dd8:	75 6a                	jne    0x10067e44
10067dda:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10067de0:	0f 57 c0             	xorps  xmm0,xmm0
10067de3:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
10067dea:	73 58                	jae    0x10067e44
10067dec:	8b 01                	mov    eax,DWORD PTR [ecx]
10067dee:	51                   	push   ecx
10067def:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
10067df6:	ff 50 08             	call   DWORD PTR [eax+0x8]
10067df9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067dff:	8b ce                	mov    ecx,esi
10067e01:	6a 00                	push   0x0
10067e03:	6a 01                	push   0x1
10067e05:	6a 0c                	push   0xc
10067e07:	c7 40 78 40 8b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8b40
10067e0e:	8b 06                	mov    eax,DWORD PTR [esi]
10067e10:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10067e16:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10067e1c:	6a 00                	push   0x0
10067e1e:	68 28 78 1b 10       	push   0x101b7828
10067e23:	e8 18 24 08 00       	call   0x100ea240
10067e28:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067e2d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10067e31:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10067e38:	10 
10067e39:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
10067e3d:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
10067e44:	5e                   	pop    esi
10067e45:	c3                   	ret
