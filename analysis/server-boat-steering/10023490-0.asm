
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023490 <.text+0x22490>:
10023490:	55                   	push   ebp
10023491:	8b ec                	mov    ebp,esp
10023493:	83 e4 f8             	and    esp,0xfffffff8
10023496:	83 ec 10             	sub    esp,0x10
10023499:	56                   	push   esi
1002349a:	8b f1                	mov    esi,ecx
1002349c:	57                   	push   edi
1002349d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100234a0:	83 c0 50             	add    eax,0x50
100234a3:	50                   	push   eax
100234a4:	e8 77 5e 0f 00       	call   0x10119320
100234a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100234ac:	83 c4 04             	add    esp,0x4
100234af:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
100234b4:	0f 5a c0             	cvtps2pd xmm0,xmm0
100234b7:	f2 0f 5c 05 18 1e 1a 	subsd  xmm0,QWORD PTR ds:0x101a1e18
100234be:	10 
100234bf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100234c3:	f3 0f 11 40 60       	movss  DWORD PTR [eax+0x60],xmm0
100234c8:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100234cb:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
100234d0:	f3 0f 10 47 60       	movss  xmm0,DWORD PTR [edi+0x60]
100234d5:	f3 0f 59 c0          	mulss  xmm0,xmm0
100234d9:	f3 0f 59 c9          	mulss  xmm1,xmm1
100234dd:	f3 0f 58 c8          	addss  xmm1,xmm0
100234e1:	f3 0f 10 47 64       	movss  xmm0,DWORD PTR [edi+0x64]
100234e6:	f3 0f 59 c0          	mulss  xmm0,xmm0
100234ea:	f3 0f 58 c8          	addss  xmm1,xmm0
100234ee:	0f 5a c1             	cvtps2pd xmm0,xmm1
100234f1:	0f 57 c9             	xorps  xmm1,xmm1
100234f4:	66 0f 2e c8          	ucomisd xmm1,xmm0
100234f8:	77 06                	ja     0x10023500
100234fa:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100234fe:	eb 05                	jmp    0x10023505
10023500:	e8 8b 89 14 00       	call   0x1016be90
10023505:	f3 0f 10 25 ec 1e 1a 	movss  xmm4,DWORD PTR ds:0x101a1eec
1002350c:	10 
1002350d:	0f 57 d2             	xorps  xmm2,xmm2
10023510:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10023514:	8b cf                	mov    ecx,edi
10023516:	0f 2f d4             	comiss xmm2,xmm4
10023519:	76 66                	jbe    0x10023581
1002351b:	0f 57 c9             	xorps  xmm1,xmm1
1002351e:	0f 2e d1             	ucomiss xmm2,xmm1
10023521:	9f                   	lahf
10023522:	f6 c4 44             	test   ah,0x44
10023525:	7a 0d                	jp     0x10023534
10023527:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
1002352e:	10 
1002352f:	0f 57 db             	xorps  xmm3,xmm3
10023532:	eb 27                	jmp    0x1002355b
10023534:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1002353b:	10 
1002353c:	f3 0f 5e c2          	divss  xmm0,xmm2
10023540:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10023545:	f3 0f 10 5f 60       	movss  xmm3,DWORD PTR [edi+0x60]
1002354a:	f3 0f 10 57 64       	movss  xmm2,DWORD PTR [edi+0x64]
1002354f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10023553:	f3 0f 59 d8          	mulss  xmm3,xmm0
10023557:	f3 0f 59 d0          	mulss  xmm2,xmm0
1002355b:	f3 0f 59 cc          	mulss  xmm1,xmm4
1002355f:	f3 0f 59 dc          	mulss  xmm3,xmm4
10023563:	f3 0f 59 d4          	mulss  xmm2,xmm4
10023567:	0f 14 cb             	unpcklps xmm1,xmm3
1002356a:	66 0f d6 4f 5c       	movq   QWORD PTR [edi+0x5c],xmm1
1002356f:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10023575:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10023579:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
1002357c:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1002357f:	8b cf                	mov    ecx,edi
10023581:	83 bf 48 02 00 00 00 	cmp    DWORD PTR [edi+0x248],0x0
10023588:	75 0f                	jne    0x10023599
1002358a:	68 44 a6 1a 10       	push   0x101aa644
1002358f:	8b ce                	mov    ecx,esi
10023591:	e8 9a fb ff ff       	call   0x10023130
10023596:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023599:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002359e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100235a2:	0f 5a c0             	cvtps2pd xmm0,xmm0
100235a5:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
100235ac:	10 
100235ad:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100235b1:	f3 0f 11 86 08 01 00 	movss  DWORD PTR [esi+0x108],xmm0
100235b8:	00 
100235b9:	8b 81 4c 02 00 00    	mov    eax,DWORD PTR [ecx+0x24c]
100235bf:	83 f8 02             	cmp    eax,0x2
100235c2:	74 0f                	je     0x100235d3
100235c4:	83 f8 05             	cmp    eax,0x5
100235c7:	74 0a                	je     0x100235d3
100235c9:	c7 81 4c 02 00 00 02 	mov    DWORD PTR [ecx+0x24c],0x2
100235d0:	00 00 00 
100235d3:	5f                   	pop    edi
100235d4:	5e                   	pop    esi
100235d5:	8b e5                	mov    esp,ebp
100235d7:	5d                   	pop    ebp
100235d8:	c3                   	ret
