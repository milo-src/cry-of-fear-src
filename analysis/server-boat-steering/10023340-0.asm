
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023340 <.text+0x22340>:
10023340:	55                   	push   ebp
10023341:	8b ec                	mov    ebp,esp
10023343:	83 e4 f8             	and    esp,0xfffffff8
10023346:	83 ec 10             	sub    esp,0x10
10023349:	56                   	push   esi
1002334a:	8b f1                	mov    esi,ecx
1002334c:	57                   	push   edi
1002334d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023350:	83 c0 50             	add    eax,0x50
10023353:	50                   	push   eax
10023354:	e8 c7 5f 0f 00       	call   0x10119320
10023359:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002335c:	83 c4 04             	add    esp,0x4
1002335f:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
10023364:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023367:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1002336e:	10 
1002336f:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023373:	f3 0f 11 40 60       	movss  DWORD PTR [eax+0x60],xmm0
10023378:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1002337b:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10023380:	f3 0f 10 47 60       	movss  xmm0,DWORD PTR [edi+0x60]
10023385:	f3 0f 59 c0          	mulss  xmm0,xmm0
10023389:	f3 0f 59 c9          	mulss  xmm1,xmm1
1002338d:	f3 0f 58 c8          	addss  xmm1,xmm0
10023391:	f3 0f 10 47 64       	movss  xmm0,DWORD PTR [edi+0x64]
10023396:	f3 0f 59 c0          	mulss  xmm0,xmm0
1002339a:	f3 0f 58 c8          	addss  xmm1,xmm0
1002339e:	0f 5a c1             	cvtps2pd xmm0,xmm1
100233a1:	0f 57 c9             	xorps  xmm1,xmm1
100233a4:	66 0f 2e c8          	ucomisd xmm1,xmm0
100233a8:	77 06                	ja     0x100233b0
100233aa:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100233ae:	eb 05                	jmp    0x100233b5
100233b0:	e8 db 8a 14 00       	call   0x1016be90
100233b5:	f3 0f 10 25 ec 1e 1a 	movss  xmm4,DWORD PTR ds:0x101a1eec
100233bc:	10 
100233bd:	0f 57 d2             	xorps  xmm2,xmm2
100233c0:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100233c4:	8b cf                	mov    ecx,edi
100233c6:	0f 2f d4             	comiss xmm2,xmm4
100233c9:	76 66                	jbe    0x10023431
100233cb:	0f 57 c9             	xorps  xmm1,xmm1
100233ce:	0f 2e d1             	ucomiss xmm2,xmm1
100233d1:	9f                   	lahf
100233d2:	f6 c4 44             	test   ah,0x44
100233d5:	7a 0d                	jp     0x100233e4
100233d7:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
100233de:	10 
100233df:	0f 57 db             	xorps  xmm3,xmm3
100233e2:	eb 27                	jmp    0x1002340b
100233e4:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100233eb:	10 
100233ec:	f3 0f 5e c2          	divss  xmm0,xmm2
100233f0:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
100233f5:	f3 0f 10 5f 60       	movss  xmm3,DWORD PTR [edi+0x60]
100233fa:	f3 0f 10 57 64       	movss  xmm2,DWORD PTR [edi+0x64]
100233ff:	f3 0f 59 c8          	mulss  xmm1,xmm0
10023403:	f3 0f 59 d8          	mulss  xmm3,xmm0
10023407:	f3 0f 59 d0          	mulss  xmm2,xmm0
1002340b:	f3 0f 59 cc          	mulss  xmm1,xmm4
1002340f:	f3 0f 59 dc          	mulss  xmm3,xmm4
10023413:	f3 0f 59 d4          	mulss  xmm2,xmm4
10023417:	0f 14 cb             	unpcklps xmm1,xmm3
1002341a:	66 0f d6 4f 5c       	movq   QWORD PTR [edi+0x5c],xmm1
1002341f:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10023425:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10023429:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
1002342c:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1002342f:	8b cf                	mov    ecx,edi
10023431:	83 bf 48 02 00 00 00 	cmp    DWORD PTR [edi+0x248],0x0
10023438:	75 0f                	jne    0x10023449
1002343a:	68 34 a6 1a 10       	push   0x101aa634
1002343f:	8b ce                	mov    ecx,esi
10023441:	e8 ea fc ff ff       	call   0x10023130
10023446:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023449:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002344e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023452:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023455:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
1002345c:	10 
1002345d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023461:	f3 0f 11 86 08 01 00 	movss  DWORD PTR [esi+0x108],xmm0
10023468:	00 
10023469:	8b 81 4c 02 00 00    	mov    eax,DWORD PTR [ecx+0x24c]
1002346f:	83 f8 01             	cmp    eax,0x1
10023472:	74 0f                	je     0x10023483
10023474:	83 f8 05             	cmp    eax,0x5
10023477:	74 0a                	je     0x10023483
10023479:	c7 81 4c 02 00 00 01 	mov    DWORD PTR [ecx+0x24c],0x1
10023480:	00 00 00 
10023483:	5f                   	pop    edi
10023484:	5e                   	pop    esi
10023485:	8b e5                	mov    esp,ebp
10023487:	5d                   	pop    ebp
10023488:	c3                   	ret
