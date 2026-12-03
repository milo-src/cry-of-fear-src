
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10091790 <.text+0x90790>:
10091790:	55                   	push   ebp
10091791:	8b ec                	mov    ebp,esp
10091793:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10091796:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
10091799:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1009179c:	f3 0f 10 49 04       	movss  xmm1,DWORD PTR [ecx+0x4]
100917a1:	f3 0f 59 4a 04       	mulss  xmm1,DWORD PTR [edx+0x4]
100917a6:	f3 0f 10 02          	movss  xmm0,DWORD PTR [edx]
100917aa:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
100917ae:	f3 0f 58 c8          	addss  xmm1,xmm0
100917b2:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100917b7:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
100917bc:	f3 0f 58 c8          	addss  xmm1,xmm0
100917c0:	f3 0f 58 49 0c       	addss  xmm1,DWORD PTR [ecx+0xc]
100917c5:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
100917c9:	f3 0f 10 49 10       	movss  xmm1,DWORD PTR [ecx+0x10]
100917ce:	f3 0f 59 0a          	mulss  xmm1,DWORD PTR [edx]
100917d2:	f3 0f 10 41 14       	movss  xmm0,DWORD PTR [ecx+0x14]
100917d7:	f3 0f 59 42 04       	mulss  xmm0,DWORD PTR [edx+0x4]
100917dc:	f3 0f 58 c8          	addss  xmm1,xmm0
100917e0:	f3 0f 10 41 18       	movss  xmm0,DWORD PTR [ecx+0x18]
100917e5:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
100917ea:	f3 0f 58 c8          	addss  xmm1,xmm0
100917ee:	f3 0f 58 49 1c       	addss  xmm1,DWORD PTR [ecx+0x1c]
100917f3:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100917f8:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
100917fd:	f3 0f 10 49 20       	movss  xmm1,DWORD PTR [ecx+0x20]
10091802:	f3 0f 59 0a          	mulss  xmm1,DWORD PTR [edx]
10091806:	f3 0f 59 42 04       	mulss  xmm0,DWORD PTR [edx+0x4]
1009180b:	f3 0f 58 c8          	addss  xmm1,xmm0
1009180f:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
10091814:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
10091819:	f3 0f 58 c8          	addss  xmm1,xmm0
1009181d:	f3 0f 58 49 2c       	addss  xmm1,DWORD PTR [ecx+0x2c]
10091822:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10091827:	5d                   	pop    ebp
10091828:	c3                   	ret
