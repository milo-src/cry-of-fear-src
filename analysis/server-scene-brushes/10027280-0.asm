
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027280 <.text+0x26280>:
10027280:	55                   	push   ebp
10027281:	8b ec                	mov    ebp,esp
10027283:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027288:	83 ec 54             	sub    esp,0x54
1002728b:	57                   	push   edi
1002728c:	8b f9                	mov    edi,ecx
1002728e:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
10027295:	00 
10027296:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10027299:	0f 87 b3 04 00 00    	ja     0x10027752
1002729f:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
100272a6:	0f 85 a6 04 00 00    	jne    0x10027752
100272ac:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100272b2:	56                   	push   esi
100272b3:	6a 64                	push   0x64
100272b5:	6a 00                	push   0x0
100272b7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100272ba:	83 ec 08             	sub    esp,0x8
100272bd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100272c4:	3f 
100272c5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100272cc:	68 f8 b8 1a 10       	push   0x101ab8f8
100272d1:	6a 01                	push   0x1
100272d3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100272d9:	e8 12 57 0d 00       	call   0x100fc9f0
100272de:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100272e4:	83 c4 1c             	add    esp,0x1c
100272e7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100272ea:	6a 64                	push   0x64
100272ec:	6a 00                	push   0x0
100272ee:	83 ec 08             	sub    esp,0x8
100272f1:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100272f8:	3f 
100272f9:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10027300:	68 d8 b8 1a 10       	push   0x101ab8d8
10027305:	6a 00                	push   0x0
10027307:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002730d:	e8 de 56 0d 00       	call   0x100fc9f0
10027312:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10027318:	6a 00                	push   0x0
1002731a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002731d:	83 c0 08             	add    eax,0x8
10027320:	50                   	push   eax
10027321:	ff 35 5c 65 22 10    	push   DWORD PTR ds:0x1022655c
10027327:	6a 05                	push   0x5
10027329:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002732f:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10027335:	83 c4 28             	add    esp,0x28
10027338:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002733b:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10027340:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10027345:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002734b:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10027351:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10027354:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10027359:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002735e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10027364:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1002736a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002736d:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10027372:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10027377:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002737d:	6a 28                	push   0x28
1002737f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10027385:	6a 01                	push   0x1
10027387:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002738d:	6a 1e                	push   0x1e
1002738f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10027395:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002739b:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100273a1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100273a4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100273aa:	6a 00                	push   0x0
100273ac:	ff 35 94 66 22 10    	push   DWORD PTR ds:0x10226694
100273b2:	6a 01                	push   0x1
100273b4:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100273ba:	83 c4 20             	add    esp,0x20
100273bd:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100273c3:	8b 07                	mov    eax,DWORD PTR [edi]
100273c5:	8b cf                	mov    ecx,edi
100273c7:	6a 00                	push   0x0
100273c9:	6a 01                	push   0x1
100273cb:	6a 03                	push   0x3
100273cd:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100273d3:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100273d9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100273dc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100273e2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100273e5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100273eb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100273f1:	83 c4 04             	add    esp,0x4
100273f4:	50                   	push   eax
100273f5:	e8 96 7f fe ff       	call   0x1000f390
100273fa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100273ff:	83 c4 08             	add    esp,0x8
10027402:	d8 00                	fadd   DWORD PTR [eax]
10027404:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1002740a:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002740d:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10027412:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
10027419:	00 
1002741a:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
10027421:	00 
10027422:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10027425:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1002742b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002742e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10027434:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002743a:	83 c4 04             	add    esp,0x4
1002743d:	50                   	push   eax
1002743e:	e8 4d 7f fe ff       	call   0x1000f390
10027443:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027448:	83 c4 08             	add    esp,0x8
1002744b:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10027451:	d8 00                	fadd   DWORD PTR [eax]
10027453:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10027456:	d9 9f d8 01 00 00    	fstp   DWORD PTR [edi+0x1d8]
1002745c:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10027463:	0f 84 e3 00 00 00    	je     0x1002754c
10027469:	8b 01                	mov    eax,DWORD PTR [ecx]
1002746b:	8d 55 e4             	lea    edx,[ebp-0x1c]
1002746e:	51                   	push   ecx
1002746f:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
10027476:	52                   	push   edx
10027477:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1002747d:	50                   	push   eax
1002747e:	6a 00                	push   0x0
10027480:	e8 2b 12 0f 00       	call   0x101186b0
10027485:	8b f0                	mov    esi,eax
10027487:	83 c4 0c             	add    esp,0xc
1002748a:	85 f6                	test   esi,esi
1002748c:	0f 84 bf 02 00 00    	je     0x10027751
10027492:	8b 16                	mov    edx,DWORD PTR [esi]
10027494:	8b ce                	mov    ecx,esi
10027496:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1002749c:	85 c0                	test   eax,eax
1002749e:	75 78                	jne    0x10027518
100274a0:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100274a6:	56                   	push   esi
100274a7:	8b 01                	mov    eax,DWORD PTR [ecx]
100274a9:	ff 90 54 01 00 00    	call   DWORD PTR [eax+0x154]
100274af:	85 c0                	test   eax,eax
100274b1:	74 65                	je     0x10027518
100274b3:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100274b9:	56                   	push   esi
100274ba:	8b 01                	mov    eax,DWORD PTR [ecx]
100274bc:	ff 90 14 01 00 00    	call   DWORD PTR [eax+0x114]
100274c2:	85 c0                	test   eax,eax
100274c4:	74 52                	je     0x10027518
100274c6:	8b 06                	mov    eax,DWORD PTR [esi]
100274c8:	8b ce                	mov    ecx,esi
100274ca:	ff 50 78             	call   DWORD PTR [eax+0x78]
100274cd:	85 c0                	test   eax,eax
100274cf:	74 47                	je     0x10027518
100274d1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100274d4:	8b 08                	mov    ecx,DWORD PTR [eax]
100274d6:	85 c9                	test   ecx,ecx
100274d8:	74 3e                	je     0x10027518
100274da:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100274df:	68 d8 60 1a 10       	push   0x101a60d8
100274e4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100274ea:	03 c1                	add    eax,ecx
100274ec:	50                   	push   eax
100274ed:	e8 fe 80 11 00       	call   0x1013f5f0
100274f2:	83 c4 08             	add    esp,0x8
100274f5:	85 c0                	test   eax,eax
100274f7:	74 1f                	je     0x10027518
100274f9:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100274ff:	8b 16                	mov    edx,DWORD PTR [esi]
10027501:	68 00 00 00 10       	push   0x10000000
10027506:	51                   	push   ecx
10027507:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002750a:	8b ce                	mov    ecx,esi
1002750c:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10027513:	50                   	push   eax
10027514:	50                   	push   eax
10027515:	ff 52 64             	call   DWORD PTR [edx+0x64]
10027518:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1002751e:	8d 55 e4             	lea    edx,[ebp-0x1c]
10027521:	51                   	push   ecx
10027522:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
10027529:	52                   	push   edx
1002752a:	8b 01                	mov    eax,DWORD PTR [ecx]
1002752c:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10027532:	50                   	push   eax
10027533:	56                   	push   esi
10027534:	e8 77 11 0f 00       	call   0x101186b0
10027539:	8b f0                	mov    esi,eax
1002753b:	83 c4 0c             	add    esp,0xc
1002753e:	85 f6                	test   esi,esi
10027540:	0f 85 4c ff ff ff    	jne    0x10027492
10027546:	5e                   	pop    esi
10027547:	5f                   	pop    edi
10027548:	8b e5                	mov    esp,ebp
1002754a:	5d                   	pop    ebp
1002754b:	c3                   	ret
1002754c:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1002754f:	83 c0 74             	add    eax,0x74
10027552:	50                   	push   eax
10027553:	e8 c8 1d 0f 00       	call   0x10119320
10027558:	8b 97 60 01 00 00    	mov    edx,DWORD PTR [edi+0x160]
1002755e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027563:	f3 0f 10 15 2c b9 1a 	movss  xmm2,DWORD PTR ds:0x101ab92c
1002756a:	10 
1002756b:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
1002756e:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10027573:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
10027578:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1002757d:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10027582:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
10027587:	f3 0f 58 89 78 01 00 	addss  xmm1,DWORD PTR [ecx+0x178]
1002758e:	00 
1002758f:	f3 0f 10 99 7c 01 00 	movss  xmm3,DWORD PTR [ecx+0x17c]
10027596:	00 
10027597:	f3 0f 10 69 0c       	movss  xmm5,DWORD PTR [ecx+0xc]
1002759c:	f3 0f 10 a1 80 01 00 	movss  xmm4,DWORD PTR [ecx+0x180]
100275a3:	00 
100275a4:	f3 0f 58 eb          	addss  xmm5,xmm3
100275a8:	f3 0f 10 71 10       	movss  xmm6,DWORD PTR [ecx+0x10]
100275ad:	8b b1 0c 02 00 00    	mov    esi,DWORD PTR [ecx+0x20c]
100275b3:	f3 0f 58 f4          	addss  xmm6,xmm4
100275b7:	f3 0f 59 c2          	mulss  xmm0,xmm2
100275bb:	f3 0f 59 fa          	mulss  xmm7,xmm2
100275bf:	f3 0f 58 c8          	addss  xmm1,xmm0
100275c3:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100275c8:	f3 0f 59 c2          	mulss  xmm0,xmm2
100275cc:	f3 0f 58 ef          	addss  xmm5,xmm7
100275d0:	f3 0f 58 f0          	addss  xmm6,xmm0
100275d4:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
100275d9:	f3 0f 11 6d f4       	movss  DWORD PTR [ebp-0xc],xmm5
100275de:	f3 0f 11 75 f8       	movss  DWORD PTR [ebp-0x8],xmm6
100275e3:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100275e6:	f3 0f 10 90 7c 01 00 	movss  xmm2,DWORD PTR [eax+0x17c]
100275ed:	00 
100275ee:	f3 0f 10 88 80 01 00 	movss  xmm1,DWORD PTR [eax+0x180]
100275f5:	00 
100275f6:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100275fb:	f3 0f 58 50 0c       	addss  xmm2,DWORD PTR [eax+0xc]
10027600:	f3 0f 58 48 10       	addss  xmm1,DWORD PTR [eax+0x10]
10027605:	f3 0f 58 80 78 01 00 	addss  xmm0,DWORD PTR [eax+0x178]
1002760c:	00 
1002760d:	8d 45 ac             	lea    eax,[ebp-0x54]
10027610:	50                   	push   eax
10027611:	56                   	push   esi
10027612:	6a 00                	push   0x0
10027614:	8d 45 f0             	lea    eax,[ebp-0x10]
10027617:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1002761c:	50                   	push   eax
1002761d:	8d 45 e4             	lea    eax,[ebp-0x1c]
10027620:	f3 0f 11 55 e8       	movss  DWORD PTR [ebp-0x18],xmm2
10027625:	50                   	push   eax
10027626:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
1002762b:	e8 d0 31 0f 00       	call   0x1011a800
10027630:	83 c4 18             	add    esp,0x18
10027633:	83 7d dc 00          	cmp    DWORD PTR [ebp-0x24],0x0
10027637:	0f 84 14 01 00 00    	je     0x10027751
1002763d:	51                   	push   ecx
1002763e:	8d 45 c0             	lea    eax,[ebp-0x40]
10027641:	c7 04 24 00 00 80 42 	mov    DWORD PTR [esp],0x42800000
10027648:	50                   	push   eax
10027649:	6a 00                	push   0x0
1002764b:	e8 60 10 0f 00       	call   0x101186b0
10027650:	8b f0                	mov    esi,eax
10027652:	83 c4 0c             	add    esp,0xc
10027655:	85 f6                	test   esi,esi
10027657:	0f 84 f4 00 00 00    	je     0x10027751
1002765d:	53                   	push   ebx
1002765e:	66 90                	xchg   ax,ax
10027660:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
10027663:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10027669:	8b 03                	mov    eax,DWORD PTR [ebx]
1002766b:	8b 91 98 00 00 00    	mov    edx,DWORD PTR [ecx+0x98]
10027671:	b9 18 b9 1a 10       	mov    ecx,0x101ab918
10027676:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
10027679:	03 c2                	add    eax,edx
1002767b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10027680:	8a 10                	mov    dl,BYTE PTR [eax]
10027682:	3a 11                	cmp    dl,BYTE PTR [ecx]
10027684:	75 1a                	jne    0x100276a0
10027686:	84 d2                	test   dl,dl
10027688:	74 12                	je     0x1002769c
1002768a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1002768d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10027690:	75 0e                	jne    0x100276a0
10027692:	83 c0 02             	add    eax,0x2
10027695:	83 c1 02             	add    ecx,0x2
10027698:	84 d2                	test   dl,dl
1002769a:	75 e4                	jne    0x10027680
1002769c:	33 c0                	xor    eax,eax
1002769e:	eb 05                	jmp    0x100276a5
100276a0:	1b c0                	sbb    eax,eax
100276a2:	83 c8 01             	or     eax,0x1
100276a5:	85 c0                	test   eax,eax
100276a7:	75 26                	jne    0x100276cf
100276a9:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100276af:	51                   	push   ecx
100276b0:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100276b7:	6a 03                	push   0x3
100276b9:	50                   	push   eax
100276ba:	50                   	push   eax
100276bb:	8b 83 cc 01 00 00    	mov    eax,DWORD PTR [ebx+0x1cc]
100276c1:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
100276c4:	50                   	push   eax
100276c5:	e8 26 a9 0d 00       	call   0x10101ff0
100276ca:	83 c4 14             	add    esp,0x14
100276cd:	eb 62                	jmp    0x10027731
100276cf:	8b 06                	mov    eax,DWORD PTR [esi]
100276d1:	8b ce                	mov    ecx,esi
100276d3:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100276d9:	85 c0                	test   eax,eax
100276db:	75 54                	jne    0x10027731
100276dd:	8b 06                	mov    eax,DWORD PTR [esi]
100276df:	8b ce                	mov    ecx,esi
100276e1:	ff 50 78             	call   DWORD PTR [eax+0x78]
100276e4:	8b d8                	mov    ebx,eax
100276e6:	85 db                	test   ebx,ebx
100276e8:	74 47                	je     0x10027731
100276ea:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100276ed:	8b 09                	mov    ecx,DWORD PTR [ecx]
100276ef:	85 c9                	test   ecx,ecx
100276f1:	74 3e                	je     0x10027731
100276f3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100276f8:	68 d8 60 1a 10       	push   0x101a60d8
100276fd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10027703:	03 c1                	add    eax,ecx
10027705:	50                   	push   eax
10027706:	e8 e5 7e 11 00       	call   0x1013f5f0
1002770b:	83 c4 08             	add    esp,0x8
1002770e:	85 c0                	test   eax,eax
10027710:	74 1f                	je     0x10027731
10027712:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10027718:	8b 13                	mov    edx,DWORD PTR [ebx]
1002771a:	68 00 00 00 10       	push   0x10000000
1002771f:	51                   	push   ecx
10027720:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10027723:	8b cb                	mov    ecx,ebx
10027725:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002772c:	50                   	push   eax
1002772d:	50                   	push   eax
1002772e:	ff 52 64             	call   DWORD PTR [edx+0x64]
10027731:	51                   	push   ecx
10027732:	8d 45 c0             	lea    eax,[ebp-0x40]
10027735:	c7 04 24 00 00 80 42 	mov    DWORD PTR [esp],0x42800000
1002773c:	50                   	push   eax
1002773d:	56                   	push   esi
1002773e:	e8 6d 0f 0f 00       	call   0x101186b0
10027743:	8b f0                	mov    esi,eax
10027745:	83 c4 0c             	add    esp,0xc
10027748:	85 f6                	test   esi,esi
1002774a:	0f 85 10 ff ff ff    	jne    0x10027660
10027750:	5b                   	pop    ebx
10027751:	5e                   	pop    esi
10027752:	5f                   	pop    edi
10027753:	8b e5                	mov    esp,ebp
10027755:	5d                   	pop    ebp
10027756:	c3                   	ret
