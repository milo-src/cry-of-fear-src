
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ae20 <.text+0x39e20>:
1003ae20:	56                   	push   esi
1003ae21:	8b f1                	mov    esi,ecx
1003ae23:	6a 00                	push   0x0
1003ae25:	6a 01                	push   0x1
1003ae27:	6a 03                	push   0x3
1003ae29:	8b 06                	mov    eax,DWORD PTR [esi]
1003ae2b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ae31:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ae36:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ae3a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ae40:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003ae43:	5e                   	pop    esi
1003ae44:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1003ae4b:	10 
1003ae4c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003ae50:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003ae57:	00 
1003ae58:	c3                   	ret
