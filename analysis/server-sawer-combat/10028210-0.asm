
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028210 <.text+0x27210>:
10028210:	55                   	push   ebp
10028211:	8b ec                	mov    ebp,esp
10028213:	83 e4 f0             	and    esp,0xfffffff0
10028216:	83 ec 1c             	sub    esp,0x1c
10028219:	83 7d 14 02          	cmp    DWORD PTR [ebp+0x14],0x2
1002821d:	56                   	push   esi
1002821e:	8b f1                	mov    esi,ecx
10028220:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028223:	0f 85 81 01 00 00    	jne    0x100283aa
10028229:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1002822c:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
10028233:	10 
10028234:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
10028239:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
1002823e:	f3 0f 10 81 d0 00 00 	movss  xmm0,DWORD PTR [ecx+0xd0]
10028245:	00 
10028246:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
1002824d:	00 
1002824e:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
10028253:	f3 0f 59 c1          	mulss  xmm0,xmm1
10028257:	f3 0f 5c e0          	subss  xmm4,xmm0
1002825b:	f3 0f 10 81 d4 00 00 	movss  xmm0,DWORD PTR [ecx+0xd4]
10028262:	00 
10028263:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
1002826a:	00 
1002826b:	f3 0f 11 64 24 0c    	movss  DWORD PTR [esp+0xc],xmm4
10028271:	f3 0f 59 c1          	mulss  xmm0,xmm1
10028275:	f3 0f 5c d8          	subss  xmm3,xmm0
10028279:	f3 0f 10 81 d8 00 00 	movss  xmm0,DWORD PTR [ecx+0xd8]
10028280:	00 
10028281:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
10028288:	00 
10028289:	f3 0f 11 5c 24 04    	movss  DWORD PTR [esp+0x4],xmm3
1002828f:	f3 0f 59 c1          	mulss  xmm0,xmm1
10028293:	0f 28 cb             	movaps xmm1,xmm3
10028296:	f3 0f 59 cb          	mulss  xmm1,xmm3
1002829a:	f3 0f 5c d0          	subss  xmm2,xmm0
1002829e:	0f 28 c4             	movaps xmm0,xmm4
100282a1:	f3 0f 59 c4          	mulss  xmm0,xmm4
100282a5:	f3 0f 58 c8          	addss  xmm1,xmm0
100282a9:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
100282af:	0f 28 c2             	movaps xmm0,xmm2
100282b2:	f3 0f 59 c2          	mulss  xmm0,xmm2
100282b6:	f3 0f 58 c8          	addss  xmm1,xmm0
100282ba:	0f 5a c1             	cvtps2pd xmm0,xmm1
100282bd:	0f 57 c9             	xorps  xmm1,xmm1
100282c0:	66 0f 2e c8          	ucomisd xmm1,xmm0
100282c4:	77 06                	ja     0x100282cc
100282c6:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100282ca:	eb 05                	jmp    0x100282d1
100282cc:	e8 bf 3b 14 00       	call   0x1016be90
100282d1:	0f 57 d2             	xorps  xmm2,xmm2
100282d4:	0f 57 c9             	xorps  xmm1,xmm1
100282d7:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100282db:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
100282e0:	0f 2e d1             	ucomiss xmm2,xmm1
100282e3:	9f                   	lahf
100282e4:	f6 c4 44             	test   ah,0x44
100282e7:	7a 10                	jp     0x100282f9
100282e9:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
100282ef:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100282f6:	10 
100282f7:	eb 35                	jmp    0x1002832e
100282f9:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10028300:	10 
10028301:	f3 0f 5e c2          	divss  xmm0,xmm2
10028305:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1002830b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002830f:	0f 29 4c 24 10       	movaps XMMWORD PTR [esp+0x10],xmm1
10028314:	f3 0f 10 4c 24 04    	movss  xmm1,DWORD PTR [esp+0x4]
1002831a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002831e:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
10028324:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1002832a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1002832e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10028333:	51                   	push   ecx
10028334:	8b ce                	mov    ecx,esi
10028336:	f3 0f 11 4c 24 0c    	movss  DWORD PTR [esp+0xc],xmm1
1002833c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10028341:	e8 5a fa 05 00       	call   0x10087da0
10028346:	0f 28 4c 24 10       	movaps xmm1,XMMWORD PTR [esp+0x10]
1002834b:	f3 0f 10 5c 24 04    	movss  xmm3,DWORD PTR [esp+0x4]
10028351:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
10028357:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002835a:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1002835e:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10028364:	f3 0f 59 c8          	mulss  xmm1,xmm0
10028368:	f3 0f 59 d8          	mulss  xmm3,xmm0
1002836c:	f3 0f 58 49 20       	addss  xmm1,DWORD PTR [ecx+0x20]
10028371:	f3 0f 59 d0          	mulss  xmm2,xmm0
10028375:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002837a:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
1002837f:	f3 0f 58 51 28       	addss  xmm2,DWORD PTR [ecx+0x28]
10028384:	0f 5a c0             	cvtps2pd xmm0,xmm0
10028387:	0f 14 cb             	unpcklps xmm1,xmm3
1002838a:	f2 0f 59 05 78 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1378
10028391:	10 
10028392:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
10028398:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
1002839c:	66 0f d6 49 20       	movq   QWORD PTR [ecx+0x20],xmm1
100283a1:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100283a4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100283a8:	eb 13                	jmp    0x100283bd
100283aa:	83 b8 10 01 00 00 01 	cmp    DWORD PTR [eax+0x110],0x1
100283b1:	74 05                	je     0x100283b8
100283b3:	0f 57 c0             	xorps  xmm0,xmm0
100283b6:	eb 05                	jmp    0x100283bd
100283b8:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100283bd:	8b 06                	mov    eax,DWORD PTR [esi]
100283bf:	8b ce                	mov    ecx,esi
100283c1:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100283c7:	8b 80 bc 00 00 00    	mov    eax,DWORD PTR [eax+0xbc]
100283cd:	ff d0                	call   eax
100283cf:	85 c0                	test   eax,eax
100283d1:	74 13                	je     0x100283e6
100283d3:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
100283da:	75 0a                	jne    0x100283e6
100283dc:	8b 06                	mov    eax,DWORD PTR [esi]
100283de:	8b ce                	mov    ecx,esi
100283e0:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
100283e6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100283e9:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
100283ef:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
100283f6:	72 23                	jb     0x1002841b
100283f8:	8b 06                	mov    eax,DWORD PTR [esi]
100283fa:	8b ce                	mov    ecx,esi
100283fc:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
10028402:	8b ce                	mov    ecx,esi
10028404:	e8 67 96 09 00       	call   0x100c1a70
10028409:	8b 06                	mov    eax,DWORD PTR [esi]
1002840b:	8b ce                	mov    ecx,esi
1002840d:	6a 1a                	push   0x1a
1002840f:	ff 90 b0 01 00 00    	call   DWORD PTR [eax+0x1b0]
10028415:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1002841b:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1002841e:	51                   	push   ecx
1002841f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10028424:	8b ce                	mov    ecx,esi
10028426:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10028429:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002842c:	e8 1f 38 06 00       	call   0x1008bc50
10028431:	5e                   	pop    esi
10028432:	8b e5                	mov    esp,ebp
10028434:	5d                   	pop    ebp
10028435:	c2 10 00             	ret    0x10
