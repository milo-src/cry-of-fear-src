
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005cd20 <.text+0x5bd20>:
1005cd20:	56                   	push   esi
1005cd21:	8b f1                	mov    esi,ecx
1005cd23:	6a 00                	push   0x0
1005cd25:	6a 01                	push   0x1
1005cd27:	6a 02                	push   0x2
1005cd29:	8b 06                	mov    eax,DWORD PTR [esi]
1005cd2b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005cd31:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cd36:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005cd3a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005cd40:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005cd43:	5e                   	pop    esi
1005cd44:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1005cd4b:	10 
1005cd4c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005cd50:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1005cd57:	00 
1005cd58:	c3                   	ret
