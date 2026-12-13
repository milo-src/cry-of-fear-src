
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052120 <.text+0x51120>:
10052120:	55                   	push   ebp
10052121:	8b ec                	mov    ebp,esp
10052123:	83 ec 5c             	sub    esp,0x5c
10052126:	56                   	push   esi
10052127:	57                   	push   edi
10052128:	8b f9                	mov    edi,ecx
1005212a:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
10052131:	0f 85 9b 06 00 00    	jne    0x100527d2
10052137:	83 bf 40 01 00 00 00 	cmp    DWORD PTR [edi+0x140],0x0
1005213e:	0f 85 8e 06 00 00    	jne    0x100527d2
10052144:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005214a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005214d:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
10052154:	75 70                	jne    0x100521c6
10052156:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005215b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005215f:	0f 2f 87 b0 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1b0]
10052166:	0f 86 66 06 00 00    	jbe    0x100527d2
1005216c:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
10052173:	8b 07                	mov    eax,DWORD PTR [edi]
10052175:	6a 00                	push   0x0
10052177:	6a 01                	push   0x1
10052179:	0f 85 90 00 00 00    	jne    0x1005220f
1005217f:	80 bf 00 02 00 00 00 	cmp    BYTE PTR [edi+0x200],0x0
10052186:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1005218c:	75 04                	jne    0x10052192
1005218e:	6a 17                	push   0x17
10052190:	eb 02                	jmp    0x10052194
10052192:	6a 18                	push   0x18
10052194:	ff d0                	call   eax
10052196:	8b 07                	mov    eax,DWORD PTR [edi]
10052198:	8b cf                	mov    ecx,edi
1005219a:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
100521a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100521a5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100521a9:	0f 5a c0             	cvtps2pd xmm0,xmm0
100521ac:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100521b3:	10 
100521b4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100521b8:	f3 0f 11 87 b0 01 00 	movss  DWORD PTR [edi+0x1b0],xmm0
100521bf:	00 
100521c0:	5f                   	pop    edi
100521c1:	5e                   	pop    esi
100521c2:	8b e5                	mov    esp,ebp
100521c4:	5d                   	pop    ebp
100521c5:	c3                   	ret
100521c6:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
100521cd:	7f 4d                	jg     0x1005221c
100521cf:	83 bf b8 01 00 00 00 	cmp    DWORD PTR [edi+0x1b8],0x0
100521d6:	75 0e                	jne    0x100521e6
100521d8:	8b 07                	mov    eax,DWORD PTR [edi]
100521da:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
100521e0:	5f                   	pop    edi
100521e1:	5e                   	pop    esi
100521e2:	8b e5                	mov    esp,ebp
100521e4:	5d                   	pop    ebp
100521e5:	c3                   	ret
100521e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100521eb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100521ef:	0f 2f 87 b0 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1b0]
100521f6:	0f 86 d6 05 00 00    	jbe    0x100527d2
100521fc:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
10052203:	8b 07                	mov    eax,DWORD PTR [edi]
10052205:	6a 00                	push   0x0
10052207:	6a 01                	push   0x1
10052209:	0f 84 70 ff ff ff    	je     0x1005217f
1005220f:	6a 19                	push   0x19
10052211:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10052217:	e9 7a ff ff ff       	jmp    0x10052196
1005221c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052221:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
10052228:	10 
10052229:	6a 01                	push   0x1
1005222b:	ff b7 fc 01 00 00    	push   DWORD PTR [edi+0x1fc]
10052231:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10052236:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
1005223b:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
10052240:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
10052245:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
1005224a:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
1005224f:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
10052254:	f3 0f 59 c8          	mulss  xmm1,xmm0
10052258:	51                   	push   ecx
10052259:	f3 0f 59 f8          	mulss  xmm7,xmm0
1005225d:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10052262:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
10052267:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005226b:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
10052272:	10 
10052273:	f3 0f 59 d8          	mulss  xmm3,xmm0
10052277:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1005227c:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
10052281:	f3 0f 59 c8          	mulss  xmm1,xmm0
10052285:	f3 0f 59 d0          	mulss  xmm2,xmm0
10052289:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
10052290:	10 
10052291:	f3 0f 59 e8          	mulss  xmm5,xmm0
10052295:	f3 0f 59 e0          	mulss  xmm4,xmm0
10052299:	f3 0f 59 f0          	mulss  xmm6,xmm0
1005229d:	f3 0f 58 e9          	addss  xmm5,xmm1
100522a1:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
100522a8:	10 
100522a9:	f3 0f 58 e2          	addss  xmm4,xmm2
100522ad:	f3 0f 58 f3          	addss  xmm6,xmm3
100522b1:	f3 0f 58 ef          	addss  xmm5,xmm7
100522b5:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
100522ba:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
100522bf:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
100522c4:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
100522c9:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
100522ce:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
100522d3:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
100522d8:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
100522dd:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
100522e2:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100522e7:	f3 0f 59 c8          	mulss  xmm1,xmm0
100522eb:	f3 0f 59 f0          	mulss  xmm6,xmm0
100522ef:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100522f4:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100522f9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100522fc:	f3 0f 59 f8          	mulss  xmm7,xmm0
10052300:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10052307:	10 
10052308:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1005230f:	00 
10052310:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10052317:	00 
10052318:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1005231d:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10052322:	f3 0f 59 d8          	mulss  xmm3,xmm0
10052326:	f3 0f 59 c8          	mulss  xmm1,xmm0
1005232a:	f3 0f 59 d0          	mulss  xmm2,xmm0
1005232e:	f3 0f 58 eb          	addss  xmm5,xmm3
10052332:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10052339:	00 
1005233a:	f3 0f 58 e1          	addss  xmm4,xmm1
1005233e:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10052343:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
10052348:	f3 0f 58 e6          	addss  xmm4,xmm6
1005234c:	f3 0f 58 c2          	addss  xmm0,xmm2
10052350:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
10052355:	f3 0f 11 65 e4       	movss  DWORD PTR [ebp-0x1c],xmm4
1005235a:	f3 0f 58 c7          	addss  xmm0,xmm7
1005235e:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10052363:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10052368:	8d 45 ec             	lea    eax,[ebp-0x14]
1005236b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10052370:	50                   	push   eax
10052371:	8d 45 e0             	lea    eax,[ebp-0x20]
10052374:	50                   	push   eax
10052375:	e8 f6 ab 0c 00       	call   0x1011cf70
1005237a:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10052380:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052383:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10052389:	6a 00                	push   0x0
1005238b:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10052391:	6a 01                	push   0x1
10052393:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10052399:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005239c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100523a2:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100523a8:	50                   	push   eax
100523a9:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100523af:	68 e4 b5 1a 10       	push   0x101ab5e4
100523b4:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100523ba:	6a 01                	push   0x1
100523bc:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100523c2:	68 a4 24 1b 10       	push   0x101b24a4
100523c7:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100523cd:	6a 00                	push   0x0
100523cf:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100523d5:	83 c4 3c             	add    esp,0x3c
100523d8:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100523de:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100523e4:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
100523eb:	75 06                	jne    0x100523f3
100523ed:	ff 8f e4 01 00 00    	dec    DWORD PTR [edi+0x1e4]
100523f3:	b9 01 00 00 00       	mov    ecx,0x1
100523f8:	33 f6                	xor    esi,esi
100523fa:	39 88 14 28 00 00    	cmp    DWORD PTR [eax+0x2814],ecx
10052400:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052403:	0f 45 f1             	cmovne esi,ecx
10052406:	83 c0 74             	add    eax,0x74
10052409:	50                   	push   eax
1005240a:	e8 11 6f 0c 00       	call   0x10119320
1005240f:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10052415:	8d 55 d4             	lea    edx,[ebp-0x2c]
10052418:	83 c4 04             	add    esp,0x4
1005241b:	8b 01                	mov    eax,DWORD PTR [ecx]
1005241d:	52                   	push   edx
1005241e:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10052424:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052429:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
10052430:	10 
10052431:	f3 0f 10 65 d4       	movss  xmm4,DWORD PTR [ebp-0x2c]
10052436:	6a 00                	push   0x0
10052438:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1005243d:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
10052442:	f3 0f 10 58 48       	movss  xmm3,DWORD PTR [eax+0x48]
10052447:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005244d:	f3 0f 59 c8          	mulss  xmm1,xmm0
10052451:	6a 00                	push   0x0
10052453:	f3 0f 59 d0          	mulss  xmm2,xmm0
10052457:	6a 00                	push   0x0
10052459:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
1005245f:	f3 0f 59 d8          	mulss  xmm3,xmm0
10052463:	f3 0f 58 e1          	addss  xmm4,xmm1
10052467:	83 ec 08             	sub    esp,0x8
1005246a:	f3 0f 10 4d d8       	movss  xmm1,DWORD PTR [ebp-0x28]
1005246f:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [ebp-0x24]
10052474:	f3 0f 58 ca          	addss  xmm1,xmm2
10052478:	f3 0f 58 c3          	addss  xmm0,xmm3
1005247c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10052483:	00 
10052484:	f3 0f 11 65 c8       	movss  DWORD PTR [ebp-0x38],xmm4
10052489:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10052490:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
10052495:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1005249a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1005249d:	8d 45 c8             	lea    eax,[ebp-0x38]
100524a0:	50                   	push   eax
100524a1:	8d 41 08             	lea    eax,[ecx+0x8]
100524a4:	50                   	push   eax
100524a5:	0f b7 05 50 1f 23 10 	movzx  eax,WORD PTR ds:0x10231f50
100524ac:	51                   	push   ecx
100524ad:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100524b4:	50                   	push   eax
100524b5:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100524bb:	56                   	push   esi
100524bc:	ff 15 34 31 22 10    	call   DWORD PTR ds:0x10223134
100524c2:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100524c8:	83 c4 30             	add    esp,0x30
100524cb:	6a 00                	push   0x0
100524cd:	68 a4 03 1b 10       	push   0x101b03a4
100524d2:	e8 69 7d 09 00       	call   0x100ea240
100524d7:	6a 02                	push   0x2
100524d9:	6a 00                	push   0x0
100524db:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100524e1:	83 c4 08             	add    esp,0x8
100524e4:	83 e8 00             	sub    eax,0x0
100524e7:	74 33                	je     0x1005251c
100524e9:	83 e8 01             	sub    eax,0x1
100524ec:	74 12                	je     0x10052500
100524ee:	83 e8 01             	sub    eax,0x1
100524f1:	75 4e                	jne    0x10052541
100524f3:	83 ec 0c             	sub    esp,0xc
100524f6:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0xbf800000
100524fd:	bf 
100524fe:	eb 27                	jmp    0x10052527
10052500:	83 ec 0c             	sub    esp,0xc
10052503:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
1005250a:	3f 
1005250b:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10052512:	3f 
10052513:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
1005251a:	eb 1a                	jmp    0x10052536
1005251c:	83 ec 0c             	sub    esp,0xc
1005251f:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10052526:	3f 
10052527:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1005252e:	3f 
1005252f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10052536:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005253c:	e8 6f 6c 0a 00       	call   0x100f91b0
10052541:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10052547:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
1005254e:	10 
1005254f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052552:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
10052559:	40 00 00 
1005255c:	74 0d                	je     0x1005256b
1005255e:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
10052565:	10 
10052566:	0f 28 d0             	movaps xmm2,xmm0
10052569:	eb 18                	jmp    0x10052583
1005256b:	f3 0f 10 0d 24 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9724
10052572:	10 
10052573:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
1005257a:	10 
1005257b:	f3 0f 10 15 6c e0 1a 	movss  xmm2,DWORD PTR ds:0x101ae06c
10052582:	10 
10052583:	83 ec 10             	sub    esp,0x10
10052586:	83 c0 08             	add    eax,0x8
10052589:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
10052590:	40 
10052591:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
10052597:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1005259d:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100525a2:	50                   	push   eax
100525a3:	e8 38 78 0c 00       	call   0x10119de0
100525a8:	8b 07                	mov    eax,DWORD PTR [edi]
100525aa:	83 c4 14             	add    esp,0x14
100525ad:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
100525b4:	8b cf                	mov    ecx,edi
100525b6:	6a 00                	push   0x0
100525b8:	6a 01                	push   0x1
100525ba:	74 0a                	je     0x100525c6
100525bc:	6a 15                	push   0x15
100525be:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100525c4:	eb 17                	jmp    0x100525dd
100525c6:	80 bf 00 02 00 00 00 	cmp    BYTE PTR [edi+0x200],0x0
100525cd:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
100525d3:	74 04                	je     0x100525d9
100525d5:	6a 09                	push   0x9
100525d7:	eb 02                	jmp    0x100525db
100525d9:	6a 02                	push   0x2
100525db:	ff d0                	call   eax
100525dd:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100525e3:	6a 05                	push   0x5
100525e5:	e8 66 04 0a 00       	call   0x100f2a50
100525ea:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
100525f0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100525f3:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
100525fa:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10052600:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052603:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
10052608:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
1005260d:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
10052612:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
10052617:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
1005261c:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
10052621:	8d 45 bc             	lea    eax,[ebp-0x44]
10052624:	50                   	push   eax
10052625:	f3 0f 11 55 bc       	movss  DWORD PTR [ebp-0x44],xmm2
1005262a:	f3 0f 11 4d c0       	movss  DWORD PTR [ebp-0x40],xmm1
1005262f:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
10052634:	e8 e7 6c 0c 00       	call   0x10119320
10052639:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005263f:	8d 55 a4             	lea    edx,[ebp-0x5c]
10052642:	83 c4 04             	add    esp,0x4
10052645:	8b 01                	mov    eax,DWORD PTR [ecx]
10052647:	52                   	push   edx
10052648:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1005264e:	51                   	push   ecx
1005264f:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10052655:	8d 45 b0             	lea    eax,[ebp-0x50]
10052658:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1005265f:	50                   	push   eax
10052660:	e8 3b d8 08 00       	call   0x100dfea0
10052665:	f3 0f 10 87 98 01 00 	movss  xmm0,DWORD PTR [edi+0x198]
1005266c:	00 
1005266d:	f3 0f 58 87 9c 01 00 	addss  xmm0,DWORD PTR [edi+0x19c]
10052674:	00 
10052675:	f3 0f 11 87 9c 01 00 	movss  DWORD PTR [edi+0x19c],xmm0
1005267c:	00 
1005267d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052682:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052686:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005268c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005268f:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
10052696:	10 
10052697:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005269b:	f3 0f 11 87 a0 01 00 	movss  DWORD PTR [edi+0x1a0],xmm0
100526a2:	00 
100526a3:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
100526a9:	ff 70 04             	push   DWORD PTR [eax+0x4]
100526ac:	f3 0f 2c 05 54 68 22 	cvttss2si eax,DWORD PTR ds:0x10226854
100526b3:	10 
100526b4:	50                   	push   eax
100526b5:	8b 87 8c 01 00 00    	mov    eax,DWORD PTR [edi+0x18c]
100526bb:	6a 02                	push   0x2
100526bd:	6a 03                	push   0x3
100526bf:	83 ec 10             	sub    esp,0x10
100526c2:	8b cc                	mov    ecx,esp
100526c4:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
100526cb:	46 
100526cc:	83 ec 0c             	sub    esp,0xc
100526cf:	89 01                	mov    DWORD PTR [ecx],eax
100526d1:	8b 87 90 01 00 00    	mov    eax,DWORD PTR [edi+0x190]
100526d7:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100526da:	8b 87 94 01 00 00    	mov    eax,DWORD PTR [edi+0x194]
100526e0:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100526e3:	8b c4                	mov    eax,esp
100526e5:	f3 0f 10 45 b0       	movss  xmm0,DWORD PTR [ebp-0x50]
100526ea:	83 ec 0c             	sub    esp,0xc
100526ed:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100526f1:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
100526f6:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100526fb:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
10052700:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10052705:	8b c4                	mov    eax,esp
10052707:	f3 0f 10 45 a4       	movss  xmm0,DWORD PTR [ebp-0x5c]
1005270c:	6a 01                	push   0x1
1005270e:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10052712:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
10052717:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1005271c:	f3 0f 10 45 ac       	movss  xmm0,DWORD PTR [ebp-0x54]
10052721:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10052726:	8d 45 bc             	lea    eax,[ebp-0x44]
10052729:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005272f:	50                   	push   eax
10052730:	e8 6b 65 03 00       	call   0x10088ca0
10052735:	51                   	push   ecx
10052736:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005273c:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
10052743:	e8 b8 69 0a 00       	call   0x100f9100
10052748:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1005274e:	6a 01                	push   0x1
10052750:	51                   	push   ecx
10052751:	83 ec 0c             	sub    esp,0xc
10052754:	8b 01                	mov    eax,DWORD PTR [ecx]
10052756:	54                   	push   esp
10052757:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1005275d:	6a 01                	push   0x1
1005275f:	6a 00                	push   0x0
10052761:	68 3c 24 1b 10       	push   0x101b243c
10052766:	e8 d5 42 0c 00       	call   0x10116a40
1005276b:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10052771:	83 c4 20             	add    esp,0x20
10052774:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
1005277b:	00 00 00 
1005277e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052783:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052787:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1005278d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10052790:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10052797:	10 
10052798:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005279c:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
100527a3:	00 
100527a4:	80 bf 00 02 00 00 00 	cmp    BYTE PTR [edi+0x200],0x0
100527ab:	74 25                	je     0x100527d2
100527ad:	ff 87 f8 01 00 00    	inc    DWORD PTR [edi+0x1f8]
100527b3:	83 bf f8 01 00 00 03 	cmp    DWORD PTR [edi+0x1f8],0x3
100527ba:	7d 16                	jge    0x100527d2
100527bc:	8b 07                	mov    eax,DWORD PTR [edi]
100527be:	51                   	push   ecx
100527bf:	8b cf                	mov    ecx,edi
100527c1:	c7 04 24 cd cc 4c 3d 	mov    DWORD PTR [esp],0x3d4ccccd
100527c8:	ff 50 08             	call   DWORD PTR [eax+0x8]
100527cb:	c7 47 78 20 21 05 10 	mov    DWORD PTR [edi+0x78],0x10052120
100527d2:	5f                   	pop    edi
100527d3:	5e                   	pop    esi
100527d4:	8b e5                	mov    esp,ebp
100527d6:	5d                   	pop    ebp
100527d7:	c3                   	ret
