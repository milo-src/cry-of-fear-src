
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10059500 <.text+0x58500>:
10059500:	55                   	push   ebp
10059501:	8b ec                	mov    ebp,esp
10059503:	83 ec 18             	sub    esp,0x18
10059506:	ff 15 a0 26 1b 10    	call   DWORD PTR ds:0x101b26a0
1005950c:	83 f8 01             	cmp    eax,0x1
1005950f:	7f 12                	jg     0x10059523
10059511:	68 78 c4 14 10       	push   0x1014c478
10059516:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1005951c:	83 c4 04             	add    esp,0x4
1005951f:	8b e5                	mov    esp,ebp
10059521:	5d                   	pop    ebp
10059522:	c3                   	ret
10059523:	6a 00                	push   0x0
10059525:	6a 00                	push   0x0
10059527:	8d 45 e8             	lea    eax,[ebp-0x18]
1005952a:	50                   	push   eax
1005952b:	68 f0 95 55 10       	push   0x105595f0
10059530:	ff 15 68 26 1b 10    	call   DWORD PTR ds:0x101b2668
10059536:	f3 0f 10 05 30 c5 14 	movss  xmm0,DWORD PTR ds:0x1014c530
1005953d:	10 
1005953e:	83 c4 10             	add    esp,0x10
10059541:	f3 0f 10 4d e8       	movss  xmm1,DWORD PTR [ebp-0x18]
10059546:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005954a:	6a 00                	push   0x0
1005954c:	6a 01                	push   0x1
1005954e:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10059553:	f3 0f 10 4d ec       	movss  xmm1,DWORD PTR [ebp-0x14]
10059558:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005955c:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10059561:	f3 0f 10 4d f0       	movss  xmm1,DWORD PTR [ebp-0x10]
10059566:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005956a:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
1005956f:	ff 15 a4 26 1b 10    	call   DWORD PTR ds:0x101b26a4
10059575:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1005957a:	83 c4 04             	add    esp,0x4
1005957d:	f3 0f 58 05 d4 95 55 	addss  xmm0,DWORD PTR ds:0x105595d4
10059584:	10 
10059585:	f3 0f 10 55 fc       	movss  xmm2,DWORD PTR [ebp-0x4]
1005958a:	f3 0f 58 15 cc 95 55 	addss  xmm2,DWORD PTR ds:0x105595cc
10059591:	10 
10059592:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
10059597:	f3 0f 58 0d d0 95 55 	addss  xmm1,DWORD PTR ds:0x105595d0
1005959e:	10 
1005959f:	50                   	push   eax
100595a0:	83 ec 0c             	sub    esp,0xc
100595a3:	8b c4                	mov    eax,esp
100595a5:	83 ec 0c             	sub    esp,0xc
100595a8:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
100595ac:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100595b1:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100595b6:	8b c4                	mov    eax,esp
100595b8:	f3 0f 10 05 cc 95 55 	movss  xmm0,DWORD PTR ds:0x105595cc
100595bf:	10 
100595c0:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100595c4:	f3 0f 10 05 d0 95 55 	movss  xmm0,DWORD PTR ds:0x105595d0
100595cb:	10 
100595cc:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100595d1:	f3 0f 10 05 d4 95 55 	movss  xmm0,DWORD PTR ds:0x105595d4
100595d8:	10 
100595d9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100595de:	e8 0d ef ff ff       	call   0x100584f0
100595e3:	83 c4 20             	add    esp,0x20
100595e6:	8b e5                	mov    esp,ebp
100595e8:	5d                   	pop    ebp
100595e9:	c3                   	ret
