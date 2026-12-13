
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007aa70 <.text+0x79a70>:
1007aa70:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007aa75:	6a 00                	push   0x0
1007aa77:	6a 01                	push   0x1
1007aa79:	6a 02                	push   0x2
1007aa7b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007aa7f:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
1007aa85:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007aa88:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1007aa8f:	10 
1007aa90:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007aa94:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1007aa9b:	00 
1007aa9c:	8b 01                	mov    eax,DWORD PTR [ecx]
1007aa9e:	c7 41 78 00 00 00 00 	mov    DWORD PTR [ecx+0x78],0x0
1007aaa5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007aaab:	c3                   	ret
