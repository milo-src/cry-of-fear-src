
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100792e0 <.text+0x782e0>:
100792e0:	56                   	push   esi
100792e1:	8b f1                	mov    esi,ecx
100792e3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100792e9:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100792f0:	00 00 00 
100792f3:	8b 80 08 1f 00 00    	mov    eax,DWORD PTR [eax+0x1f08]
100792f9:	83 f8 02             	cmp    eax,0x2
100792fc:	7d 18                	jge    0x10079316
100792fe:	8b 86 f8 01 00 00    	mov    eax,DWORD PTR [esi+0x1f8]
10079304:	85 c0                	test   eax,eax
10079306:	74 66                	je     0x1007936e
10079308:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
1007930f:	00 00 00 
10079312:	33 c0                	xor    eax,eax
10079314:	eb 58                	jmp    0x1007936e
10079316:	83 f8 05             	cmp    eax,0x5
10079319:	7f 1c                	jg     0x10079337
1007931b:	8b 86 f8 01 00 00    	mov    eax,DWORD PTR [esi+0x1f8]
10079321:	83 f8 01             	cmp    eax,0x1
10079324:	74 48                	je     0x1007936e
10079326:	c7 86 f8 01 00 00 01 	mov    DWORD PTR [esi+0x1f8],0x1
1007932d:	00 00 00 
10079330:	b8 01 00 00 00       	mov    eax,0x1
10079335:	eb 37                	jmp    0x1007936e
10079337:	8b 8e f8 01 00 00    	mov    ecx,DWORD PTR [esi+0x1f8]
1007933d:	83 f8 08             	cmp    eax,0x8
10079340:	8b c1                	mov    eax,ecx
10079342:	7f 16                	jg     0x1007935a
10079344:	83 f9 02             	cmp    ecx,0x2
10079347:	74 25                	je     0x1007936e
10079349:	c7 86 f8 01 00 00 02 	mov    DWORD PTR [esi+0x1f8],0x2
10079350:	00 00 00 
10079353:	b8 02 00 00 00       	mov    eax,0x2
10079358:	eb 14                	jmp    0x1007936e
1007935a:	83 f9 03             	cmp    ecx,0x3
1007935d:	74 0f                	je     0x1007936e
1007935f:	c7 86 f8 01 00 00 03 	mov    DWORD PTR [esi+0x1f8],0x3
10079366:	00 00 00 
10079369:	b8 03 00 00 00       	mov    eax,0x3
1007936e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10079371:	39 81 14 01 00 00    	cmp    DWORD PTR [ecx+0x114],eax
10079377:	74 1f                	je     0x10079398
10079379:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1007937f:	8b ce                	mov    ecx,esi
10079381:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079384:	8b 16                	mov    edx,DWORD PTR [esi]
10079386:	ff b0 14 01 00 00    	push   DWORD PTR [eax+0x114]
1007938c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10079392:	ff 92 9c 01 00 00    	call   DWORD PTR [edx+0x19c]
10079398:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007939e:	85 c9                	test   ecx,ecx
100793a0:	0f 84 df 00 00 00    	je     0x10079485
100793a6:	8b 01                	mov    eax,DWORD PTR [ecx]
100793a8:	ff 50 20             	call   DWORD PTR [eax+0x20]
100793ab:	85 c0                	test   eax,eax
100793ad:	0f 84 d2 00 00 00    	je     0x10079485
100793b3:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
100793ba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100793bd:	f3 0f 10 80 b4 01 00 	movss  xmm0,DWORD PTR [eax+0x1b4]
100793c4:	00 
100793c5:	74 5f                	je     0x10079426
100793c7:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100793ce:	9f                   	lahf
100793cf:	f6 c4 44             	test   ah,0x44
100793d2:	7b 34                	jnp    0x10079408
100793d4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100793da:	6a 64                	push   0x64
100793dc:	6a 00                	push   0x0
100793de:	83 ec 08             	sub    esp,0x8
100793e1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100793e4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100793eb:	3f 
100793ec:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100793f3:	68 e0 ba 1b 10       	push   0x101bbae0
100793f8:	6a 01                	push   0x1
100793fa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079400:	e8 eb 35 08 00       	call   0x100fc9f0
10079405:	83 c4 1c             	add    esp,0x1c
10079408:	6a 00                	push   0x0
1007940a:	6a 00                	push   0x0
1007940c:	68 48 9b 1a 10       	push   0x101a9b48
10079411:	6a 06                	push   0x6
10079413:	68 0c bb 1b 10       	push   0x101bbb0c
10079418:	68 f0 dc 1a 10       	push   0x101adcf0
1007941d:	8b ce                	mov    ecx,esi
1007941f:	e8 7c 2d 0a 00       	call   0x1011c1a0
10079424:	5e                   	pop    esi
10079425:	c3                   	ret
10079426:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1007942d:	9f                   	lahf
1007942e:	f6 c4 44             	test   ah,0x44
10079431:	7b 34                	jnp    0x10079467
10079433:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079439:	6a 64                	push   0x64
1007943b:	6a 00                	push   0x0
1007943d:	83 ec 08             	sub    esp,0x8
10079440:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10079443:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007944a:	3f 
1007944b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10079452:	68 b4 ba 1b 10       	push   0x101bbab4
10079457:	6a 01                	push   0x1
10079459:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007945f:	e8 8c 35 08 00       	call   0x100fc9f0
10079464:	83 c4 1c             	add    esp,0x1c
10079467:	6a 00                	push   0x0
10079469:	6a 00                	push   0x0
1007946b:	68 48 9b 1a 10       	push   0x101a9b48
10079470:	6a 01                	push   0x1
10079472:	68 0c bb 1b 10       	push   0x101bbb0c
10079477:	68 f0 dc 1a 10       	push   0x101adcf0
1007947c:	8b ce                	mov    ecx,esi
1007947e:	e8 1d 2d 0a 00       	call   0x1011c1a0
10079483:	5e                   	pop    esi
10079484:	c3                   	ret
10079485:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007948c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007948f:	f3 0f 10 80 b4 01 00 	movss  xmm0,DWORD PTR [eax+0x1b4]
10079496:	00 
10079497:	74 5f                	je     0x100794f8
10079499:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100794a0:	9f                   	lahf
100794a1:	f6 c4 44             	test   ah,0x44
100794a4:	7b 34                	jnp    0x100794da
100794a6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100794ac:	6a 64                	push   0x64
100794ae:	6a 00                	push   0x0
100794b0:	83 ec 08             	sub    esp,0x8
100794b3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100794b6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100794bd:	3f 
100794be:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100794c5:	68 e0 ba 1b 10       	push   0x101bbae0
100794ca:	6a 01                	push   0x1
100794cc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100794d2:	e8 19 35 08 00       	call   0x100fc9f0
100794d7:	83 c4 1c             	add    esp,0x1c
100794da:	6a 00                	push   0x0
100794dc:	6a 00                	push   0x0
100794de:	68 48 9b 1a 10       	push   0x101a9b48
100794e3:	6a 06                	push   0x6
100794e5:	68 f4 9a 1a 10       	push   0x101a9af4
100794ea:	68 f0 dc 1a 10       	push   0x101adcf0
100794ef:	8b ce                	mov    ecx,esi
100794f1:	e8 aa 2c 0a 00       	call   0x1011c1a0
100794f6:	5e                   	pop    esi
100794f7:	c3                   	ret
100794f8:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100794ff:	9f                   	lahf
10079500:	f6 c4 44             	test   ah,0x44
10079503:	7b 34                	jnp    0x10079539
10079505:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007950b:	6a 64                	push   0x64
1007950d:	6a 00                	push   0x0
1007950f:	83 ec 08             	sub    esp,0x8
10079512:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10079515:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007951c:	3f 
1007951d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10079524:	68 b4 ba 1b 10       	push   0x101bbab4
10079529:	6a 01                	push   0x1
1007952b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079531:	e8 ba 34 08 00       	call   0x100fc9f0
10079536:	83 c4 1c             	add    esp,0x1c
10079539:	6a 00                	push   0x0
1007953b:	6a 00                	push   0x0
1007953d:	68 48 9b 1a 10       	push   0x101a9b48
10079542:	6a 01                	push   0x1
10079544:	68 f4 9a 1a 10       	push   0x101a9af4
10079549:	68 f0 dc 1a 10       	push   0x101adcf0
1007954e:	8b ce                	mov    ecx,esi
10079550:	e8 4b 2c 0a 00       	call   0x1011c1a0
10079555:	5e                   	pop    esi
10079556:	c3                   	ret
