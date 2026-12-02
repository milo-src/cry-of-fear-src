
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad780 <.text+0xac780>:
100ad780:	55                   	push   ebp
100ad781:	8b ec                	mov    ebp,esp
100ad783:	83 7d 10 00          	cmp    DWORD PTR [ebp+0x10],0x0
100ad787:	75 27                	jne    0x100ad7b0
100ad789:	8b 91 04 01 00 00    	mov    edx,DWORD PTR [ecx+0x104]
100ad78f:	85 d2                	test   edx,edx
100ad791:	7e 31                	jle    0x100ad7c4
100ad793:	8b 01                	mov    eax,DWORD PTR [ecx]
100ad795:	66 0f 6e c2          	movd   xmm0,edx
100ad799:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ad79c:	51                   	push   ecx
100ad79d:	c7 41 78 60 d6 0a 10 	mov    DWORD PTR [ecx+0x78],0x100ad660
100ad7a4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ad7a9:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ad7ac:	5d                   	pop    ebp
100ad7ad:	c2 10 00             	ret    0x10
100ad7b0:	8b 01                	mov    eax,DWORD PTR [ecx]
100ad7b2:	51                   	push   ecx
100ad7b3:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ad7ba:	c7 41 78 60 d6 0a 10 	mov    DWORD PTR [ecx+0x78],0x100ad660
100ad7c1:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ad7c4:	5d                   	pop    ebp
100ad7c5:	c2 10 00             	ret    0x10
