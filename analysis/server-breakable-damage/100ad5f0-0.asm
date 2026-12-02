
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad5f0 <.text+0xac5f0>:
100ad5f0:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100ad5f3:	66 0f 6e 81 0c 01 00 	movd   xmm0,DWORD PTR [ecx+0x10c]
100ad5fa:	00 
100ad5fb:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ad5fe:	f3 0f 10 8a 50 01 00 	movss  xmm1,DWORD PTR [edx+0x150]
100ad605:	00 
100ad606:	f3 0f 58 0d fc 1e 1a 	addss  xmm1,DWORD PTR ds:0x101a1efc
100ad60d:	10 
100ad60e:	f3 0f 5d c8          	minss  xmm1,xmm0
100ad612:	f3 0f 2c c1          	cvttss2si eax,xmm1
100ad616:	66 0f 6e c0          	movd   xmm0,eax
100ad61a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ad61d:	f3 0f 11 82 50 01 00 	movss  DWORD PTR [edx+0x150],xmm0
100ad624:	00 
100ad625:	66 0f 6e 81 0c 01 00 	movd   xmm0,DWORD PTR [ecx+0x10c]
100ad62c:	00 
100ad62d:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100ad630:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ad633:	0f 2f 82 50 01 00 00 	comiss xmm0,DWORD PTR [edx+0x150]
100ad63a:	76 0e                	jbe    0x100ad64a
100ad63c:	8b 01                	mov    eax,DWORD PTR [ecx]
100ad63e:	51                   	push   ecx
100ad63f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ad646:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ad649:	c3                   	ret
100ad64a:	8b 81 10 01 00 00    	mov    eax,DWORD PTR [ecx+0x110]
100ad650:	89 82 4c 01 00 00    	mov    DWORD PTR [edx+0x14c],eax
100ad656:	c3                   	ret
