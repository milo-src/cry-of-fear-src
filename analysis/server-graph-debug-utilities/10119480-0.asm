
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119480 <.text+0x118480>:
10119480:	55                   	push   ebp
10119481:	8b ec                	mov    ebp,esp
10119483:	83 e4 f8             	and    esp,0xfffffff8
10119486:	83 ec 58             	sub    esp,0x58
10119489:	f3 0f 7e 45 0c       	movq   xmm0,QWORD PTR [ebp+0xc]
1011948e:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
10119491:	56                   	push   esi
10119492:	57                   	push   edi
10119493:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10119496:	8d b7 8c 00 00 00    	lea    esi,[edi+0x8c]
1011949c:	66 0f d6 06          	movq   QWORD PTR [esi],xmm0
101194a0:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
101194a3:	8d 45 18             	lea    eax,[ebp+0x18]
101194a6:	50                   	push   eax
101194a7:	e8 74 fe ff ff       	call   0x10119320
101194ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101194b1:	f3 0f 10 0d b8 54 1d 	movss  xmm1,DWORD PTR ds:0x101d54b8
101194b8:	10 
101194b9:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
101194be:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
101194c3:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101194c8:	8d 44 24 2c          	lea    eax,[esp+0x2c]
101194cc:	50                   	push   eax
101194cd:	ff 75 24             	push   DWORD PTR [ebp+0x24]
101194d0:	f3 0f 59 c1          	mulss  xmm0,xmm1
101194d4:	8d 44 24 28          	lea    eax,[esp+0x28]
101194d8:	6a 01                	push   0x1
101194da:	f3 0f 59 d1          	mulss  xmm2,xmm1
101194de:	50                   	push   eax
101194df:	f3 0f 58 06          	addss  xmm0,DWORD PTR [esi]
101194e3:	f3 0f 59 d9          	mulss  xmm3,xmm1
101194e7:	56                   	push   esi
101194e8:	f3 0f 58 56 04       	addss  xmm2,DWORD PTR [esi+0x4]
101194ed:	f3 0f 58 5e 08       	addss  xmm3,DWORD PTR [esi+0x8]
101194f2:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
101194f8:	f3 0f 11 54 24 38    	movss  DWORD PTR [esp+0x38],xmm2
101194fe:	f3 0f 11 5c 24 3c    	movss  DWORD PTR [esp+0x3c],xmm3
10119504:	e8 f7 12 00 00       	call   0x1011a800
10119509:	f3 0f 7e 44 24 54    	movq   xmm0,QWORD PTR [esp+0x54]
1011950f:	83 c4 18             	add    esp,0x18
10119512:	8b 44 24 44          	mov    eax,DWORD PTR [esp+0x44]
10119516:	66 0f d6 87 80 00 00 	movq   QWORD PTR [edi+0x80],xmm0
1011951d:	00 
1011951e:	89 87 88 00 00 00    	mov    DWORD PTR [edi+0x88],eax
10119524:	f3 0f 10 87 80 00 00 	movss  xmm0,DWORD PTR [edi+0x80]
1011952b:	00 
1011952c:	f3 0f 5c 06          	subss  xmm0,DWORD PTR [esi]
10119530:	f3 0f 10 4f 24       	movss  xmm1,DWORD PTR [edi+0x24]
10119535:	f3 0f 10 57 20       	movss  xmm2,DWORD PTR [edi+0x20]
1011953a:	f3 0f 59 d2          	mulss  xmm2,xmm2
1011953e:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10119544:	f3 0f 10 87 84 00 00 	movss  xmm0,DWORD PTR [edi+0x84]
1011954b:	00 
1011954c:	f3 0f 5c 46 04       	subss  xmm0,DWORD PTR [esi+0x4]
10119551:	f3 0f 59 c9          	mulss  xmm1,xmm1
10119555:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1011955b:	f3 0f 58 d1          	addss  xmm2,xmm1
1011955f:	f3 0f 10 87 88 00 00 	movss  xmm0,DWORD PTR [edi+0x88]
10119566:	00 
10119567:	0f 57 c9             	xorps  xmm1,xmm1
1011956a:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1011956f:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
10119575:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
1011957a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1011957e:	f3 0f 58 d0          	addss  xmm2,xmm0
10119582:	0f 5a c2             	cvtps2pd xmm0,xmm2
10119585:	66 0f 2e c8          	ucomisd xmm1,xmm0
10119589:	77 06                	ja     0x10119591
1011958b:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1011958f:	eb 05                	jmp    0x10119596
10119591:	e8 fa 28 05 00       	call   0x1016be90
10119596:	0f 57 c9             	xorps  xmm1,xmm1
10119599:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1011959d:	0f 57 c0             	xorps  xmm0,xmm0
101195a0:	0f 2f c8             	comiss xmm1,xmm0
101195a3:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
101195a9:	76 47                	jbe    0x101195f2
101195ab:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
101195b1:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
101195b7:	f3 0f 59 c9          	mulss  xmm1,xmm1
101195bb:	f3 0f 59 c0          	mulss  xmm0,xmm0
101195bf:	f3 0f 58 c1          	addss  xmm0,xmm1
101195c3:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
101195c9:	f3 0f 59 c9          	mulss  xmm1,xmm1
101195cd:	f3 0f 58 c1          	addss  xmm0,xmm1
101195d1:	0f 57 c9             	xorps  xmm1,xmm1
101195d4:	0f 5a c0             	cvtps2pd xmm0,xmm0
101195d7:	66 0f 2e c8          	ucomisd xmm1,xmm0
101195db:	77 06                	ja     0x101195e3
101195dd:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
101195e1:	eb 05                	jmp    0x101195e8
101195e3:	e8 a8 28 05 00       	call   0x1016be90
101195e8:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
101195ec:	f3 0f 5e 44 24 18    	divss  xmm0,DWORD PTR [esp+0x18]
101195f2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101195f7:	8b 00                	mov    eax,DWORD PTR [eax]
101195f9:	89 87 9c 00 00 00    	mov    DWORD PTR [edi+0x9c],eax
101195ff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10119604:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10119608:	f3 0f 11 87 98 00 00 	movss  DWORD PTR [edi+0x98],xmm0
1011960f:	00 
10119610:	5f                   	pop    edi
10119611:	5e                   	pop    esi
10119612:	8b e5                	mov    esp,ebp
10119614:	5d                   	pop    ebp
10119615:	c3                   	ret
