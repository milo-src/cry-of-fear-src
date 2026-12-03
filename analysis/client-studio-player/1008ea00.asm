
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008ea00 <.text+0x8da00>:
1008ea00:	55                   	push   ebp
1008ea01:	8b ec                	mov    ebp,esp
1008ea03:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1008ea06:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
1008ea09:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008ea0d:	f3 0f 59 05 e8 ee 13 	mulss  xmm0,DWORD PTR ds:0x1013eee8
1008ea14:	10 
1008ea15:	f3 0f 2c c0          	cvttss2si eax,xmm0
1008ea19:	89 02                	mov    DWORD PTR [edx],eax
1008ea1b:	66 0f 6e d0          	movd   xmm2,eax
1008ea1f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008ea22:	0f 5b d2             	cvtdq2ps xmm2,xmm2
1008ea25:	f3 0f 10 a0 88 00 00 	movss  xmm4,DWORD PTR [eax+0x88]
1008ea2c:	00 
1008ea2d:	0f 2f e2             	comiss xmm4,xmm2
1008ea30:	76 28                	jbe    0x1008ea5a
1008ea32:	0f 5a c4             	cvtps2pd xmm0,xmm4
1008ea35:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1008ea39:	f2 0f 5e 05 c0 68 14 	divsd  xmm0,QWORD PTR ds:0x101468c0
1008ea40:	10 
1008ea41:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008ea44:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008ea48:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008ea4c:	f3 0f 11 01          	movss  DWORD PTR [ecx],xmm0
1008ea50:	c7 02 00 00 00 00    	mov    DWORD PTR [edx],0x0
1008ea56:	5d                   	pop    ebp
1008ea57:	c2 0c 00             	ret    0xc
1008ea5a:	f3 0f 10 98 90 00 00 	movss  xmm3,DWORD PTR [eax+0x90]
1008ea61:	00 
1008ea62:	0f 2f d3             	comiss xmm2,xmm3
1008ea65:	76 28                	jbe    0x1008ea8f
1008ea67:	0f 5a c3             	cvtps2pd xmm0,xmm3
1008ea6a:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1008ea6e:	f2 0f 5e 05 c0 68 14 	divsd  xmm0,QWORD PTR ds:0x101468c0
1008ea75:	10 
1008ea76:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008ea79:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008ea7d:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008ea81:	f3 0f 11 01          	movss  DWORD PTR [ecx],xmm0
1008ea85:	c7 02 ff 00 00 00    	mov    DWORD PTR [edx],0xff
1008ea8b:	5d                   	pop    ebp
1008ea8c:	c2 0c 00             	ret    0xc
1008ea8f:	f2 0f 10 05 48 ee 13 	movsd  xmm0,QWORD PTR ds:0x1013ee48
1008ea96:	10 
1008ea97:	f3 0f 5c dc          	subss  xmm3,xmm4
1008ea9b:	0f 5a cb             	cvtps2pd xmm1,xmm3
1008ea9e:	66 0f 2f c1          	comisd xmm0,xmm1
1008eaa2:	76 11                	jbe    0x1008eab5
1008eaa4:	b8 7f 00 00 00       	mov    eax,0x7f
1008eaa9:	89 02                	mov    DWORD PTR [edx],eax
1008eaab:	c7 01 00 00 00 00    	mov    DWORD PTR [ecx],0x0
1008eab1:	5d                   	pop    ebp
1008eab2:	c2 0c 00             	ret    0xc
1008eab5:	f3 0f 5c d4          	subss  xmm2,xmm4
1008eab9:	f3 0f 59 15 48 f5 13 	mulss  xmm2,DWORD PTR ds:0x1013f548
1008eac0:	10 
1008eac1:	f3 0f 5e d3          	divss  xmm2,xmm3
1008eac5:	f3 0f 2c c2          	cvttss2si eax,xmm2
1008eac9:	89 02                	mov    DWORD PTR [edx],eax
1008eacb:	c7 01 00 00 00 00    	mov    DWORD PTR [ecx],0x0
1008ead1:	5d                   	pop    ebp
1008ead2:	c2 0c 00             	ret    0xc
