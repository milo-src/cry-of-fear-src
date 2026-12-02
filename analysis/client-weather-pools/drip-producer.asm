
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10073610 <.text+0x72610>:
10073610:	55                   	push   ebp
10073611:	8b ec                	mov    ebp,esp
10073613:	83 ec 0c             	sub    esp,0xc
10073616:	f3 0f 10 05 a4 95 55 	movss  xmm0,DWORD PTR ds:0x105595a4
1007361d:	10 
1007361e:	f3 0f 58 05 a0 95 55 	addss  xmm0,DWORD PTR ds:0x105595a0
10073625:	10 
10073626:	56                   	push   esi
10073627:	57                   	push   edi
10073628:	8b f9                	mov    edi,ecx
1007362a:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1007362f:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10073635:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1007363a:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1007363d:	0f 2f 45 f8          	comiss xmm0,DWORD PTR [ebp-0x8]
10073641:	0f 86 b9 00 00 00    	jbe    0x10073700
10073647:	83 3d 6c 50 54 10 03 	cmp    DWORD PTR ds:0x1054506c,0x3
1007364e:	0f 8d ac 00 00 00    	jge    0x10073700
10073654:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1007365a:	85 c0                	test   eax,eax
1007365c:	0f 84 9e 00 00 00    	je     0x10073700
10073662:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10073668:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1007366b:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10073670:	0f 2f 05 a8 95 55 10 	comiss xmm0,DWORD PTR ds:0x105595a8
10073677:	0f 86 83 00 00 00    	jbe    0x10073700
1007367d:	ff 05 ac 95 55 10    	inc    DWORD PTR ds:0x105595ac
10073683:	51                   	push   ecx
10073684:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007368b:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
10073691:	83 ec 0c             	sub    esp,0xc
10073694:	8b d4                	mov    edx,esp
10073696:	8b 88 48 0b 00 00    	mov    ecx,DWORD PTR [eax+0xb48]
1007369c:	89 0a                	mov    DWORD PTR [edx],ecx
1007369e:	8b 88 4c 0b 00 00    	mov    ecx,DWORD PTR [eax+0xb4c]
100736a4:	89 4a 04             	mov    DWORD PTR [edx+0x4],ecx
100736a7:	8b 80 50 0b 00 00    	mov    eax,DWORD PTR [eax+0xb50]
100736ad:	89 42 08             	mov    DWORD PTR [edx+0x8],eax
100736b0:	e8 4b 1f 01 00       	call   0x10085600
100736b5:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100736bb:	66 0f 6e 05 ac 95 55 	movd   xmm0,DWORD PTR ds:0x105595ac
100736c2:	10 
100736c3:	83 c4 08             	add    esp,0x8
100736c6:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100736ca:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100736d1:	3e 
100736d2:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100736d9:	dd 5d f4             	fstp   QWORD PTR [ebp-0xc]
100736dc:	f2 0f 59 05 40 ee 13 	mulsd  xmm0,QWORD PTR ds:0x1013ee40
100736e3:	10 
100736e4:	f2 0f 58 45 f4       	addsd  xmm0,QWORD PTR [ebp-0xc]
100736e9:	f2 0f 11 45 f4       	movsd  QWORD PTR [ebp-0xc],xmm0
100736ee:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
100736f4:	dc 45 f4             	fadd   QWORD PTR [ebp-0xc]
100736f7:	83 c4 08             	add    esp,0x8
100736fa:	d9 1d a8 95 55 10    	fstp   DWORD PTR ds:0x105595a8
