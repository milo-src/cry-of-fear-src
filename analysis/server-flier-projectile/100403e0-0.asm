
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100403e0 <.text+0x3f3e0>:
100403e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100403e5:	8b d1                	mov    edx,ecx
100403e7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100403eb:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100403ee:	0f 5a c0             	cvtps2pd xmm0,xmm0
100403f1:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100403f8:	10 
100403f9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100403fd:	f3 0f 11 80 04 01 00 	movss  DWORD PTR [eax+0x104],xmm0
10040404:	00 
10040405:	0f 57 c0             	xorps  xmm0,xmm0
10040408:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
1004040b:	f3 0f 10 89 34 01 00 	movss  xmm1,DWORD PTR [ecx+0x134]
10040412:	00 
10040413:	0f 2e c8             	ucomiss xmm1,xmm0
10040416:	f3 0f 58 0d 90 13 1a 	addss  xmm1,DWORD PTR ds:0x101a1390
1004041d:	10 
1004041e:	9f                   	lahf
1004041f:	f3 0f 11 89 34 01 00 	movss  DWORD PTR [ecx+0x134],xmm1
10040426:	00 
10040427:	f6 c4 44             	test   ah,0x44
1004042a:	7b 25                	jnp    0x10040451
1004042c:	66 0f 6e 8a dc 00 00 	movd   xmm1,DWORD PTR [edx+0xdc]
10040433:	00 
10040434:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10040437:	0f 5b c9             	cvtdq2ps xmm1,xmm1
1004043a:	f3 0f 10 80 34 01 00 	movss  xmm0,DWORD PTR [eax+0x134]
10040441:	00 
10040442:	0f 2f c1             	comiss xmm0,xmm1
10040445:	76 0a                	jbe    0x10040451
10040447:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1004044e:	00 00 00 
10040451:	c3                   	ret
