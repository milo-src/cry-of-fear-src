
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100911c0 <.text+0x901c0>:
100911c0:	55                   	push   ebp
100911c1:	8b ec                	mov    ebp,esp
100911c3:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100911c6:	f2 0f 10 1d c0 ee 13 	movsd  xmm3,QWORD PTR ds:0x1013eec0
100911cd:	10 
100911ce:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100911d1:	f3 0f 10 49 04       	movss  xmm1,DWORD PTR [ecx+0x4]
100911d6:	0f 5a c9             	cvtps2pd xmm1,xmm1
100911d9:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
100911de:	0f 28 c1             	movaps xmm0,xmm1
100911e1:	f2 0f 58 c1          	addsd  xmm0,xmm1
100911e5:	0f 5a d2             	cvtps2pd xmm2,xmm2
100911e8:	f2 0f 59 c1          	mulsd  xmm0,xmm1
100911ec:	0f 28 cb             	movaps xmm1,xmm3
100911ef:	f2 0f 5c c8          	subsd  xmm1,xmm0
100911f3:	0f 28 c2             	movaps xmm0,xmm2
100911f6:	f2 0f 58 c2          	addsd  xmm0,xmm2
100911fa:	f2 0f 59 c2          	mulsd  xmm0,xmm2
100911fe:	f2 0f 5c c8          	subsd  xmm1,xmm0
10091202:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10091206:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1009120a:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1009120e:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
10091213:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
10091218:	0f 5a c9             	cvtps2pd xmm1,xmm1
1009121b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009121e:	f2 0f 58 c9          	addsd  xmm1,xmm1
10091222:	0f 5a d2             	cvtps2pd xmm2,xmm2
10091225:	f2 0f 59 c8          	mulsd  xmm1,xmm0
10091229:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009122e:	f2 0f 58 d2          	addsd  xmm2,xmm2
10091232:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091235:	f2 0f 59 d0          	mulsd  xmm2,xmm0
10091239:	f2 0f 58 ca          	addsd  xmm1,xmm2
1009123d:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10091241:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
10091246:	f3 0f 10 11          	movss  xmm2,DWORD PTR [ecx]
1009124a:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009124f:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
10091254:	0f 5a d2             	cvtps2pd xmm2,xmm2
10091257:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009125a:	f2 0f 58 d2          	addsd  xmm2,xmm2
1009125e:	0f 5a c9             	cvtps2pd xmm1,xmm1
10091261:	f2 0f 59 d0          	mulsd  xmm2,xmm0
10091265:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1009126a:	f2 0f 58 c9          	addsd  xmm1,xmm1
1009126e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091271:	f2 0f 59 c8          	mulsd  xmm1,xmm0
10091275:	f2 0f 5c d1          	subsd  xmm2,xmm1
10091279:	66 0f 5a c2          	cvtpd2ps xmm0,xmm2
1009127d:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
10091282:	f3 0f 10 11          	movss  xmm2,DWORD PTR [ecx]
10091286:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1009128b:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
10091290:	0f 5a d2             	cvtps2pd xmm2,xmm2
10091293:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091296:	f2 0f 58 d2          	addsd  xmm2,xmm2
1009129a:	0f 5a c9             	cvtps2pd xmm1,xmm1
1009129d:	f2 0f 59 d0          	mulsd  xmm2,xmm0
100912a1:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100912a6:	f2 0f 58 c9          	addsd  xmm1,xmm1
100912aa:	0f 5a c0             	cvtps2pd xmm0,xmm0
100912ad:	f2 0f 59 c8          	mulsd  xmm1,xmm0
100912b1:	f2 0f 5c d1          	subsd  xmm2,xmm1
100912b5:	66 0f 5a c2          	cvtpd2ps xmm0,xmm2
100912b9:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100912be:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
100912c2:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
100912c7:	0f 5a c9             	cvtps2pd xmm1,xmm1
100912ca:	0f 5a d2             	cvtps2pd xmm2,xmm2
100912cd:	0f 28 c1             	movaps xmm0,xmm1
100912d0:	f2 0f 58 c1          	addsd  xmm0,xmm1
100912d4:	f2 0f 59 c1          	mulsd  xmm0,xmm1
100912d8:	0f 28 cb             	movaps xmm1,xmm3
100912db:	f2 0f 5c c8          	subsd  xmm1,xmm0
100912df:	0f 28 c2             	movaps xmm0,xmm2
100912e2:	f2 0f 58 c2          	addsd  xmm0,xmm2
100912e6:	f2 0f 59 c2          	mulsd  xmm0,xmm2
100912ea:	f2 0f 5c c8          	subsd  xmm1,xmm0
100912ee:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100912f2:	f3 0f 11 40 14       	movss  DWORD PTR [eax+0x14],xmm0
100912f7:	f3 0f 10 51 04       	movss  xmm2,DWORD PTR [ecx+0x4]
100912fc:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
10091301:	0f 5a d2             	cvtps2pd xmm2,xmm2
10091304:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
10091308:	f2 0f 58 d2          	addsd  xmm2,xmm2
1009130c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009130f:	0f 5a c9             	cvtps2pd xmm1,xmm1
10091312:	f2 0f 58 c9          	addsd  xmm1,xmm1
10091316:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1009131a:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009131f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091322:	f2 0f 59 d0          	mulsd  xmm2,xmm0
10091326:	f2 0f 58 ca          	addsd  xmm1,xmm2
1009132a:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1009132e:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
10091333:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
10091337:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009133c:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
10091341:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091344:	0f 5a c9             	cvtps2pd xmm1,xmm1
10091347:	0f 5a d2             	cvtps2pd xmm2,xmm2
1009134a:	f2 0f 58 c9          	addsd  xmm1,xmm1
1009134e:	f2 0f 58 d2          	addsd  xmm2,xmm2
10091352:	f2 0f 59 c8          	mulsd  xmm1,xmm0
10091356:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1009135b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009135e:	f2 0f 59 d0          	mulsd  xmm2,xmm0
10091362:	f2 0f 58 ca          	addsd  xmm1,xmm2
10091366:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1009136a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1009136f:	f3 0f 10 51 04       	movss  xmm2,DWORD PTR [ecx+0x4]
10091374:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
10091379:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
1009137e:	0f 5a d2             	cvtps2pd xmm2,xmm2
10091381:	0f 5a c0             	cvtps2pd xmm0,xmm0
10091384:	f2 0f 58 d2          	addsd  xmm2,xmm2
10091388:	0f 5a c9             	cvtps2pd xmm1,xmm1
1009138b:	f2 0f 59 d0          	mulsd  xmm2,xmm0
1009138f:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
10091393:	f2 0f 58 c9          	addsd  xmm1,xmm1
10091397:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009139a:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1009139e:	f2 0f 5c d1          	subsd  xmm2,xmm1
100913a2:	66 0f 5a c2          	cvtpd2ps xmm0,xmm2
100913a6:	f3 0f 11 40 18       	movss  DWORD PTR [eax+0x18],xmm0
100913ab:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
100913af:	f3 0f 10 51 04       	movss  xmm2,DWORD PTR [ecx+0x4]
100913b4:	0f 5a c9             	cvtps2pd xmm1,xmm1
100913b7:	0f 5a d2             	cvtps2pd xmm2,xmm2
100913ba:	0f 28 c1             	movaps xmm0,xmm1
100913bd:	f2 0f 58 c1          	addsd  xmm0,xmm1
100913c1:	f2 0f 59 c1          	mulsd  xmm0,xmm1
100913c5:	f2 0f 5c d8          	subsd  xmm3,xmm0
100913c9:	0f 28 c2             	movaps xmm0,xmm2
100913cc:	f2 0f 58 c2          	addsd  xmm0,xmm2
100913d0:	f2 0f 59 c2          	mulsd  xmm0,xmm2
100913d4:	f2 0f 5c d8          	subsd  xmm3,xmm0
100913d8:	66 0f 5a c3          	cvtpd2ps xmm0,xmm3
100913dc:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
100913e1:	5d                   	pop    ebp
100913e2:	c3                   	ret
