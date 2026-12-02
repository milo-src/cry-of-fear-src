
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101132e0 <.text+0x1122e0>:
101132e0:	55                   	push   ebp
101132e1:	8b ec                	mov    ebp,esp
101132e3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
101132e6:	83 ec 0c             	sub    esp,0xc
101132e9:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
101132ec:	8b 82 a8 01 00 00    	mov    eax,DWORD PTR [edx+0x1a8]
101132f2:	a8 20                	test   al,0x20
101132f4:	74 7c                	je     0x10113372
101132f6:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
101132fb:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10113302:	10 
10113303:	f3 0f 11 42 10       	movss  DWORD PTR [edx+0x10],xmm0
10113308:	a9 00 02 00 00       	test   eax,0x200
1011330d:	74 0b                	je     0x1011331a
1011330f:	25 ff fd ff ff       	and    eax,0xfffffdff
10113314:	89 82 a8 01 00 00    	mov    DWORD PTR [edx+0x1a8],eax
1011331a:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1011331d:	51                   	push   ecx
1011331e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10113325:	f3 0f 10 90 fc 01 00 	movss  xmm2,DWORD PTR [eax+0x1fc]
1011332c:	00 
1011332d:	f3 0f 10 58 44       	movss  xmm3,DWORD PTR [eax+0x44]
10113332:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
10113337:	f3 0f 10 40 4c       	movss  xmm0,DWORD PTR [eax+0x4c]
1011333c:	f3 0f 59 c2          	mulss  xmm0,xmm2
10113340:	f3 0f 59 da          	mulss  xmm3,xmm2
10113344:	f3 0f 59 ca          	mulss  xmm1,xmm2
10113348:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1011334d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10113350:	0f 14 d9             	unpcklps xmm3,xmm1
10113353:	66 0f d6 5a 20       	movq   QWORD PTR [edx+0x20],xmm3
10113358:	89 42 28             	mov    DWORD PTR [edx+0x28],eax
1011335b:	f3 0f 10 81 50 01 00 	movss  xmm0,DWORD PTR [ecx+0x150]
10113362:	00 
10113363:	f3 0f 58 42 28       	addss  xmm0,DWORD PTR [edx+0x28]
10113368:	f3 0f 11 42 28       	movss  DWORD PTR [edx+0x28],xmm0
1011336d:	8b 01                	mov    eax,DWORD PTR [ecx]
1011336f:	ff 50 08             	call   DWORD PTR [eax+0x8]
10113372:	8b e5                	mov    esp,ebp
10113374:	5d                   	pop    ebp
10113375:	c2 04 00             	ret    0x4
