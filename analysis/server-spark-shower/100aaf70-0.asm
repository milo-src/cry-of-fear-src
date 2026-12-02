
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aaf70 <.text+0xa9f70>:
100aaf70:	55                   	push   ebp
100aaf71:	8b ec                	mov    ebp,esp
100aaf73:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100aaf76:	83 ec 0c             	sub    esp,0xc
100aaf79:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x200
100aaf80:	02 00 00 
100aaf83:	f3 0f 10 5a 20       	movss  xmm3,DWORD PTR [edx+0x20]
100aaf88:	f3 0f 10 52 24       	movss  xmm2,DWORD PTR [edx+0x24]
100aaf8d:	f3 0f 10 42 28       	movss  xmm0,DWORD PTR [edx+0x28]
100aaf92:	74 0a                	je     0x100aaf9e
100aaf94:	f3 0f 10 0d cc 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dcc
100aaf9b:	10 
100aaf9c:	eb 08                	jmp    0x100aafa6
100aaf9e:	f3 0f 10 0d 24 ac 1c 	movss  xmm1,DWORD PTR ds:0x101cac24
100aafa5:	10 
100aafa6:	f3 0f 59 c1          	mulss  xmm0,xmm1
100aafaa:	f3 0f 59 d1          	mulss  xmm2,xmm1
100aafae:	f3 0f 59 d9          	mulss  xmm3,xmm1
100aafb2:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100aafb7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100aafba:	0f 14 da             	unpcklps xmm3,xmm2
100aafbd:	66 0f d6 5a 20       	movq   QWORD PTR [edx+0x20],xmm3
100aafc2:	89 42 28             	mov    DWORD PTR [edx+0x28],eax
100aafc5:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100aafc8:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
100aafcd:	f3 0f 10 48 20       	movss  xmm1,DWORD PTR [eax+0x20]
100aafd2:	f3 0f 59 c0          	mulss  xmm0,xmm0
100aafd6:	f3 0f 59 c9          	mulss  xmm1,xmm1
100aafda:	f3 0f 58 c8          	addss  xmm1,xmm0
100aafde:	f3 0f 10 05 e0 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1ee0
100aafe5:	10 
100aafe6:	0f 2f c1             	comiss xmm0,xmm1
100aafe9:	76 0a                	jbe    0x100aaff5
100aafeb:	c7 80 fc 01 00 00 00 	mov    DWORD PTR [eax+0x1fc],0x0
100aaff2:	00 00 00 
100aaff5:	8b e5                	mov    esp,ebp
100aaff7:	5d                   	pop    ebp
100aaff8:	c2 04 00             	ret    0x4
