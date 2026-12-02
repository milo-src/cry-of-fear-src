
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f6b0 <.text+0x11e6b0>:
1011f6b0:	55                   	push   ebp
1011f6b1:	8b ec                	mov    ebp,esp
1011f6b3:	83 ec 0c             	sub    esp,0xc
1011f6b6:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1011f6b9:	f3 0f 10 1d 50 ef 1b 	movss  xmm3,DWORD PTR ds:0x101bef50
1011f6c0:	10 
1011f6c1:	f3 0f 10 52 08       	movss  xmm2,DWORD PTR [edx+0x8]
1011f6c6:	f3 0f 10 4a 0c       	movss  xmm1,DWORD PTR [edx+0xc]
1011f6cb:	f3 0f 5c d3          	subss  xmm2,xmm3
1011f6cf:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
1011f6d4:	f3 0f 5c cb          	subss  xmm1,xmm3
1011f6d8:	f3 0f 58 05 70 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1370
1011f6df:	10 
1011f6e0:	0f 14 d1             	unpcklps xmm2,xmm1
1011f6e3:	66 0f d6 92 c4 00 00 	movq   QWORD PTR [edx+0xc4],xmm2
1011f6ea:	00 
1011f6eb:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1011f6f0:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1011f6f3:	89 82 cc 00 00 00    	mov    DWORD PTR [edx+0xcc],eax
1011f6f9:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1011f6fc:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
1011f701:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
1011f706:	f3 0f 58 d3          	addss  xmm2,xmm3
1011f70a:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1011f70f:	f3 0f 58 cb          	addss  xmm1,xmm3
1011f713:	f3 0f 58 05 e4 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ee4
1011f71a:	10 
1011f71b:	0f 14 d1             	unpcklps xmm2,xmm1
1011f71e:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1011f723:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1011f726:	66 0f d6 91 d0 00 00 	movq   QWORD PTR [ecx+0xd0],xmm2
1011f72d:	00 
1011f72e:	89 81 d8 00 00 00    	mov    DWORD PTR [ecx+0xd8],eax
1011f734:	8b e5                	mov    esp,ebp
1011f736:	5d                   	pop    ebp
1011f737:	c3                   	ret
