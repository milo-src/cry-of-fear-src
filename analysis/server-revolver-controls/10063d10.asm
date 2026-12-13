
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063d10 <.text+0x62d10>:
10063d10:	55                   	push   ebp
10063d11:	8b ec                	mov    ebp,esp
10063d13:	83 ec 0c             	sub    esp,0xc
10063d16:	56                   	push   esi
10063d17:	8b f1                	mov    esi,ecx
10063d19:	6a 00                	push   0x0
10063d1b:	6a 01                	push   0x1
10063d1d:	6a 02                	push   0x2
10063d1f:	8b 06                	mov    eax,DWORD PTR [esi]
10063d21:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10063d27:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10063d2c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10063d30:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10063d36:	0f 5a c0             	cvtps2pd xmm0,xmm0
10063d39:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10063d40:	10 
10063d41:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10063d45:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10063d4c:	00 
10063d4d:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10063d54:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10063d5b:	74 7c                	je     0x10063dd9
10063d5d:	6a 00                	push   0x0
10063d5f:	68 ff 00 00 00       	push   0xff
10063d64:	83 ec 08             	sub    esp,0x8
10063d67:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10063d6e:	00 00 00 
10063d71:	8d 45 f4             	lea    eax,[ebp-0xc]
10063d74:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10063d7b:	00 00 00 
10063d7e:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10063d85:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10063d8c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10063d93:	00 
10063d94:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10063d9b:	50                   	push   eax
10063d9c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10063da2:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
10063da9:	e8 52 5e 0b 00       	call   0x10119c00
10063dae:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10063db4:	83 c4 18             	add    esp,0x18
10063db7:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10063dba:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
10063dc1:	00 
10063dc2:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
10063dc9:	9f                   	lahf
10063dca:	f6 c4 44             	test   ah,0x44
10063dcd:	7a 0a                	jp     0x10063dd9
10063dcf:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
10063dd6:	00 00 00 
10063dd9:	5e                   	pop    esi
10063dda:	8b e5                	mov    esp,ebp
10063ddc:	5d                   	pop    ebp
10063ddd:	c3                   	ret
