
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e5310 <.text+0xe4310>:
100e5310:	55                   	push   ebp
100e5311:	8b ec                	mov    ebp,esp
100e5313:	53                   	push   ebx
100e5314:	56                   	push   esi
100e5315:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100e5318:	8b d9                	mov    ebx,ecx
100e531a:	57                   	push   edi
100e531b:	ba a4 19 1c 10       	mov    edx,0x101c19a4
100e5320:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100e5323:	8b c7                	mov    eax,edi
100e5325:	8a 08                	mov    cl,BYTE PTR [eax]
100e5327:	3a 0a                	cmp    cl,BYTE PTR [edx]
100e5329:	75 1a                	jne    0x100e5345
100e532b:	84 c9                	test   cl,cl
100e532d:	74 12                	je     0x100e5341
100e532f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100e5332:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100e5335:	75 0e                	jne    0x100e5345
100e5337:	83 c0 02             	add    eax,0x2
100e533a:	83 c2 02             	add    edx,0x2
100e533d:	84 c9                	test   cl,cl
100e533f:	75 e4                	jne    0x100e5325
100e5341:	33 c0                	xor    eax,eax
100e5343:	eb 05                	jmp    0x100e534a
100e5345:	1b c0                	sbb    eax,eax
100e5347:	83 c8 01             	or     eax,0x1
100e534a:	85 c0                	test   eax,eax
100e534c:	75 2c                	jne    0x100e537a
100e534e:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e5351:	e8 96 a2 08 00       	call   0x1016f5ec
100e5356:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e5359:	83 c4 04             	add    esp,0x4
100e535c:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100e535f:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100e5364:	5f                   	pop    edi
100e5365:	f3 0f 11 80 dc 01 00 	movss  DWORD PTR [eax+0x1dc],xmm0
100e536c:	00 
100e536d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5374:	5e                   	pop    esi
100e5375:	5b                   	pop    ebx
100e5376:	5d                   	pop    ebp
100e5377:	c2 04 00             	ret    0x4
100e537a:	b9 d8 1a 1c 10       	mov    ecx,0x101c1ad8
100e537f:	8b c7                	mov    eax,edi
100e5381:	8a 10                	mov    dl,BYTE PTR [eax]
100e5383:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e5385:	75 1a                	jne    0x100e53a1
100e5387:	84 d2                	test   dl,dl
100e5389:	74 12                	je     0x100e539d
100e538b:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e538e:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e5391:	75 0e                	jne    0x100e53a1
100e5393:	83 c0 02             	add    eax,0x2
100e5396:	83 c1 02             	add    ecx,0x2
100e5399:	84 d2                	test   dl,dl
100e539b:	75 e4                	jne    0x100e5381
100e539d:	33 c0                	xor    eax,eax
100e539f:	eb 05                	jmp    0x100e53a6
100e53a1:	1b c0                	sbb    eax,eax
100e53a3:	83 c8 01             	or     eax,0x1
100e53a6:	85 c0                	test   eax,eax
100e53a8:	75 2c                	jne    0x100e53d6
100e53aa:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e53ad:	e8 3a a2 08 00       	call   0x1016f5ec
100e53b2:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e53b5:	83 c4 04             	add    esp,0x4
100e53b8:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100e53bb:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100e53c0:	5f                   	pop    edi
100e53c1:	f3 0f 11 80 e0 01 00 	movss  DWORD PTR [eax+0x1e0],xmm0
100e53c8:	00 
100e53c9:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e53d0:	5e                   	pop    esi
100e53d1:	5b                   	pop    ebx
100e53d2:	5d                   	pop    ebp
100e53d3:	c2 04 00             	ret    0x4
100e53d6:	b9 94 c2 1d 10       	mov    ecx,0x101dc294
100e53db:	8b c7                	mov    eax,edi
100e53dd:	0f 1f 00             	nop    DWORD PTR [eax]
100e53e0:	8a 10                	mov    dl,BYTE PTR [eax]
100e53e2:	3a 11                	cmp    dl,BYTE PTR [ecx]
100e53e4:	75 1a                	jne    0x100e5400
100e53e6:	84 d2                	test   dl,dl
100e53e8:	74 12                	je     0x100e53fc
100e53ea:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100e53ed:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100e53f0:	75 0e                	jne    0x100e5400
100e53f2:	83 c0 02             	add    eax,0x2
100e53f5:	83 c1 02             	add    ecx,0x2
100e53f8:	84 d2                	test   dl,dl
100e53fa:	75 e4                	jne    0x100e53e0
100e53fc:	33 c0                	xor    eax,eax
100e53fe:	eb 05                	jmp    0x100e5405
100e5400:	1b c0                	sbb    eax,eax
100e5402:	83 c8 01             	or     eax,0x1
100e5405:	85 c0                	test   eax,eax
100e5407:	75 1f                	jne    0x100e5428
100e5409:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e540c:	e8 db a1 08 00       	call   0x1016f5ec
100e5411:	83 c4 04             	add    esp,0x4
100e5414:	d9 9b dc 00 00 00    	fstp   DWORD PTR [ebx+0xdc]
100e541a:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5421:	5f                   	pop    edi
100e5422:	5e                   	pop    esi
100e5423:	5b                   	pop    ebx
100e5424:	5d                   	pop    ebp
100e5425:	c2 04 00             	ret    0x4
100e5428:	68 a0 c2 1d 10       	push   0x101dc2a0
100e542d:	57                   	push   edi
100e542e:	e8 6d 57 f2 ff       	call   0x1000aba0
100e5433:	83 c4 08             	add    esp,0x8
100e5436:	85 c0                	test   eax,eax
100e5438:	74 1f                	je     0x100e5459
100e543a:	ff 76 08             	push   DWORD PTR [esi+0x8]
100e543d:	e8 aa a1 08 00       	call   0x1016f5ec
100e5442:	83 c4 04             	add    esp,0x4
100e5445:	d9 9b e0 00 00 00    	fstp   DWORD PTR [ebx+0xe0]
100e544b:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100e5452:	5f                   	pop    edi
100e5453:	5e                   	pop    esi
100e5454:	5b                   	pop    ebx
100e5455:	5d                   	pop    ebp
100e5456:	c2 04 00             	ret    0x4
100e5459:	56                   	push   esi
100e545a:	8b cb                	mov    ecx,ebx
100e545c:	e8 3f 87 f2 ff       	call   0x1000dba0
100e5461:	5f                   	pop    edi
100e5462:	5e                   	pop    esi
100e5463:	5b                   	pop    ebx
100e5464:	5d                   	pop    ebp
100e5465:	c2 04 00             	ret    0x4
