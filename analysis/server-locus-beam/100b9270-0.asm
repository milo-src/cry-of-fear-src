
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b9270 <.text+0xb8270>:
100b9270:	55                   	push   ebp
100b9271:	8b ec                	mov    ebp,esp
100b9273:	53                   	push   ebx
100b9274:	56                   	push   esi
100b9275:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b9278:	ba 28 2b 1d 10       	mov    edx,0x101d2b28
100b927d:	57                   	push   edi
100b927e:	8b f9                	mov    edi,ecx
100b9280:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
100b9283:	8b c3                	mov    eax,ebx
100b9285:	8a 08                	mov    cl,BYTE PTR [eax]
100b9287:	3a 0a                	cmp    cl,BYTE PTR [edx]
100b9289:	75 1a                	jne    0x100b92a5
100b928b:	84 c9                	test   cl,cl
100b928d:	74 12                	je     0x100b92a1
100b928f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100b9292:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100b9295:	75 0e                	jne    0x100b92a5
100b9297:	83 c0 02             	add    eax,0x2
100b929a:	83 c2 02             	add    edx,0x2
100b929d:	84 c9                	test   cl,cl
100b929f:	75 e4                	jne    0x100b9285
100b92a1:	33 c0                	xor    eax,eax
100b92a3:	eb 05                	jmp    0x100b92aa
100b92a5:	1b c0                	sbb    eax,eax
100b92a7:	83 c8 01             	or     eax,0x1
100b92aa:	85 c0                	test   eax,eax
100b92ac:	75 20                	jne    0x100b92ce
100b92ae:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b92b1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100b92b7:	83 c4 04             	add    esp,0x4
100b92ba:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
100b92c0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b92c7:	5f                   	pop    edi
100b92c8:	5e                   	pop    esi
100b92c9:	5b                   	pop    ebx
100b92ca:	5d                   	pop    ebp
100b92cb:	c2 04 00             	ret    0x4
100b92ce:	b9 38 13 1c 10       	mov    ecx,0x101c1338
100b92d3:	8b c3                	mov    eax,ebx
100b92d5:	8a 10                	mov    dl,BYTE PTR [eax]
100b92d7:	3a 11                	cmp    dl,BYTE PTR [ecx]
100b92d9:	75 1a                	jne    0x100b92f5
100b92db:	84 d2                	test   dl,dl
100b92dd:	74 12                	je     0x100b92f1
100b92df:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100b92e2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100b92e5:	75 0e                	jne    0x100b92f5
100b92e7:	83 c0 02             	add    eax,0x2
100b92ea:	83 c1 02             	add    ecx,0x2
100b92ed:	84 d2                	test   dl,dl
100b92ef:	75 e4                	jne    0x100b92d5
100b92f1:	33 c0                	xor    eax,eax
100b92f3:	eb 05                	jmp    0x100b92fa
100b92f5:	1b c0                	sbb    eax,eax
100b92f7:	83 c8 01             	or     eax,0x1
100b92fa:	85 c0                	test   eax,eax
100b92fc:	75 20                	jne    0x100b931e
100b92fe:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9301:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100b9307:	83 c4 04             	add    esp,0x4
100b930a:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
100b9310:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b9317:	5f                   	pop    edi
100b9318:	5e                   	pop    esi
100b9319:	5b                   	pop    ebx
100b931a:	5d                   	pop    ebp
100b931b:	c2 04 00             	ret    0x4
100b931e:	b9 34 2b 1d 10       	mov    ecx,0x101d2b34
100b9323:	8b c3                	mov    eax,ebx
100b9325:	8a 10                	mov    dl,BYTE PTR [eax]
100b9327:	3a 11                	cmp    dl,BYTE PTR [ecx]
100b9329:	75 1a                	jne    0x100b9345
100b932b:	84 d2                	test   dl,dl
100b932d:	74 12                	je     0x100b9341
100b932f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100b9332:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100b9335:	75 0e                	jne    0x100b9345
100b9337:	83 c0 02             	add    eax,0x2
100b933a:	83 c1 02             	add    ecx,0x2
100b933d:	84 d2                	test   dl,dl
100b933f:	75 e4                	jne    0x100b9325
100b9341:	33 c0                	xor    eax,eax
100b9343:	eb 05                	jmp    0x100b934a
100b9345:	1b c0                	sbb    eax,eax
100b9347:	83 c8 01             	or     eax,0x1
100b934a:	85 c0                	test   eax,eax
100b934c:	75 20                	jne    0x100b936e
100b934e:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9351:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100b9357:	83 c4 04             	add    esp,0x4
100b935a:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
100b9360:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b9367:	5f                   	pop    edi
100b9368:	5e                   	pop    esi
100b9369:	5b                   	pop    ebx
100b936a:	5d                   	pop    ebp
100b936b:	c2 04 00             	ret    0x4
100b936e:	68 40 2b 1d 10       	push   0x101d2b40
100b9373:	53                   	push   ebx
100b9374:	e8 27 18 f5 ff       	call   0x1000aba0
100b9379:	83 c4 08             	add    esp,0x8
100b937c:	85 c0                	test   eax,eax
100b937e:	74 20                	je     0x100b93a0
100b9380:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9383:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100b9389:	83 c4 04             	add    esp,0x4
100b938c:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
100b9392:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b9399:	5f                   	pop    edi
100b939a:	5e                   	pop    esi
100b939b:	5b                   	pop    ebx
100b939c:	5d                   	pop    ebp
100b939d:	c2 04 00             	ret    0x4
100b93a0:	68 4c 2b 1d 10       	push   0x101d2b4c
100b93a5:	53                   	push   ebx
100b93a6:	e8 f5 17 f5 ff       	call   0x1000aba0
100b93ab:	83 c4 08             	add    esp,0x8
100b93ae:	85 c0                	test   eax,eax
100b93b0:	74 1f                	je     0x100b93d1
100b93b2:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b93b5:	e8 a4 21 0b 00       	call   0x1016b55e
100b93ba:	83 c4 04             	add    esp,0x4
100b93bd:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
100b93c3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b93ca:	5f                   	pop    edi
100b93cb:	5e                   	pop    esi
100b93cc:	5b                   	pop    ebx
100b93cd:	5d                   	pop    ebp
100b93ce:	c2 04 00             	ret    0x4
100b93d1:	68 58 2b 1d 10       	push   0x101d2b58
100b93d6:	53                   	push   ebx
100b93d7:	e8 c4 17 f5 ff       	call   0x1000aba0
100b93dc:	83 c4 08             	add    esp,0x8
100b93df:	85 c0                	test   eax,eax
100b93e1:	74 1f                	je     0x100b9402
100b93e3:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b93e6:	e8 73 21 0b 00       	call   0x1016b55e
100b93eb:	83 c4 04             	add    esp,0x4
100b93ee:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
100b93f4:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b93fb:	5f                   	pop    edi
100b93fc:	5e                   	pop    esi
100b93fd:	5b                   	pop    ebx
100b93fe:	5d                   	pop    ebp
100b93ff:	c2 04 00             	ret    0x4
100b9402:	68 68 2b 1d 10       	push   0x101d2b68
100b9407:	53                   	push   ebx
100b9408:	e8 93 17 f5 ff       	call   0x1000aba0
100b940d:	83 c4 08             	add    esp,0x8
100b9410:	85 c0                	test   eax,eax
100b9412:	74 1f                	je     0x100b9433
100b9414:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9417:	e8 d0 61 0b 00       	call   0x1016f5ec
100b941c:	83 c4 04             	add    esp,0x4
100b941f:	d9 9f f4 00 00 00    	fstp   DWORD PTR [edi+0xf4]
100b9425:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b942c:	5f                   	pop    edi
100b942d:	5e                   	pop    esi
100b942e:	5b                   	pop    ebx
100b942f:	5d                   	pop    ebp
100b9430:	c2 04 00             	ret    0x4
100b9433:	68 10 fc 1b 10       	push   0x101bfc10
100b9438:	53                   	push   ebx
100b9439:	e8 62 17 f5 ff       	call   0x1000aba0
100b943e:	83 c4 08             	add    esp,0x8
100b9441:	85 c0                	test   eax,eax
100b9443:	74 1f                	je     0x100b9464
100b9445:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9448:	e8 11 21 0b 00       	call   0x1016b55e
100b944d:	83 c4 04             	add    esp,0x4
100b9450:	89 87 f8 00 00 00    	mov    DWORD PTR [edi+0xf8],eax
100b9456:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b945d:	5f                   	pop    edi
100b945e:	5e                   	pop    esi
100b945f:	5b                   	pop    ebx
100b9460:	5d                   	pop    ebp
100b9461:	c2 04 00             	ret    0x4
100b9464:	68 74 2b 1d 10       	push   0x101d2b74
100b9469:	53                   	push   ebx
100b946a:	e8 31 17 f5 ff       	call   0x1000aba0
100b946f:	83 c4 08             	add    esp,0x8
100b9472:	85 c0                	test   eax,eax
100b9474:	74 1f                	je     0x100b9495
100b9476:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b9479:	e8 6e 61 0b 00       	call   0x1016f5ec
100b947e:	83 c4 04             	add    esp,0x4
100b9481:	d9 9f fc 00 00 00    	fstp   DWORD PTR [edi+0xfc]
100b9487:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b948e:	5f                   	pop    edi
100b948f:	5e                   	pop    esi
100b9490:	5b                   	pop    ebx
100b9491:	5d                   	pop    ebp
100b9492:	c2 04 00             	ret    0x4
100b9495:	68 80 2b 1d 10       	push   0x101d2b80
100b949a:	53                   	push   ebx
100b949b:	e8 00 17 f5 ff       	call   0x1000aba0
100b94a0:	83 c4 08             	add    esp,0x8
100b94a3:	85 c0                	test   eax,eax
100b94a5:	74 1f                	je     0x100b94c6
100b94a7:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b94aa:	e8 3d 61 0b 00       	call   0x1016f5ec
100b94af:	83 c4 04             	add    esp,0x4
100b94b2:	d9 9f 00 01 00 00    	fstp   DWORD PTR [edi+0x100]
100b94b8:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b94bf:	5f                   	pop    edi
100b94c0:	5e                   	pop    esi
100b94c1:	5b                   	pop    ebx
100b94c2:	5d                   	pop    ebp
100b94c3:	c2 04 00             	ret    0x4
100b94c6:	68 8c 2b 1d 10       	push   0x101d2b8c
100b94cb:	53                   	push   ebx
100b94cc:	e8 cf 16 f5 ff       	call   0x1000aba0
100b94d1:	83 c4 08             	add    esp,0x8
100b94d4:	85 c0                	test   eax,eax
100b94d6:	74 1f                	je     0x100b94f7
100b94d8:	ff 76 08             	push   DWORD PTR [esi+0x8]
100b94db:	e8 7e 20 0b 00       	call   0x1016b55e
100b94e0:	83 c4 04             	add    esp,0x4
100b94e3:	89 87 04 01 00 00    	mov    DWORD PTR [edi+0x104],eax
100b94e9:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100b94f0:	5f                   	pop    edi
100b94f1:	5e                   	pop    esi
100b94f2:	5b                   	pop    ebx
100b94f3:	5d                   	pop    ebp
100b94f4:	c2 04 00             	ret    0x4
100b94f7:	56                   	push   esi
100b94f8:	8b cf                	mov    ecx,edi
100b94fa:	e8 a1 46 f5 ff       	call   0x1000dba0
100b94ff:	5f                   	pop    edi
100b9500:	5e                   	pop    esi
100b9501:	5b                   	pop    ebx
100b9502:	5d                   	pop    ebp
100b9503:	c2 04 00             	ret    0x4
