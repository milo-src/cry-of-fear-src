
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011934f <.text+0x11834f>:
1011934f:	53                   	push   ebx
10119350:	56                   	push   esi
10119351:	57                   	push   edi
10119352:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
10119358:	be 01 00 00 00       	mov    esi,0x1
1011935d:	39 b7 94 00 00 00    	cmp    DWORD PTR [edi+0x94],esi
10119363:	0f 8e b0 00 00 00    	jle    0x10119419
10119369:	8b 5d 10             	mov    ebx,DWORD PTR [ebp+0x10]
1011936c:	05 88 00 00 00       	add    eax,0x88
10119371:	f2 0f 10 25 48 1e 1a 	movsd  xmm4,QWORD PTR ds:0x101a1e48
10119378:	10 
10119379:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10119380:	83 b8 78 ff ff ff 00 	cmp    DWORD PTR [eax-0x88],0x0
10119387:	75 7e                	jne    0x10119407
10119389:	f6 80 a0 01 00 00 28 	test   BYTE PTR [eax+0x1a0],0x28
10119390:	74 75                	je     0x10119407
10119392:	f3 0f 10 03          	movss  xmm0,DWORD PTR [ebx]
10119396:	f3 0f 5c 00          	subss  xmm0,DWORD PTR [eax]
1011939a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1011939e:	0f 2f c3             	comiss xmm0,xmm3
101193a1:	77 64                	ja     0x10119407
101193a3:	f3 0f 10 53 04       	movss  xmm2,DWORD PTR [ebx+0x4]
101193a8:	f3 0f 5c 50 04       	subss  xmm2,DWORD PTR [eax+0x4]
101193ad:	f3 0f 59 d2          	mulss  xmm2,xmm2
101193b1:	f3 0f 58 d0          	addss  xmm2,xmm0
101193b5:	0f 2f d3             	comiss xmm2,xmm3
101193b8:	77 4d                	ja     0x10119407
101193ba:	f3 0f 10 80 d0 00 00 	movss  xmm0,DWORD PTR [eax+0xd0]
101193c1:	00 
101193c2:	f3 0f 58 80 c4 00 00 	addss  xmm0,DWORD PTR [eax+0xc4]
101193c9:	00 
101193ca:	f3 0f 10 4b 08       	movss  xmm1,DWORD PTR [ebx+0x8]
101193cf:	0f 5a c9             	cvtps2pd xmm1,xmm1
101193d2:	0f 5a c0             	cvtps2pd xmm0,xmm0
101193d5:	f2 0f 59 c4          	mulsd  xmm0,xmm4
101193d9:	f2 0f 5c c8          	subsd  xmm1,xmm0
101193dd:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
101193e1:	f3 0f 59 c0          	mulss  xmm0,xmm0
101193e5:	f3 0f 58 c2          	addss  xmm0,xmm2
101193e9:	0f 2f c3             	comiss xmm0,xmm3
101193ec:	77 19                	ja     0x10119407
101193ee:	8b 50 f4             	mov    edx,DWORD PTR [eax-0xc]
101193f1:	85 d2                	test   edx,edx
101193f3:	74 12                	je     0x10119407
101193f5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
101193f8:	89 14 8f             	mov    DWORD PTR [edi+ecx*4],edx
101193fb:	41                   	inc    ecx
101193fc:	3b 4d 0c             	cmp    ecx,DWORD PTR [ebp+0xc]
101193ff:	7d 18                	jge    0x10119419
10119401:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
10119407:	46                   	inc    esi
10119408:	05 2c 03 00 00       	add    eax,0x32c
1011940d:	3b b7 94 00 00 00    	cmp    esi,DWORD PTR [edi+0x94]
10119413:	0f 8c 67 ff ff ff    	jl     0x10119380
10119419:	5f                   	pop    edi
1011941a:	5e                   	pop    esi
1011941b:	8b c1                	mov    eax,ecx
1011941d:	5b                   	pop    ebx
1011941e:	5d                   	pop    ebp
1011941f:	c3                   	ret
