
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10051250 <.text+0x50250>:
10051250:	55                   	push   ebp
10051251:	8b ec                	mov    ebp,esp
10051253:	51                   	push   ecx
10051254:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051259:	56                   	push   esi
1005125a:	8b f1                	mov    esi,ecx
1005125c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10051262:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10051268:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005126e:	50                   	push   eax
1005126f:	68 48 ec 1a 10       	push   0x101aec48
10051274:	e8 f7 ec 08 00       	call   0x100dff70
10051279:	8d 50 01             	lea    edx,[eax+0x1]
1005127c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10051280:	8a 08                	mov    cl,BYTE PTR [eax]
10051282:	40                   	inc    eax
10051283:	84 c9                	test   cl,cl
10051285:	75 f9                	jne    0x10051280
10051287:	2b c2                	sub    eax,edx
10051289:	74 31                	je     0x100512bc
1005128b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051290:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10051296:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005129c:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100512a2:	50                   	push   eax
100512a3:	68 48 ec 1a 10       	push   0x101aec48
100512a8:	e8 c3 ec 08 00       	call   0x100dff70
100512ad:	50                   	push   eax
100512ae:	e8 39 e3 11 00       	call   0x1016f5ec
100512b3:	d9 9e 7c 01 00 00    	fstp   DWORD PTR [esi+0x17c]
100512b9:	83 c4 04             	add    esp,0x4
100512bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100512c1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100512c7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100512cd:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100512d3:	50                   	push   eax
100512d4:	68 5c ec 1a 10       	push   0x101aec5c
100512d9:	e8 92 ec 08 00       	call   0x100dff70
100512de:	8d 50 01             	lea    edx,[eax+0x1]
100512e1:	8a 08                	mov    cl,BYTE PTR [eax]
100512e3:	40                   	inc    eax
100512e4:	84 c9                	test   cl,cl
100512e6:	75 f9                	jne    0x100512e1
100512e8:	2b c2                	sub    eax,edx
100512ea:	74 31                	je     0x1005131d
100512ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100512f1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100512f7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100512fd:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10051303:	50                   	push   eax
10051304:	68 5c ec 1a 10       	push   0x101aec5c
10051309:	e8 62 ec 08 00       	call   0x100dff70
1005130e:	50                   	push   eax
1005130f:	e8 d8 e2 11 00       	call   0x1016f5ec
10051314:	d9 9e 80 01 00 00    	fstp   DWORD PTR [esi+0x180]
1005131a:	83 c4 04             	add    esp,0x4
1005131d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051322:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10051328:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005132e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10051334:	50                   	push   eax
10051335:	68 6c ec 1a 10       	push   0x101aec6c
1005133a:	e8 31 ec 08 00       	call   0x100dff70
1005133f:	8d 50 01             	lea    edx,[eax+0x1]
10051342:	8a 08                	mov    cl,BYTE PTR [eax]
10051344:	40                   	inc    eax
10051345:	84 c9                	test   cl,cl
10051347:	75 f9                	jne    0x10051342
10051349:	2b c2                	sub    eax,edx
1005134b:	74 31                	je     0x1005137e
1005134d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051352:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10051358:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005135e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10051364:	50                   	push   eax
10051365:	68 6c ec 1a 10       	push   0x101aec6c
1005136a:	e8 01 ec 08 00       	call   0x100dff70
1005136f:	50                   	push   eax
10051370:	e8 77 e2 11 00       	call   0x1016f5ec
10051375:	d9 9e 84 01 00 00    	fstp   DWORD PTR [esi+0x184]
1005137b:	83 c4 04             	add    esp,0x4
1005137e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10051383:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10051389:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005138f:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10051395:	50                   	push   eax
10051396:	68 7c ec 1a 10       	push   0x101aec7c
1005139b:	e8 d0 eb 08 00       	call   0x100dff70
100513a0:	8d 50 01             	lea    edx,[eax+0x1]
100513a3:	8a 08                	mov    cl,BYTE PTR [eax]
100513a5:	40                   	inc    eax
100513a6:	84 c9                	test   cl,cl
100513a8:	75 f9                	jne    0x100513a3
100513aa:	2b c2                	sub    eax,edx
100513ac:	74 31                	je     0x100513df
100513ae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100513b3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100513b9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100513bf:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100513c5:	50                   	push   eax
100513c6:	68 7c ec 1a 10       	push   0x101aec7c
100513cb:	e8 a0 eb 08 00       	call   0x100dff70
100513d0:	50                   	push   eax
100513d1:	e8 88 a1 11 00       	call   0x1016b55e
100513d6:	83 c4 04             	add    esp,0x4
100513d9:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
100513df:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100513e5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100513e8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100513ee:	6a 00                	push   0x0
100513f0:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
100513f6:	6a 01                	push   0x1
100513f8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100513fe:	f3 0f 10 86 7c 01 00 	movss  xmm0,DWORD PTR [esi+0x17c]
10051405:	00 
10051406:	83 c4 0c             	add    esp,0xc
10051409:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1005140e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10051414:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
1005141b:	00 
1005141c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10051421:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10051427:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
1005142e:	00 
1005142f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10051434:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1005143a:	ff b6 88 01 00 00    	push   DWORD PTR [esi+0x188]
10051440:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10051446:	6a 01                	push   0x1
10051448:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1005144e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10051454:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005145a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005145d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051463:	6a 00                	push   0x0
10051465:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1005146b:	6a 01                	push   0x1
1005146d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10051473:	83 c4 18             	add    esp,0x18
10051476:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1005147d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10051483:	6a 00                	push   0x0
10051485:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1005148b:	6a 00                	push   0x0
1005148d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10051493:	83 c4 0c             	add    esp,0xc
10051496:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1005149c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100514a2:	8b ce                	mov    ecx,esi
100514a4:	66 0f 6e 86 88 01 00 	movd   xmm0,DWORD PTR [esi+0x188]
100514ab:	00 
100514ac:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100514af:	6a 00                	push   0x0
100514b1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100514b4:	6a 01                	push   0x1
100514b6:	6a 12                	push   0x12
100514b8:	f3 0f 11 80 74 02 00 	movss  DWORD PTR [eax+0x274],xmm0
100514bf:	00 
100514c0:	8b 06                	mov    eax,DWORD PTR [esi]
100514c2:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100514c8:	c6 86 78 01 00 00 01 	mov    BYTE PTR [esi+0x178],0x1
100514cf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100514d4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100514d8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100514de:	0f 5a c0             	cvtps2pd xmm0,xmm0
100514e1:	f2 0f 58 05 78 13 1a 	addsd  xmm0,QWORD PTR ds:0x101a1378
100514e8:	10 
100514e9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100514ed:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
100514f4:	00 
100514f5:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
100514fc:	00 
100514fd:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10051504:	00 
10051505:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10051508:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005150e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10051511:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10051517:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005151d:	83 c4 04             	add    esp,0x4
10051520:	50                   	push   eax
10051521:	e8 6a de fb ff       	call   0x1000f390
10051526:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005152b:	83 c4 08             	add    esp,0x8
1005152e:	d8 00                	fadd   DWORD PTR [eax]
10051530:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10051536:	5e                   	pop    esi
10051537:	8b e5                	mov    esp,ebp
10051539:	5d                   	pop    ebp
1005153a:	c3                   	ret
