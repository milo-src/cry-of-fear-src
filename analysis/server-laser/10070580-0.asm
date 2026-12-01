
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070580 <.text+0x6f580>:
10070580:	55                   	push   ebp
10070581:	8b ec                	mov    ebp,esp
10070583:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10070586:	66 0f 6e 45 0c       	movd   xmm0,DWORD PTR [ebp+0xc]
1007058b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1007058e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10070591:	89 82 4c 01 00 00    	mov    DWORD PTR [edx+0x14c],eax
10070597:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1007059a:	f3 0f 11 80 54 01 00 	movss  DWORD PTR [eax+0x154],xmm0
100705a1:	00 
100705a2:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100705a5:	66 0f 6e 45 10       	movd   xmm0,DWORD PTR [ebp+0x10]
100705aa:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100705ad:	f3 0f 11 80 58 01 00 	movss  DWORD PTR [eax+0x158],xmm0
100705b4:	00 
100705b5:	66 0f 6e 45 14       	movd   xmm0,DWORD PTR [ebp+0x14]
100705ba:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100705bd:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100705c0:	f3 0f 11 80 5c 01 00 	movss  DWORD PTR [eax+0x15c],xmm0
100705c7:	00 
100705c8:	66 0f 6e 45 18       	movd   xmm0,DWORD PTR [ebp+0x18]
100705cd:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100705d0:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100705d3:	f3 0f 11 80 50 01 00 	movss  DWORD PTR [eax+0x150],xmm0
100705da:	00 
100705db:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100705de:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
100705e1:	89 81 60 01 00 00    	mov    DWORD PTR [ecx+0x160],eax
100705e7:	5d                   	pop    ebp
100705e8:	c2 18 00             	ret    0x18
