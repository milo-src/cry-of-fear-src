
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003eb10 <.text+0x3db10>:
1003eb10:	56                   	push   esi
1003eb11:	8b f1                	mov    esi,ecx
1003eb13:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003eb19:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003eb1c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003eb22:	6a 00                	push   0x0
1003eb24:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
1003eb2a:	6a 08                	push   0x8
1003eb2c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003eb32:	6a 01                	push   0x1
1003eb34:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003eb3a:	83 c4 14             	add    esp,0x14
1003eb3d:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003eb43:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003eb49:	8b ce                	mov    ecx,esi
1003eb4b:	6a 00                	push   0x0
1003eb4d:	6a 01                	push   0x1
1003eb4f:	6a 00                	push   0x0
1003eb51:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
1003eb58:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003eb5b:	c6 86 fa 01 00 00 00 	mov    BYTE PTR [esi+0x1fa],0x0
1003eb62:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
1003eb69:	c7 80 60 01 00 00 00 	mov    DWORD PTR [eax+0x160],0x0
1003eb70:	00 00 00 
1003eb73:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003eb76:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1003eb7d:	00 00 00 
1003eb80:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003eb83:	c7 80 b8 01 00 00 00 	mov    DWORD PTR [eax+0x1b8],0x0
1003eb8a:	00 00 00 
1003eb8d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003eb90:	c7 80 08 02 00 00 00 	mov    DWORD PTR [eax+0x208],0x0
1003eb97:	00 00 00 
1003eb9a:	8b 06                	mov    eax,DWORD PTR [esi]
1003eb9c:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003eba2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003eba7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ebab:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ebb1:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003ebb4:	f2 0f 58 05 b8 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b8
1003ebbb:	10 
1003ebbc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003ebc0:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003ebc7:	00 
1003ebc8:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003ebcf:	00 
1003ebd0:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003ebd7:	00 
1003ebd8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003ebdf:	00 
1003ebe0:	5e                   	pop    esi
1003ebe1:	c3                   	ret
