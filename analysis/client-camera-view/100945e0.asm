
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100945e0 <.text+0x935e0>:
100945e0:	55                   	push   ebp
100945e1:	8b ec                	mov    ebp,esp
100945e3:	83 e4 f8             	and    esp,0xfffffff8
100945e6:	83 ec 1c             	sub    esp,0x1c
100945e9:	0f 57 d2             	xorps  xmm2,xmm2
100945ec:	56                   	push   esi
100945ed:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100945f0:	f3 0f 10 4e 04       	movss  xmm1,DWORD PTR [esi+0x4]
100945f5:	0f 2e ca             	ucomiss xmm1,xmm2
100945f8:	9f                   	lahf
100945f9:	f6 c4 44             	test   ah,0x44
100945fc:	7a 34                	jp     0x10094632
100945fe:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10094602:	0f 2e c2             	ucomiss xmm0,xmm2
10094605:	9f                   	lahf
10094606:	f6 c4 44             	test   ah,0x44
10094609:	7a 27                	jp     0x10094632
1009460b:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10094610:	0f 57 c9             	xorps  xmm1,xmm1
10094613:	0f 2f c2             	comiss xmm0,xmm2
10094616:	76 0d                	jbe    0x10094625
10094618:	f3 0f 10 05 18 e4 13 	movss  xmm0,DWORD PTR ds:0x1013e418
1009461f:	10 
10094620:	e9 f3 00 00 00       	jmp    0x10094718
10094625:	f3 0f 10 05 20 e4 13 	movss  xmm0,DWORD PTR ds:0x1013e420
1009462c:	10 
1009462d:	e9 e6 00 00 00       	jmp    0x10094718
10094632:	0f 5a c1             	cvtps2pd xmm0,xmm1
10094635:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1009463b:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1009463f:	dd 44 24 08          	fld    QWORD PTR [esp+0x8]
10094643:	0f 5a c0             	cvtps2pd xmm0,xmm0
10094646:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1009464c:	dd 44 24 08          	fld    QWORD PTR [esp+0x8]
10094650:	e8 db 35 06 00       	call   0x100f7c30
10094655:	dd 5c 24 08          	fstp   QWORD PTR [esp+0x8]
10094659:	f2 0f 10 44 24 08    	movsd  xmm0,QWORD PTR [esp+0x8]
1009465f:	0f 57 c9             	xorps  xmm1,xmm1
10094662:	f2 0f 59 05 00 e4 13 	mulsd  xmm0,QWORD PTR ds:0x1013e400
10094669:	10 
1009466a:	f2 0f 5e 05 f8 e3 13 	divsd  xmm0,QWORD PTR ds:0x1013e3f8
10094671:	10 
10094672:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10094676:	0f 2f c8             	comiss xmm1,xmm0
10094679:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1009467f:	76 0e                	jbe    0x1009468f
10094681:	f3 0f 58 05 24 e4 13 	addss  xmm0,DWORD PTR ds:0x1013e424
10094688:	10 
10094689:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
1009468f:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10094694:	f3 0f 10 0e          	movss  xmm1,DWORD PTR [esi]
10094698:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009469b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1009469f:	f2 0f 11 44 24 18    	movsd  QWORD PTR [esp+0x18],xmm0
100946a5:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100946aa:	f3 0f 59 c0          	mulss  xmm0,xmm0
100946ae:	f3 0f 58 c8          	addss  xmm1,xmm0
100946b2:	0f 5a c1             	cvtps2pd xmm0,xmm1
100946b5:	0f 57 c9             	xorps  xmm1,xmm1
100946b8:	66 0f 2e c8          	ucomisd xmm1,xmm0
100946bc:	77 06                	ja     0x100946c4
100946be:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100946c2:	eb 05                	jmp    0x100946c9
100946c4:	e8 27 3e 06 00       	call   0x100f84f0
100946c9:	dd 44 24 18          	fld    QWORD PTR [esp+0x18]
100946cd:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100946d1:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
100946d5:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
100946db:	dd 44 24 10          	fld    QWORD PTR [esp+0x10]
100946df:	e8 4c 35 06 00       	call   0x100f7c30
100946e4:	dd 5c 24 18          	fstp   QWORD PTR [esp+0x18]
100946e8:	f2 0f 10 44 24 18    	movsd  xmm0,QWORD PTR [esp+0x18]
100946ee:	0f 57 c9             	xorps  xmm1,xmm1
100946f1:	f2 0f 59 05 00 e4 13 	mulsd  xmm0,QWORD PTR ds:0x1013e400
100946f8:	10 
100946f9:	f2 0f 5e 05 f8 e3 13 	divsd  xmm0,QWORD PTR ds:0x1013e3f8
10094700:	10 
10094701:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10094705:	0f 2f c8             	comiss xmm1,xmm0
10094708:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1009470e:	76 08                	jbe    0x10094718
10094710:	f3 0f 58 05 24 e4 13 	addss  xmm0,DWORD PTR ds:0x1013e424
10094717:	10 
10094718:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1009471b:	5e                   	pop    esi
1009471c:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10094720:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10094725:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
1009472c:	8b e5                	mov    esp,ebp
1009472e:	5d                   	pop    ebp
1009472f:	c3                   	ret
