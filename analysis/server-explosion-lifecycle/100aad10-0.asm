
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aad10 <.text+0xa9d10>:
100aad10:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100aad13:	f3 0f 10 0d e0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee0
100aad1a:	10 
100aad1b:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100aad22:	00 00 00 
100aad25:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100aad28:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
100aad2f:	00 00 00 
100aad32:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100aad35:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
100aad3c:	00 00 00 
100aad3f:	8b 81 68 03 00 00    	mov    eax,DWORD PTR [ecx+0x368]
100aad45:	83 e8 32             	sub    eax,0x32
100aad48:	66 0f 6e c0          	movd   xmm0,eax
100aad4c:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100aad50:	f2 0f 59 05 00 94 1b 	mulsd  xmm0,QWORD PTR ds:0x101b9400
100aad57:	10 
100aad58:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100aad5c:	f3 0f 5f c8          	maxss  xmm1,xmm0
100aad60:	f3 0f 2c c1          	cvttss2si eax,xmm1
100aad64:	89 81 6c 03 00 00    	mov    DWORD PTR [ecx+0x36c],eax
100aad6a:	c3                   	ret
