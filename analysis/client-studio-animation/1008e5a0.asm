
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e5a0 <.text+0x8d5a0>:
1008e5a0:	55                   	push   ebp
1008e5a1:	8b ec                	mov    ebp,esp
1008e5a3:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
1008e5a6:	8b 82 04 03 00 00    	mov    eax,DWORD PTR [edx+0x304]
1008e5ac:	83 f8 0f             	cmp    eax,0xf
1008e5af:	0f 8c 26 01 00 00    	jl     0x1008e6db
1008e5b5:	83 f8 10             	cmp    eax,0x10
1008e5b8:	7e 6e                	jle    0x1008e628
1008e5ba:	83 f8 12             	cmp    eax,0x12
1008e5bd:	0f 85 18 01 00 00    	jne    0x1008e6db
1008e5c3:	f3 0f 10 82 0c 03 00 	movss  xmm0,DWORD PTR [edx+0x30c]
1008e5ca:	00 
1008e5cb:	f2 0f 10 49 08       	movsd  xmm1,QWORD PTR [ecx+0x8]
1008e5d0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008e5d3:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1008e5d6:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008e5da:	f2 0f 59 0d 60 98 14 	mulsd  xmm1,QWORD PTR ds:0x10149860
1008e5e1:	10 
1008e5e2:	f2 0f 58 0d c0 ee 13 	addsd  xmm1,QWORD PTR ds:0x1013eec0
1008e5e9:	10 
1008e5ea:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008e5ee:	f3 0f 10 0d e0 e3 13 	movss  xmm1,DWORD PTR ds:0x1013e3e0
1008e5f5:	10 
1008e5f6:	f3 0f 5d c8          	minss  xmm1,xmm0
1008e5fa:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1008e5ff:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008e603:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1008e608:	f3 0f 10 40 14       	movss  xmm0,DWORD PTR [eax+0x14]
1008e60d:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008e611:	f3 0f 11 40 14       	movss  DWORD PTR [eax+0x14],xmm0
1008e616:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
1008e61b:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008e61f:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
1008e624:	5d                   	pop    ebp
1008e625:	c2 08 00             	ret    0x8
1008e628:	6a 31                	push   0x31
1008e62a:	6a 00                	push   0x0
1008e62c:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1008e632:	83 c4 08             	add    esp,0x8
1008e635:	85 c0                	test   eax,eax
1008e637:	75 4d                	jne    0x1008e686
1008e639:	56                   	push   esi
1008e63a:	6a 01                	push   0x1
1008e63c:	50                   	push   eax
1008e63d:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1008e643:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
1008e646:	83 c4 08             	add    esp,0x8
1008e649:	83 f8 01             	cmp    eax,0x1
1008e64c:	b9 02 00 00 00       	mov    ecx,0x2
1008e651:	0f 44 c1             	cmove  eax,ecx
1008e654:	c1 e0 04             	shl    eax,0x4
1008e657:	03 f0                	add    esi,eax
1008e659:	56                   	push   esi
1008e65a:	83 ec 08             	sub    esp,0x8
1008e65d:	c7 44 24 04 b6 f3 bd 	mov    DWORD PTR [esp+0x4],0x3fbdf3b6
1008e664:	3f 
1008e665:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008e66c:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1008e672:	83 c4 04             	add    esp,0x4
1008e675:	d9 1c 24             	fstp   DWORD PTR [esp]
1008e678:	56                   	push   esi
1008e679:	e8 02 62 00 00       	call   0x10094880
1008e67e:	83 c4 0c             	add    esp,0xc
1008e681:	5e                   	pop    esi
1008e682:	5d                   	pop    ebp
1008e683:	c2 08 00             	ret    0x8
1008e686:	6a 31                	push   0x31
1008e688:	6a 00                	push   0x0
1008e68a:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1008e690:	83 c4 08             	add    esp,0x8
1008e693:	85 c0                	test   eax,eax
1008e695:	75 44                	jne    0x1008e6db
1008e697:	6a 01                	push   0x1
1008e699:	50                   	push   eax
1008e69a:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1008e6a0:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1008e6a7:	41 
1008e6a8:	c7 04 24 00 00 20 c1 	mov    DWORD PTR [esp],0xc1200000
1008e6af:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1008e6b5:	6a 02                	push   0x2
1008e6b7:	6a 00                	push   0x0
1008e6b9:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1008e6bc:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1008e6c2:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1008e6c5:	83 c4 10             	add    esp,0x10
1008e6c8:	03 c0                	add    eax,eax
1008e6ca:	f3 0f 10 44 c1 0c    	movss  xmm0,DWORD PTR [ecx+eax*8+0xc]
1008e6d0:	f3 0f 58 45 08       	addss  xmm0,DWORD PTR [ebp+0x8]
1008e6d5:	f3 0f 11 44 c1 0c    	movss  DWORD PTR [ecx+eax*8+0xc],xmm0
1008e6db:	5d                   	pop    ebp
1008e6dc:	c2 08 00             	ret    0x8
