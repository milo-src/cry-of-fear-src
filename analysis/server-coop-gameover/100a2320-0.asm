
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a2320 <.text+0xa1320>:
100a2320:	68 14 a4 1c 10       	push   0x101ca414
100a2325:	6a 00                	push   0x0
100a2327:	e8 34 61 07 00       	call   0x10118460
100a232c:	83 c4 08             	add    esp,0x8
100a232f:	85 c0                	test   eax,eax
100a2331:	74 19                	je     0x100a234c
100a2333:	68 14 a4 1c 10       	push   0x101ca414
100a2338:	50                   	push   eax
100a2339:	c7 40 78 00 00 00 00 	mov    DWORD PTR [eax+0x78],0x0
100a2340:	e8 1b 61 07 00       	call   0x10118460
100a2345:	83 c4 08             	add    esp,0x8
100a2348:	85 c0                	test   eax,eax
100a234a:	75 e7                	jne    0x100a2333
100a234c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a2351:	57                   	push   edi
100a2352:	bf 01 00 00 00       	mov    edi,0x1
100a2357:	39 b8 90 00 00 00    	cmp    DWORD PTR [eax+0x90],edi
100a235d:	0f 8c 47 01 00 00    	jl     0x100a24aa
100a2363:	56                   	push   esi
100a2364:	57                   	push   edi
100a2365:	e8 16 73 07 00       	call   0x10119680
100a236a:	8b f0                	mov    esi,eax
100a236c:	83 c4 04             	add    esp,0x4
100a236f:	85 f6                	test   esi,esi
100a2371:	0f 84 20 01 00 00    	je     0x100a2497
100a2377:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a237a:	0f 57 c9             	xorps  xmm1,xmm1
100a237d:	f3 0f 10 81 64 02 00 	movss  xmm0,DWORD PTR [ecx+0x264]
100a2384:	00 
100a2385:	0f 2e c1             	ucomiss xmm0,xmm1
100a2388:	9f                   	lahf
100a2389:	f6 c4 44             	test   ah,0x44
100a238c:	0f 8a 05 01 00 00    	jp     0x100a2497
100a2392:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a2397:	8b ce                	mov    ecx,esi
100a2399:	6a 00                	push   0x0
100a239b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100a239f:	f3 0f 58 05 e0 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ee0
100a23a6:	10 
100a23a7:	c6 86 28 1f 00 00 00 	mov    BYTE PTR [esi+0x1f28],0x0
100a23ae:	c6 86 e8 04 00 00 01 	mov    BYTE PTR [esi+0x4e8],0x1
100a23b5:	f3 0f 11 86 24 1f 00 	movss  DWORD PTR [esi+0x1f24],xmm0
100a23bc:	00 
100a23bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a23c2:	8b 00                	mov    eax,DWORD PTR [eax]
100a23c4:	89 86 ec 04 00 00    	mov    DWORD PTR [esi+0x4ec],eax
100a23ca:	c7 86 f0 04 00 00 0a 	mov    DWORD PTR [esi+0x4f0],0xa
100a23d1:	00 00 00 
100a23d4:	e8 17 cc 03 00       	call   0x100deff0
100a23d9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a23dc:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
100a23e3:	00 00 00 
100a23e6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a23e9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a23ef:	6a 00                	push   0x0
100a23f1:	ff 35 7c 66 22 10    	push   DWORD PTR ds:0x1022667c
100a23f7:	6a 01                	push   0x1
100a23f9:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a23ff:	6a 00                	push   0x0
100a2401:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a2407:	6a 02                	push   0x2
100a2409:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a240f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a2415:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a2418:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a241e:	6a 00                	push   0x0
100a2420:	ff 35 58 66 22 10    	push   DWORD PTR ds:0x10226658
100a2426:	6a 01                	push   0x1
100a2428:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a242e:	68 28 a4 1c 10       	push   0x101ca428
100a2433:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a2439:	6a 00                	push   0x0
100a243b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a2441:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a2447:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a244a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a2450:	6a 00                	push   0x0
100a2452:	ff 35 44 65 22 10    	push   DWORD PTR ds:0x10226544
100a2458:	6a 01                	push   0x1
100a245a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a2460:	83 c4 40             	add    esp,0x40
100a2463:	6a 01                	push   0x1
100a2465:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a246b:	6a 01                	push   0x1
100a246d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a2473:	83 c4 04             	add    esp,0x4
100a2476:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a247d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a2483:	68 34 a4 1c 10       	push   0x101ca434
100a2488:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a248e:	83 c4 08             	add    esp,0x8
100a2491:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a2497:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a249c:	47                   	inc    edi
100a249d:	3b b8 90 00 00 00    	cmp    edi,DWORD PTR [eax+0x90]
100a24a3:	0f 8e bb fe ff ff    	jle    0x100a2364
100a24a9:	5e                   	pop    esi
100a24aa:	5f                   	pop    edi
100a24ab:	c2 10 00             	ret    0x10
