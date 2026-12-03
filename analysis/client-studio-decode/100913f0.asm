
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100913f0 <.text+0x903f0>:
100913f0:	55                   	push   ebp
100913f1:	8b ec                	mov    ebp,esp
100913f3:	83 ec 28             	sub    esp,0x28
100913f6:	56                   	push   esi
100913f7:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100913fa:	57                   	push   edi
100913fb:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100913fe:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10091402:	f3 0f 10 4e 08       	movss  xmm1,DWORD PTR [esi+0x8]
10091407:	0f 28 f8             	movaps xmm7,xmm0
1009140a:	f3 0f 10 37          	movss  xmm6,DWORD PTR [edi]
1009140e:	0f 28 d1             	movaps xmm2,xmm1
10091411:	f3 0f 10 6f 04       	movss  xmm5,DWORD PTR [edi+0x4]
10091416:	f3 0f 5c fe          	subss  xmm7,xmm6
1009141a:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1009141f:	f3 0f 11 75 0c       	movss  DWORD PTR [ebp+0xc],xmm6
10091424:	f3 0f 58 f0          	addss  xmm6,xmm0
10091428:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1009142d:	0f 28 d8             	movaps xmm3,xmm0
10091430:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
10091435:	f3 0f 5c dd          	subss  xmm3,xmm5
10091439:	f3 0f 11 6d f8       	movss  DWORD PTR [ebp-0x8],xmm5
1009143e:	f3 0f 58 e8          	addss  xmm5,xmm0
10091442:	f3 0f 59 ff          	mulss  xmm7,xmm7
10091446:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
1009144b:	0f 28 e0             	movaps xmm4,xmm0
1009144e:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10091453:	f3 0f 5c d0          	subss  xmm2,xmm0
10091457:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
1009145c:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
10091461:	f3 0f 58 e1          	addss  xmm4,xmm1
10091465:	f3 0f 10 4f 0c       	movss  xmm1,DWORD PTR [edi+0xc]
1009146a:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1009146f:	f3 0f 5c c1          	subss  xmm0,xmm1
10091473:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
10091478:	0f 57 c9             	xorps  xmm1,xmm1
1009147b:	f3 0f 58 f9          	addss  xmm7,xmm1
1009147f:	f3 0f 59 db          	mulss  xmm3,xmm3
10091483:	f3 0f 59 f6          	mulss  xmm6,xmm6
10091487:	f3 0f 59 d2          	mulss  xmm2,xmm2
1009148b:	f3 0f 58 fb          	addss  xmm7,xmm3
1009148f:	f3 0f 59 c0          	mulss  xmm0,xmm0
10091493:	f3 0f 58 f1          	addss  xmm6,xmm1
10091497:	f3 0f 59 ed          	mulss  xmm5,xmm5
1009149b:	f3 0f 59 e4          	mulss  xmm4,xmm4
1009149f:	f3 0f 58 fa          	addss  xmm7,xmm2
100914a3:	f3 0f 58 f5          	addss  xmm6,xmm5
100914a7:	f3 0f 58 f8          	addss  xmm7,xmm0
100914ab:	f3 0f 10 47 0c       	movss  xmm0,DWORD PTR [edi+0xc]
100914b0:	f3 0f 58 46 0c       	addss  xmm0,DWORD PTR [esi+0xc]
100914b5:	f3 0f 58 f4          	addss  xmm6,xmm4
100914b9:	f3 0f 59 c0          	mulss  xmm0,xmm0
100914bd:	f3 0f 58 f0          	addss  xmm6,xmm0
100914c1:	0f 2f fe             	comiss xmm7,xmm6
100914c4:	76 4a                	jbe    0x10091510
100914c6:	0f 10 07             	movups xmm0,XMMWORD PTR [edi]
100914c9:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
100914d0:	0f 11 07             	movups XMMWORD PTR [edi],xmm0
100914d3:	f3 0f 10 36          	movss  xmm6,DWORD PTR [esi]
100914d7:	f3 0f 10 27          	movss  xmm4,DWORD PTR [edi]
100914db:	f3 0f 10 4e 0c       	movss  xmm1,DWORD PTR [esi+0xc]
100914e0:	f3 0f 10 5f 04       	movss  xmm3,DWORD PTR [edi+0x4]
100914e5:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100914ea:	f3 0f 10 7e 08       	movss  xmm7,DWORD PTR [esi+0x8]
100914ef:	f3 0f 10 57 08       	movss  xmm2,DWORD PTR [edi+0x8]
100914f4:	f3 0f 10 6f 0c       	movss  xmm5,DWORD PTR [edi+0xc]
100914f9:	f3 0f 11 75 fc       	movss  DWORD PTR [ebp-0x4],xmm6
100914fe:	f3 0f 11 65 0c       	movss  DWORD PTR [ebp+0xc],xmm4
10091503:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10091508:	eb 29                	jmp    0x10091533
1009150a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10091510:	f3 0f 10 5d f8       	movss  xmm3,DWORD PTR [ebp-0x8]
10091515:	f3 0f 10 65 0c       	movss  xmm4,DWORD PTR [ebp+0xc]
1009151a:	f3 0f 10 75 fc       	movss  xmm6,DWORD PTR [ebp-0x4]
1009151f:	f3 0f 10 55 f0       	movss  xmm2,DWORD PTR [ebp-0x10]
10091524:	f3 0f 10 6d ec       	movss  xmm5,DWORD PTR [ebp-0x14]
10091529:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
1009152e:	f3 0f 10 7d dc       	movss  xmm7,DWORD PTR [ebp-0x24]
10091533:	f3 0f 59 6d f4       	mulss  xmm5,DWORD PTR [ebp-0xc]
10091538:	0f 28 cb             	movaps xmm1,xmm3
1009153b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009153f:	0f 28 c6             	movaps xmm0,xmm6
10091542:	f3 0f 59 c4          	mulss  xmm0,xmm4
10091546:	f3 0f 59 d7          	mulss  xmm2,xmm7
1009154a:	f3 0f 58 c8          	addss  xmm1,xmm0
1009154e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10091553:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091556:	f3 0f 58 ca          	addss  xmm1,xmm2
1009155a:	f3 0f 58 cd          	addss  xmm1,xmm5
1009155e:	f2 0f 10 2d c0 ee 13 	movsd  xmm5,QWORD PTR ds:0x1013eec0
10091565:	10 
10091566:	0f 28 d5             	movaps xmm2,xmm5
10091569:	f2 0f 5c d0          	subsd  xmm2,xmm0
1009156d:	f2 0f 10 05 e0 17 15 	movsd  xmm0,QWORD PTR ds:0x101517e0
10091574:	10 
10091575:	0f 5a f9             	cvtps2pd xmm7,xmm1
10091578:	f2 0f 11 55 e0       	movsd  QWORD PTR [ebp-0x20],xmm2
1009157d:	0f 28 cf             	movaps xmm1,xmm7
10091580:	f2 0f 58 cd          	addsd  xmm1,xmm5
10091584:	66 0f 2f c8          	comisd xmm1,xmm0
10091588:	0f 86 e5 00 00 00    	jbe    0x10091673
1009158e:	f2 0f 5c ef          	subsd  xmm5,xmm7
10091592:	66 0f 2f e8          	comisd xmm5,xmm0
10091596:	76 6d                	jbe    0x10091605
10091598:	0f 28 c7             	movaps xmm0,xmm7
1009159b:	e8 a0 66 06 00       	call   0x100f7c40
100915a0:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100915a4:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
100915a9:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
100915ad:	f2 0f 11 45 e8       	movsd  QWORD PTR [ebp-0x18],xmm0
100915b2:	e8 69 6d 06 00       	call   0x100f8320
100915b7:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100915bb:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
100915bf:	f2 0f 11 45 d8       	movsd  QWORD PTR [ebp-0x28],xmm0
100915c4:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100915c9:	f3 0f 59 45 10       	mulss  xmm0,DWORD PTR [ebp+0x10]
100915ce:	0f 5a c0             	cvtps2pd xmm0,xmm0
100915d1:	e8 4a 6d 06 00       	call   0x100f8320
100915d6:	f2 0f 5e 45 d8       	divsd  xmm0,QWORD PTR [ebp-0x28]
100915db:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100915df:	f3 0f 11 45 10       	movss  DWORD PTR [ebp+0x10],xmm0
100915e4:	f2 0f 10 45 e0       	movsd  xmm0,QWORD PTR [ebp-0x20]
100915e9:	f2 0f 59 45 e8       	mulsd  xmm0,QWORD PTR [ebp-0x18]
100915ee:	e8 2d 6d 06 00       	call   0x100f8320
100915f3:	f3 0f 10 65 0c       	movss  xmm4,DWORD PTR [ebp+0xc]
100915f8:	0f 28 d0             	movaps xmm2,xmm0
100915fb:	f2 0f 5e 55 d8       	divsd  xmm2,QWORD PTR [ebp-0x28]
10091600:	f3 0f 10 75 fc       	movss  xmm6,DWORD PTR [ebp-0x4]
10091605:	f3 0f 10 5d 10       	movss  xmm3,DWORD PTR [ebp+0x10]
1009160a:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1009160d:	f2 0f 5a d2          	cvtsd2ss xmm2,xmm2
10091611:	f3 0f 59 e3          	mulss  xmm4,xmm3
10091615:	f3 0f 59 f2          	mulss  xmm6,xmm2
10091619:	0f 28 c2             	movaps xmm0,xmm2
1009161c:	f3 0f 58 e6          	addss  xmm4,xmm6
10091620:	f3 0f 11 20          	movss  DWORD PTR [eax],xmm4
10091624:	f3 0f 59 46 04       	mulss  xmm0,DWORD PTR [esi+0x4]
10091629:	f3 0f 10 4f 04       	movss  xmm1,DWORD PTR [edi+0x4]
1009162e:	f3 0f 59 cb          	mulss  xmm1,xmm3
10091632:	f3 0f 58 c8          	addss  xmm1,xmm0
10091636:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
1009163b:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10091640:	f3 0f 10 4f 08       	movss  xmm1,DWORD PTR [edi+0x8]
10091645:	f3 0f 59 c2          	mulss  xmm0,xmm2
10091649:	f3 0f 59 cb          	mulss  xmm1,xmm3
1009164d:	f3 0f 58 c8          	addss  xmm1,xmm0
10091651:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10091656:	f3 0f 10 47 0c       	movss  xmm0,DWORD PTR [edi+0xc]
1009165b:	f3 0f 59 56 0c       	mulss  xmm2,DWORD PTR [esi+0xc]
10091660:	5f                   	pop    edi
10091661:	f3 0f 59 c3          	mulss  xmm0,xmm3
10091665:	5e                   	pop    esi
10091666:	f3 0f 58 c2          	addss  xmm0,xmm2
1009166a:	f3 0f 11 40 0c       	movss  DWORD PTR [eax+0xc],xmm0
1009166f:	8b e5                	mov    esp,ebp
10091671:	5d                   	pop    ebp
10091672:	c3                   	ret
10091673:	8b 75 14             	mov    esi,DWORD PTR [ebp+0x14]
10091676:	0f 28 0d 30 e4 13 10 	movaps xmm1,XMMWORD PTR ds:0x1013e430
1009167d:	f2 0f 59 15 e8 17 15 	mulsd  xmm2,QWORD PTR ds:0x101517e8
10091684:	10 
10091685:	0f 57 d9             	xorps  xmm3,xmm1
10091688:	f3 0f 11 1e          	movss  DWORD PTR [esi],xmm3
1009168c:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
10091690:	f3 0f 11 46 04       	movss  DWORD PTR [esi+0x4],xmm0
10091695:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
1009169a:	f3 0f 10 47 0c       	movss  xmm0,DWORD PTR [edi+0xc]
1009169f:	0f 57 c1             	xorps  xmm0,xmm1
100916a2:	f3 0f 11 5d f8       	movss  DWORD PTR [ebp-0x8],xmm3
100916a7:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
100916ac:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
100916af:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100916b4:	0f 28 c2             	movaps xmm0,xmm2
100916b7:	89 46 0c             	mov    DWORD PTR [esi+0xc],eax
100916ba:	e8 61 6c 06 00       	call   0x100f8320
100916bf:	0f 57 c9             	xorps  xmm1,xmm1
100916c2:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100916c6:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100916cb:	0f 5a c0             	cvtps2pd xmm0,xmm0
100916ce:	f3 0f 11 4d 0c       	movss  DWORD PTR [ebp+0xc],xmm1
100916d3:	f2 0f 59 05 e8 17 15 	mulsd  xmm0,QWORD PTR ds:0x101517e8
100916da:	10 
100916db:	e8 40 6c 06 00       	call   0x100f8320
100916e0:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100916e3:	0f 57 c9             	xorps  xmm1,xmm1
100916e6:	f3 0f 10 55 0c       	movss  xmm2,DWORD PTR [ebp+0xc]
100916eb:	f3 0f 10 5d f8       	movss  xmm3,DWORD PTR [ebp-0x8]
100916f0:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100916f4:	5f                   	pop    edi
100916f5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100916f9:	f3 0f 59 c2          	mulss  xmm0,xmm2
100916fd:	f3 0f 59 d9          	mulss  xmm3,xmm1
10091701:	f3 0f 58 d8          	addss  xmm3,xmm0
10091705:	f3 0f 11 1e          	movss  DWORD PTR [esi],xmm3
10091709:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1009170e:	f3 0f 10 5d dc       	movss  xmm3,DWORD PTR [ebp-0x24]
10091713:	f3 0f 59 c2          	mulss  xmm0,xmm2
10091717:	f3 0f 59 d9          	mulss  xmm3,xmm1
1009171b:	f3 0f 58 c3          	addss  xmm0,xmm3
1009171f:	f3 0f 11 46 04       	movss  DWORD PTR [esi+0x4],xmm0
10091724:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10091729:	f3 0f 59 c2          	mulss  xmm0,xmm2
1009172d:	f3 0f 10 55 e4       	movss  xmm2,DWORD PTR [ebp-0x1c]
10091732:	f3 0f 59 d1          	mulss  xmm2,xmm1
10091736:	f3 0f 58 c2          	addss  xmm0,xmm2
1009173a:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
1009173f:	5e                   	pop    esi
10091740:	8b e5                	mov    esp,ebp
10091742:	5d                   	pop    ebp
10091743:	c3                   	ret
