
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070310 <.text+0x6f310>:
10070310:	55                   	push   ebp
10070311:	8b ec                	mov    ebp,esp
10070313:	56                   	push   esi
10070314:	8b f1                	mov    esi,ecx
10070316:	0f 57 c0             	xorps  xmm0,xmm0
10070319:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007031c:	f3 0f 10 88 68 01 00 	movss  xmm1,DWORD PTR [eax+0x168]
10070323:	00 
10070324:	0f 2e c8             	ucomiss xmm1,xmm0
10070327:	9f                   	lahf
10070328:	f6 c4 44             	test   ah,0x44
1007032b:	0f 8a 47 02 00 00    	jp     0x10070578
10070331:	53                   	push   ebx
10070332:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10070335:	8b c3                	mov    eax,ebx
10070337:	57                   	push   edi
10070338:	83 e8 01             	sub    eax,0x1
1007033b:	74 48                	je     0x10070385
1007033d:	83 e8 02             	sub    eax,0x2
10070340:	74 27                	je     0x10070369
10070342:	83 e8 01             	sub    eax,0x1
10070345:	74 06                	je     0x1007034d
10070347:	53                   	push   ebx
10070348:	e9 ac 01 00 00       	jmp    0x100704f9
1007034d:	0f 2e c8             	ucomiss xmm1,xmm0
10070350:	ba 30 00 00 00       	mov    edx,0x30
10070355:	b9 04 00 00 00       	mov    ecx,0x4
1007035a:	9f                   	lahf
1007035b:	f6 c4 44             	test   ah,0x44
1007035e:	0f 4a ca             	cmovp  ecx,edx
10070361:	51                   	push   ecx
10070362:	8b ce                	mov    ecx,esi
10070364:	e9 90 01 00 00       	jmp    0x100704f9
10070369:	0f 2e c8             	ucomiss xmm1,xmm0
1007036c:	ba 30 00 00 00       	mov    edx,0x30
10070371:	b9 03 00 00 00       	mov    ecx,0x3
10070376:	9f                   	lahf
10070377:	f6 c4 44             	test   ah,0x44
1007037a:	0f 4a ca             	cmovp  ecx,edx
1007037d:	51                   	push   ecx
1007037e:	8b ce                	mov    ecx,esi
10070380:	e9 74 01 00 00       	jmp    0x100704f9
10070385:	0f 2e c8             	ucomiss xmm1,xmm0
10070388:	9f                   	lahf
10070389:	f6 c4 44             	test   ah,0x44
1007038c:	0f 8b 65 01 00 00    	jnp    0x100704f7
10070392:	6a 1e                	push   0x1e
10070394:	e8 b7 e5 f9 ff       	call   0x1000e950
10070399:	8b f8                	mov    edi,eax
1007039b:	0f 57 c9             	xorps  xmm1,xmm1
1007039e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100703a1:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100703a8:	00 
100703a9:	0f 2e c1             	ucomiss xmm0,xmm1
100703ac:	9f                   	lahf
100703ad:	f6 c4 44             	test   ah,0x44
100703b0:	0f 8b 4a 01 00 00    	jnp    0x10070500
100703b6:	83 be 80 03 00 00 02 	cmp    DWORD PTR [esi+0x380],0x2
100703bd:	0f 85 3d 01 00 00    	jne    0x10070500
100703c3:	8b 86 68 03 00 00    	mov    eax,DWORD PTR [esi+0x368]
100703c9:	3b 86 6c 03 00 00    	cmp    eax,DWORD PTR [esi+0x36c]
100703cf:	0f 8d 2b 01 00 00    	jge    0x10070500
100703d5:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100703db:	83 e8 00             	sub    eax,0x0
100703de:	0f 84 c0 00 00 00    	je     0x100704a4
100703e4:	83 e8 01             	sub    eax,0x1
100703e7:	74 64                	je     0x1007044d
100703e9:	83 e8 01             	sub    eax,0x1
100703ec:	0f 85 0e 01 00 00    	jne    0x10070500
100703f2:	68 64 97 1b 10       	push   0x101b9764
100703f7:	8b ce                	mov    ecx,esi
100703f9:	e8 b2 e5 f9 ff       	call   0x1000e9b0
100703fe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070401:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10070407:	74 1b                	je     0x10070424
10070409:	68 70 97 1b 10       	push   0x101b9770
1007040e:	8b ce                	mov    ecx,esi
10070410:	e8 9b e5 f9 ff       	call   0x1000e9b0
10070415:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070418:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1007041e:	0f 85 dc 00 00 00    	jne    0x10070500
10070424:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070429:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007042d:	0f 2f 86 74 03 00 00 	comiss xmm0,DWORD PTR [esi+0x374]
10070434:	0f 86 c6 00 00 00    	jbe    0x10070500
1007043a:	68 70 97 1b 10       	push   0x101b9770
1007043f:	8b ce                	mov    ecx,esi
10070441:	e8 7a 1c 05 00       	call   0x100c20c0
10070446:	5f                   	pop    edi
10070447:	5b                   	pop    ebx
10070448:	5e                   	pop    esi
10070449:	5d                   	pop    ebp
1007044a:	c2 04 00             	ret    0x4
1007044d:	68 48 97 1b 10       	push   0x101b9748
10070452:	8b ce                	mov    ecx,esi
10070454:	e8 57 e5 f9 ff       	call   0x1000e9b0
10070459:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007045c:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10070462:	74 1b                	je     0x1007047f
10070464:	68 58 97 1b 10       	push   0x101b9758
10070469:	8b ce                	mov    ecx,esi
1007046b:	e8 40 e5 f9 ff       	call   0x1000e9b0
10070470:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070473:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10070479:	0f 85 81 00 00 00    	jne    0x10070500
1007047f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070484:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10070488:	0f 2f 86 74 03 00 00 	comiss xmm0,DWORD PTR [esi+0x374]
1007048f:	76 6f                	jbe    0x10070500
10070491:	68 58 97 1b 10       	push   0x101b9758
10070496:	8b ce                	mov    ecx,esi
10070498:	e8 23 1c 05 00       	call   0x100c20c0
1007049d:	5f                   	pop    edi
1007049e:	5b                   	pop    ebx
1007049f:	5e                   	pop    esi
100704a0:	5d                   	pop    ebp
100704a1:	c2 04 00             	ret    0x4
100704a4:	68 28 97 1b 10       	push   0x101b9728
100704a9:	8b ce                	mov    ecx,esi
100704ab:	e8 00 e5 f9 ff       	call   0x1000e9b0
100704b0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100704b3:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
100704b9:	74 17                	je     0x100704d2
100704bb:	68 38 97 1b 10       	push   0x101b9738
100704c0:	8b ce                	mov    ecx,esi
100704c2:	e8 e9 e4 f9 ff       	call   0x1000e9b0
100704c7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100704ca:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
100704d0:	75 2e                	jne    0x10070500
100704d2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100704d7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100704db:	0f 2f 86 74 03 00 00 	comiss xmm0,DWORD PTR [esi+0x374]
100704e2:	76 1c                	jbe    0x10070500
100704e4:	68 38 97 1b 10       	push   0x101b9738
100704e9:	8b ce                	mov    ecx,esi
100704eb:	e8 d0 1b 05 00       	call   0x100c20c0
100704f0:	5f                   	pop    edi
100704f1:	5b                   	pop    ebx
100704f2:	5e                   	pop    esi
100704f3:	5d                   	pop    ebp
100704f4:	c2 04 00             	ret    0x4
100704f7:	6a 01                	push   0x1
100704f9:	e8 52 e4 f9 ff       	call   0x1000e950
100704fe:	8b f8                	mov    edi,eax
10070500:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10070503:	89 9e 14 02 00 00    	mov    DWORD PTR [esi+0x214],ebx
10070509:	83 ff ff             	cmp    edi,0xffffffff
1007050c:	7e 3c                	jle    0x1007054a
1007050e:	39 b9 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],edi
10070514:	75 09                	jne    0x1007051f
10070516:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1007051d:	75 0d                	jne    0x1007052c
1007051f:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
10070526:	00 00 00 
10070529:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007052c:	89 b9 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],edi
10070532:	8b ce                	mov    ecx,esi
10070534:	e8 a7 e4 f9 ff       	call   0x1000e9e0
10070539:	8b 06                	mov    eax,DWORD PTR [esi]
1007053b:	8b ce                	mov    ecx,esi
1007053d:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10070543:	5f                   	pop    edi
10070544:	5b                   	pop    ebx
10070545:	5e                   	pop    esi
10070546:	5d                   	pop    ebp
10070547:	c2 04 00             	ret    0x4
1007054a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007054f:	53                   	push   ebx
10070550:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10070556:	03 01                	add    eax,DWORD PTR [ecx]
10070558:	50                   	push   eax
10070559:	68 fc ae 1a 10       	push   0x101aaefc
1007055e:	6a 01                	push   0x1
10070560:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10070566:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070569:	83 c4 10             	add    esp,0x10
1007056c:	5f                   	pop    edi
1007056d:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10070574:	00 00 00 
10070577:	5b                   	pop    ebx
10070578:	5e                   	pop    esi
10070579:	5d                   	pop    ebp
1007057a:	c2 04 00             	ret    0x4
