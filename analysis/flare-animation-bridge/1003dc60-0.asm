
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003dc60 <.text+0x3cc60>:
1003dc60:	56                   	push   esi
1003dc61:	8b f1                	mov    esi,ecx
1003dc63:	6a 00                	push   0x0
1003dc65:	6a 01                	push   0x1
1003dc67:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dc6a:	8b 16                	mov    edx,DWORD PTR [esi]
1003dc6c:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003dc73:	75 5e                	jne    0x1003dcd3
1003dc75:	6a 07                	push   0x7
1003dc77:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1003dc7d:	8b 06                	mov    eax,DWORD PTR [esi]
1003dc7f:	51                   	push   ecx
1003dc80:	8b ce                	mov    ecx,esi
1003dc82:	c7 04 24 66 66 66 3f 	mov    DWORD PTR [esp],0x3f666666
1003dc89:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003dc8c:	c7 46 78 10 f1 03 10 	mov    DWORD PTR [esi+0x78],0x1003f110
1003dc93:	c6 86 f8 01 00 00 01 	mov    BYTE PTR [esi+0x1f8],0x1
1003dc9a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003dc9f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003dca3:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003dcaa:	10 
1003dcab:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dcb1:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003dcb8:	00 
1003dcb9:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003dcc0:	00 
1003dcc1:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003dcc8:	00 
1003dcc9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003dcd0:	00 
1003dcd1:	5e                   	pop    esi
1003dcd2:	c3                   	ret
1003dcd3:	6a 06                	push   0x6
1003dcd5:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1003dcdb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003dce0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003dce4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dcea:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003dced:	5e                   	pop    esi
1003dcee:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1003dcf5:	10 
1003dcf6:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003dcfa:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003dd01:	00 
1003dd02:	c3                   	ret
