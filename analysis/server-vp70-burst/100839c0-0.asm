
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100839c0 <.text+0x829c0>:
100839c0:	56                   	push   esi
100839c1:	8b f1                	mov    esi,ecx
100839c3:	6a 00                	push   0x0
100839c5:	6a 01                	push   0x1
100839c7:	6a 03                	push   0x3
100839c9:	8b 06                	mov    eax,DWORD PTR [esi]
100839cb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100839d1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100839d6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100839da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100839e0:	0f 5a c0             	cvtps2pd xmm0,xmm0
100839e3:	5e                   	pop    esi
100839e4:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
100839eb:	10 
100839ec:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100839f0:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100839f7:	00 
100839f8:	c3                   	ret
