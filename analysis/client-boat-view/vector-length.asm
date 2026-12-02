
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094510 <.text+0x93510>:
10094510:	55                   	push   ebp
10094511:	8b ec                	mov    ebp,esp
10094513:	83 e4 f8             	and    esp,0xfffffff8
10094516:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10094519:	83 ec 08             	sub    esp,0x8
1009451c:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
10094520:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
10094525:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1009452a:	f3 0f 59 d2          	mulss  xmm2,xmm2
1009452e:	f3 0f 59 c0          	mulss  xmm0,xmm0
10094532:	f3 0f 58 15 ec cc 13 	addss  xmm2,DWORD PTR ds:0x1013ccec
10094539:	10 
1009453a:	f3 0f 59 c9          	mulss  xmm1,xmm1
1009453e:	f3 0f 58 d0          	addss  xmm2,xmm0
10094542:	f3 0f 58 d1          	addss  xmm2,xmm1
10094546:	0f 57 c9             	xorps  xmm1,xmm1
10094549:	0f 5a c2             	cvtps2pd xmm0,xmm2
1009454c:	66 0f 2e c8          	ucomisd xmm1,xmm0
10094550:	77 16                	ja     0x10094568
10094552:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10094556:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1009455a:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10094560:	d9 44 24 04          	fld    DWORD PTR [esp+0x4]
10094564:	8b e5                	mov    esp,ebp
10094566:	5d                   	pop    ebp
10094567:	c3                   	ret
10094568:	e8 83 3f 06 00       	call   0x100f84f0
1009456d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10094571:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10094577:	d9 44 24 04          	fld    DWORD PTR [esp+0x4]
1009457b:	8b e5                	mov    esp,ebp
1009457d:	5d                   	pop    ebp
1009457e:	c3                   	ret
