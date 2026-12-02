
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10097250 <.text+0x96250>:
10097250:	55                   	push   ebp
10097251:	8b ec                	mov    ebp,esp
10097253:	83 ec 0c             	sub    esp,0xc
10097256:	ba fc 15 1c 10       	mov    edx,0x101c15fc
1009725b:	53                   	push   ebx
1009725c:	56                   	push   esi
1009725d:	57                   	push   edi
1009725e:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10097261:	8b f1                	mov    esi,ecx
10097263:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
10097266:	8b c3                	mov    eax,ebx
10097268:	8a 08                	mov    cl,BYTE PTR [eax]
1009726a:	3a 0a                	cmp    cl,BYTE PTR [edx]
1009726c:	75 1a                	jne    0x10097288
1009726e:	84 c9                	test   cl,cl
10097270:	74 12                	je     0x10097284
10097272:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10097275:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10097278:	75 0e                	jne    0x10097288
1009727a:	83 c0 02             	add    eax,0x2
1009727d:	83 c2 02             	add    edx,0x2
10097280:	84 c9                	test   cl,cl
10097282:	75 e4                	jne    0x10097268
10097284:	33 c0                	xor    eax,eax
10097286:	eb 05                	jmp    0x1009728d
10097288:	1b c0                	sbb    eax,eax
1009728a:	83 c8 01             	or     eax,0x1
1009728d:	85 c0                	test   eax,eax
1009728f:	75 25                	jne    0x100972b6
10097291:	ff 77 08             	push   DWORD PTR [edi+0x8]
10097294:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1009729a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009729d:	83 c4 04             	add    esp,0x4
100972a0:	89 81 b8 00 00 00    	mov    DWORD PTR [ecx+0xb8],eax
100972a6:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100972ad:	5f                   	pop    edi
100972ae:	5e                   	pop    esi
100972af:	5b                   	pop    ebx
100972b0:	8b e5                	mov    esp,ebp
100972b2:	5d                   	pop    ebp
100972b3:	c2 04 00             	ret    0x4
100972b6:	b9 08 16 1c 10       	mov    ecx,0x101c1608
100972bb:	8b c3                	mov    eax,ebx
100972bd:	0f 1f 00             	nop    DWORD PTR [eax]
100972c0:	8a 10                	mov    dl,BYTE PTR [eax]
100972c2:	3a 11                	cmp    dl,BYTE PTR [ecx]
100972c4:	75 1a                	jne    0x100972e0
100972c6:	84 d2                	test   dl,dl
100972c8:	74 12                	je     0x100972dc
100972ca:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100972cd:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100972d0:	75 0e                	jne    0x100972e0
100972d2:	83 c0 02             	add    eax,0x2
100972d5:	83 c1 02             	add    ecx,0x2
100972d8:	84 d2                	test   dl,dl
100972da:	75 e4                	jne    0x100972c0
100972dc:	33 c0                	xor    eax,eax
100972de:	eb 05                	jmp    0x100972e5
100972e0:	1b c0                	sbb    eax,eax
100972e2:	83 c8 01             	or     eax,0x1
100972e5:	85 c0                	test   eax,eax
100972e7:	0f 85 90 00 00 00    	jne    0x1009737d
100972ed:	ff 77 08             	push   DWORD PTR [edi+0x8]
100972f0:	e8 69 42 0d 00       	call   0x1016b55e
100972f5:	83 c4 04             	add    esp,0x4
100972f8:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100972ff:	83 f8 04             	cmp    eax,0x4
10097302:	77 66                	ja     0x1009736a
10097304:	ff 24 85 e4 74 09 10 	jmp    DWORD PTR [eax*4+0x100974e4]
1009730b:	5f                   	pop    edi
1009730c:	c7 86 f4 00 00 00 00 	mov    DWORD PTR [esi+0xf4],0x0
10097313:	00 00 00 
10097316:	5e                   	pop    esi
10097317:	5b                   	pop    ebx
10097318:	8b e5                	mov    esp,ebp
1009731a:	5d                   	pop    ebp
1009731b:	c2 04 00             	ret    0x4
1009731e:	5f                   	pop    edi
1009731f:	c7 86 f4 00 00 00 01 	mov    DWORD PTR [esi+0xf4],0x1
10097326:	00 00 00 
10097329:	5e                   	pop    esi
1009732a:	5b                   	pop    ebx
1009732b:	8b e5                	mov    esp,ebp
1009732d:	5d                   	pop    ebp
1009732e:	c2 04 00             	ret    0x4
10097331:	5f                   	pop    edi
10097332:	c7 86 f4 00 00 00 02 	mov    DWORD PTR [esi+0xf4],0x2
10097339:	00 00 00 
1009733c:	5e                   	pop    esi
1009733d:	5b                   	pop    ebx
1009733e:	8b e5                	mov    esp,ebp
10097340:	5d                   	pop    ebp
10097341:	c2 04 00             	ret    0x4
10097344:	5f                   	pop    edi
10097345:	c7 86 f4 00 00 00 03 	mov    DWORD PTR [esi+0xf4],0x3
1009734c:	00 00 00 
1009734f:	5e                   	pop    esi
10097350:	5b                   	pop    ebx
10097351:	8b e5                	mov    esp,ebp
10097353:	5d                   	pop    ebp
10097354:	c2 04 00             	ret    0x4
10097357:	5f                   	pop    edi
10097358:	c7 86 f4 00 00 00 08 	mov    DWORD PTR [esi+0xf4],0x8
1009735f:	00 00 00 
10097362:	5e                   	pop    esi
10097363:	5b                   	pop    ebx
10097364:	8b e5                	mov    esp,ebp
10097366:	5d                   	pop    ebp
10097367:	c2 04 00             	ret    0x4
1009736a:	5f                   	pop    edi
1009736b:	c7 86 f4 00 00 00 09 	mov    DWORD PTR [esi+0xf4],0x9
10097372:	00 00 00 
10097375:	5e                   	pop    esi
10097376:	5b                   	pop    ebx
10097377:	8b e5                	mov    esp,ebp
10097379:	5d                   	pop    ebp
1009737a:	c2 04 00             	ret    0x4
1009737d:	b9 d4 fa 1b 10       	mov    ecx,0x101bfad4
10097382:	8b c3                	mov    eax,ebx
10097384:	8a 10                	mov    dl,BYTE PTR [eax]
10097386:	3a 11                	cmp    dl,BYTE PTR [ecx]
10097388:	75 1a                	jne    0x100973a4
1009738a:	84 d2                	test   dl,dl
1009738c:	74 12                	je     0x100973a0
1009738e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10097391:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10097394:	75 0e                	jne    0x100973a4
10097396:	83 c0 02             	add    eax,0x2
10097399:	83 c1 02             	add    ecx,0x2
1009739c:	84 d2                	test   dl,dl
1009739e:	75 e4                	jne    0x10097384
100973a0:	33 c0                	xor    eax,eax
100973a2:	eb 05                	jmp    0x100973a9
100973a4:	1b c0                	sbb    eax,eax
100973a6:	83 c8 01             	or     eax,0x1
100973a9:	85 c0                	test   eax,eax
100973ab:	75 22                	jne    0x100973cf
100973ad:	ff 77 08             	push   DWORD PTR [edi+0x8]
100973b0:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100973b6:	83 c4 04             	add    esp,0x4
100973b9:	89 86 1c 01 00 00    	mov    DWORD PTR [esi+0x11c],eax
100973bf:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100973c6:	5f                   	pop    edi
100973c7:	5e                   	pop    esi
100973c8:	5b                   	pop    ebx
100973c9:	8b e5                	mov    esp,ebp
100973cb:	5d                   	pop    ebp
100973cc:	c2 04 00             	ret    0x4
100973cf:	68 e0 fa 1b 10       	push   0x101bfae0
100973d4:	53                   	push   ebx
100973d5:	e8 c6 37 f7 ff       	call   0x1000aba0
100973da:	83 c4 08             	add    esp,0x8
100973dd:	85 c0                	test   eax,eax
100973df:	74 22                	je     0x10097403
100973e1:	ff 77 08             	push   DWORD PTR [edi+0x8]
100973e4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100973ea:	83 c4 04             	add    esp,0x4
100973ed:	89 86 20 01 00 00    	mov    DWORD PTR [esi+0x120],eax
100973f3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100973fa:	5f                   	pop    edi
100973fb:	5e                   	pop    esi
100973fc:	5b                   	pop    ebx
100973fd:	8b e5                	mov    esp,ebp
100973ff:	5d                   	pop    ebp
10097400:	c2 04 00             	ret    0x4
10097403:	68 f0 fa 1b 10       	push   0x101bfaf0
10097408:	53                   	push   ebx
10097409:	e8 92 37 f7 ff       	call   0x1000aba0
1009740e:	83 c4 08             	add    esp,0x8
10097411:	85 c0                	test   eax,eax
10097413:	74 21                	je     0x10097436
10097415:	ff 77 08             	push   DWORD PTR [edi+0x8]
10097418:	e8 41 41 0d 00       	call   0x1016b55e
1009741d:	83 c4 04             	add    esp,0x4
10097420:	89 86 24 01 00 00    	mov    DWORD PTR [esi+0x124],eax
10097426:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1009742d:	5f                   	pop    edi
1009742e:	5e                   	pop    esi
1009742f:	5b                   	pop    ebx
10097430:	8b e5                	mov    esp,ebp
10097432:	5d                   	pop    ebp
10097433:	c2 04 00             	ret    0x4
10097436:	68 fc fa 1b 10       	push   0x101bfafc
1009743b:	53                   	push   ebx
1009743c:	e8 5f 37 f7 ff       	call   0x1000aba0
10097441:	83 c4 08             	add    esp,0x8
10097444:	85 c0                	test   eax,eax
10097446:	74 21                	je     0x10097469
10097448:	ff 77 08             	push   DWORD PTR [edi+0x8]
1009744b:	e8 9c 81 0d 00       	call   0x1016f5ec
10097450:	83 c4 04             	add    esp,0x4
10097453:	d9 9e 28 01 00 00    	fstp   DWORD PTR [esi+0x128]
10097459:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10097460:	5f                   	pop    edi
10097461:	5e                   	pop    esi
10097462:	5b                   	pop    ebx
10097463:	8b e5                	mov    esp,ebp
10097465:	5d                   	pop    ebp
10097466:	c2 04 00             	ret    0x4
10097469:	68 08 fb 1b 10       	push   0x101bfb08
1009746e:	53                   	push   ebx
1009746f:	e8 2c 37 f7 ff       	call   0x1000aba0
10097474:	83 c4 08             	add    esp,0x8
10097477:	85 c0                	test   eax,eax
10097479:	74 56                	je     0x100974d1
1009747b:	ff 77 08             	push   DWORD PTR [edi+0x8]
1009747e:	81 c6 2c 01 00 00    	add    esi,0x12c
10097484:	56                   	push   esi
10097485:	e8 36 32 08 00       	call   0x1011a6c0
1009748a:	f3 0f 10 1e          	movss  xmm3,DWORD PTR [esi]
1009748e:	83 c4 08             	add    esp,0x8
10097491:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
10097496:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1009749b:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100974a2:	10 
100974a3:	f3 0f 59 d9          	mulss  xmm3,xmm1
100974a7:	f3 0f 59 d1          	mulss  xmm2,xmm1
100974ab:	f3 0f 59 c1          	mulss  xmm0,xmm1
100974af:	0f 14 da             	unpcklps xmm3,xmm2
100974b2:	66 0f d6 1e          	movq   QWORD PTR [esi],xmm3
100974b6:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100974bb:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100974be:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100974c1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100974c8:	5f                   	pop    edi
100974c9:	5e                   	pop    esi
100974ca:	5b                   	pop    ebx
100974cb:	8b e5                	mov    esp,ebp
100974cd:	5d                   	pop    ebp
100974ce:	c2 04 00             	ret    0x4
100974d1:	57                   	push   edi
100974d2:	8b ce                	mov    ecx,esi
100974d4:	e8 07 01 00 00       	call   0x100975e0
100974d9:	5f                   	pop    edi
100974da:	5e                   	pop    esi
100974db:	5b                   	pop    ebx
100974dc:	8b e5                	mov    esp,ebp
100974de:	5d                   	pop    ebp
100974df:	c2 04 00             	ret    0x4
