
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026d70 <.text+0x25d70>:
10026d70:	56                   	push   esi
10026d71:	8b f1                	mov    esi,ecx
10026d73:	6a 00                	push   0x0
10026d75:	6a 01                	push   0x1
10026d77:	6a 02                	push   0x2
10026d79:	8b 06                	mov    eax,DWORD PTR [esi]
10026d7b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026d81:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026d86:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10026d8a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026d90:	0f 5a c0             	cvtps2pd xmm0,xmm0
10026d93:	5e                   	pop    esi
10026d94:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10026d9b:	10 
10026d9c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10026da0:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10026da7:	00 
10026da8:	c3                   	ret
