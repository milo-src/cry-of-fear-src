
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010e190 <.text+0x10d190>:
1010e190:	55                   	push   ebp
1010e191:	8b ec                	mov    ebp,esp
1010e193:	53                   	push   ebx
1010e194:	8b 5d 10             	mov    ebx,DWORD PTR [ebp+0x10]
1010e197:	56                   	push   esi
1010e198:	8b f1                	mov    esi,ecx
1010e19a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010e19d:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010e1a3:	a8 04                	test   al,0x4
1010e1a5:	0f 84 52 01 00 00    	je     0x1010e2fd
1010e1ab:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
1010e1b2:	0f 84 11 01 00 00    	je     0x1010e2c9
1010e1b8:	83 e0 20             	and    eax,0x20
1010e1bb:	83 fb 01             	cmp    ebx,0x1
1010e1be:	0f 84 d5 00 00 00    	je     0x1010e299
1010e1c4:	85 c0                	test   eax,eax
1010e1c6:	74 25                	je     0x1010e1ed
1010e1c8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e1cd:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e1d3:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e1d9:	51                   	push   ecx
1010e1da:	68 08 0c 1e 10       	push   0x101e0c08
1010e1df:	6a 01                	push   0x1
1010e1e1:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e1e7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010e1ea:	83 c4 0c             	add    esp,0xc
1010e1ed:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
1010e1f4:	00 00 00 
1010e1f7:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010e1fd:	85 c0                	test   eax,eax
1010e1ff:	78 40                	js     0x1010e241
1010e201:	a8 08                	test   al,0x8
1010e203:	75 3c                	jne    0x1010e241
1010e205:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1010e20c:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010e213:	0f 84 42 03 00 00    	je     0x1010e55b
1010e219:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e21e:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e224:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e22a:	51                   	push   ecx
1010e22b:	68 70 0c 1e 10       	push   0x101e0c70
1010e230:	6a 01                	push   0x1
1010e232:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e238:	83 c4 0c             	add    esp,0xc
1010e23b:	5e                   	pop    esi
1010e23c:	5b                   	pop    ebx
1010e23d:	5d                   	pop    ebp
1010e23e:	c2 10 00             	ret    0x10
1010e241:	8b 06                	mov    eax,DWORD PTR [esi]
1010e243:	51                   	push   ecx
1010e244:	8b ce                	mov    ecx,esi
1010e246:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1010e24d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1010e254:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010e257:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010e25a:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
1010e261:	00 00 00 
1010e264:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010e26b:	0f 84 ea 02 00 00    	je     0x1010e55b
1010e271:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e276:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e27c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e282:	51                   	push   ecx
1010e283:	68 3c 0c 1e 10       	push   0x101e0c3c
1010e288:	6a 01                	push   0x1
1010e28a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e290:	83 c4 0c             	add    esp,0xc
1010e293:	5e                   	pop    esi
1010e294:	5b                   	pop    ebx
1010e295:	5d                   	pop    ebp
1010e296:	c2 10 00             	ret    0x10
1010e299:	85 c0                	test   eax,eax
1010e29b:	0f 84 ba 02 00 00    	je     0x1010e55b
1010e2a1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e2a6:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e2ac:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e2b2:	51                   	push   ecx
1010e2b3:	68 9c 0c 1e 10       	push   0x101e0c9c
1010e2b8:	6a 01                	push   0x1
1010e2ba:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e2c0:	83 c4 0c             	add    esp,0xc
1010e2c3:	5e                   	pop    esi
1010e2c4:	5b                   	pop    ebx
1010e2c5:	5d                   	pop    ebp
1010e2c6:	c2 10 00             	ret    0x10
1010e2c9:	85 db                	test   ebx,ebx
1010e2cb:	75 30                	jne    0x1010e2fd
1010e2cd:	a8 20                	test   al,0x20
1010e2cf:	0f 84 86 02 00 00    	je     0x1010e55b
1010e2d5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e2da:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e2e0:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e2e6:	51                   	push   ecx
1010e2e7:	68 d0 0c 1e 10       	push   0x101e0cd0
1010e2ec:	6a 01                	push   0x1
1010e2ee:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e2f4:	83 c4 0c             	add    esp,0xc
1010e2f7:	5e                   	pop    esi
1010e2f8:	5b                   	pop    ebx
1010e2f9:	5d                   	pop    ebp
1010e2fa:	c2 10 00             	ret    0x10
1010e2fd:	57                   	push   edi
1010e2fe:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010e301:	57                   	push   edi
1010e302:	ff b6 74 01 00 00    	push   DWORD PTR [esi+0x174]
1010e308:	e8 53 ad 00 00       	call   0x10119060
1010e30d:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010e310:	83 c4 08             	add    esp,0x8
1010e313:	85 c0                	test   eax,eax
1010e315:	75 41                	jne    0x1010e358
1010e317:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010e31e:	0f 84 36 02 00 00    	je     0x1010e55a
1010e324:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e329:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010e32f:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1010e335:	03 c1                	add    eax,ecx
1010e337:	50                   	push   eax
1010e338:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010e33e:	03 c1                	add    eax,ecx
1010e340:	50                   	push   eax
1010e341:	68 08 0d 1e 10       	push   0x101e0d08
1010e346:	6a 01                	push   0x1
1010e348:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e34e:	83 c4 10             	add    esp,0x10
1010e351:	5f                   	pop    edi
1010e352:	5e                   	pop    esi
1010e353:	5b                   	pop    ebx
1010e354:	5d                   	pop    ebp
1010e355:	c2 10 00             	ret    0x10
1010e358:	8b 82 a4 01 00 00    	mov    eax,DWORD PTR [edx+0x1a4]
1010e35e:	85 c0                	test   eax,eax
1010e360:	0f 88 91 00 00 00    	js     0x1010e3f7
1010e366:	83 e0 01             	and    eax,0x1
1010e369:	0f 84 88 00 00 00    	je     0x1010e3f7
1010e36f:	8b ce                	mov    ecx,esi
1010e371:	e8 7a bf ff ff       	call   0x1010a2f0
1010e376:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010e379:	8b f8                	mov    edi,eax
1010e37b:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010e382:	74 23                	je     0x1010e3a7
1010e384:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1010e38a:	8b 92 d0 01 00 00    	mov    edx,DWORD PTR [edx+0x1d0]
1010e390:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
1010e396:	52                   	push   edx
1010e397:	68 4c 0d 1e 10       	push   0x101e0d4c
1010e39c:	6a 01                	push   0x1
1010e39e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e3a4:	83 c4 0c             	add    esp,0xc
1010e3a7:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1010e3ac:	51                   	push   ecx
1010e3ad:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010e3b2:	8b cf                	mov    ecx,edi
1010e3b4:	53                   	push   ebx
1010e3b5:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010e3b8:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1010e3bb:	e8 d0 fd ff ff       	call   0x1010e190
1010e3c0:	8b 8e 80 01 00 00    	mov    ecx,DWORD PTR [esi+0x180]
1010e3c6:	85 c9                	test   ecx,ecx
1010e3c8:	0f 84 8c 01 00 00    	je     0x1010e55a
1010e3ce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e3d3:	51                   	push   ecx
1010e3d4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010e3db:	6a 03                	push   0x3
1010e3dd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010e3e3:	56                   	push   esi
1010e3e4:	03 c1                	add    eax,ecx
1010e3e6:	57                   	push   edi
1010e3e7:	50                   	push   eax
1010e3e8:	e8 03 3c ff ff       	call   0x10101ff0
1010e3ed:	83 c4 14             	add    esp,0x14
1010e3f0:	5f                   	pop    edi
1010e3f1:	5e                   	pop    esi
1010e3f2:	5b                   	pop    ebx
1010e3f3:	5d                   	pop    ebp
1010e3f4:	c2 10 00             	ret    0x10
1010e3f7:	57                   	push   edi
1010e3f8:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1010e3fe:	e8 3d 93 f0 ff       	call   0x10017740
1010e403:	f3 0f 10 86 70 01 00 	movss  xmm0,DWORD PTR [esi+0x170]
1010e40a:	00 
1010e40b:	0f 57 d2             	xorps  xmm2,xmm2
1010e40e:	f3 0f 10 8e 6c 01 00 	movss  xmm1,DWORD PTR [esi+0x16c]
1010e415:	00 
1010e416:	0f 2e c2             	ucomiss xmm0,xmm2
1010e419:	c7 86 e4 00 00 00 00 	mov    DWORD PTR [esi+0xe4],0x0
1010e420:	00 00 00 
1010e423:	f3 0f 11 4d 10       	movss  DWORD PTR [ebp+0x10],xmm1
1010e428:	9f                   	lahf
1010e429:	f6 c4 44             	test   ah,0x44
1010e42c:	7b 2e                	jnp    0x1010e45c
1010e42e:	83 ec 08             	sub    esp,0x8
1010e431:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1010e437:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1010e43c:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1010e442:	d9 5d 10             	fstp   DWORD PTR [ebp+0x10]
1010e445:	f3 0f 10 4d 10       	movss  xmm1,DWORD PTR [ebp+0x10]
1010e44a:	83 c4 08             	add    esp,0x8
1010e44d:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1010e454:	00 00 00 
1010e457:	0f 57 d2             	xorps  xmm2,xmm2
1010e45a:	eb 22                	jmp    0x1010e47e
1010e45c:	0f 2e ca             	ucomiss xmm1,xmm2
1010e45f:	9f                   	lahf
1010e460:	f6 c4 44             	test   ah,0x44
1010e463:	7b 0c                	jnp    0x1010e471
1010e465:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1010e46c:	00 00 00 
1010e46f:	eb 12                	jmp    0x1010e483
1010e471:	0f 57 c9             	xorps  xmm1,xmm1
1010e474:	c7 86 dc 00 00 00 02 	mov    DWORD PTR [esi+0xdc],0x2
1010e47b:	00 00 00 
1010e47e:	f3 0f 11 4d 10       	movss  DWORD PTR [ebp+0x10],xmm1
1010e483:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
1010e48a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e48f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010e493:	f3 0f 58 c1          	addss  xmm0,xmm1
1010e497:	f3 0f 11 86 e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm0
1010e49e:	00 
1010e49f:	7e 1f                	jle    0x1010e4c0
1010e4a1:	83 be 78 01 00 00 00 	cmp    DWORD PTR [esi+0x178],0x0
1010e4a8:	75 16                	jne    0x1010e4c0
1010e4aa:	f3 0f 10 86 2c 01 00 	movss  xmm0,DWORD PTR [esi+0x12c]
1010e4b1:	00 
1010e4b2:	0f 2f d0             	comiss xmm2,xmm0
1010e4b5:	76 09                	jbe    0x1010e4c0
1010e4b7:	f3 0f 58 c8          	addss  xmm1,xmm0
1010e4bb:	f3 0f 11 4d 10       	movss  DWORD PTR [ebp+0x10],xmm1
1010e4c0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010e4c3:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010e4c9:	a9 00 00 00 40       	test   eax,0x40000000
1010e4ce:	74 0c                	je     0x1010e4dc
1010e4d0:	89 9e 8c 01 00 00    	mov    DWORD PTR [esi+0x18c],ebx
1010e4d6:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010e4dc:	a8 04                	test   al,0x4
1010e4de:	ba 00 00 00 00       	mov    edx,0x0
1010e4e3:	b8 90 e1 10 10       	mov    eax,0x1010e190
1010e4e8:	0f 44 c2             	cmove  eax,edx
1010e4eb:	0f 2f ca             	comiss xmm1,xmm2
1010e4ee:	89 86 80 00 00 00    	mov    DWORD PTR [esi+0x80],eax
1010e4f4:	76 56                	jbe    0x1010e54c
1010e4f6:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010e4fd:	74 32                	je     0x1010e531
1010e4ff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e504:	83 ec 08             	sub    esp,0x8
1010e507:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e50d:	0f 5a c1             	cvtps2pd xmm0,xmm1
1010e510:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e516:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1010e51b:	51                   	push   ecx
1010e51c:	68 78 0d 1e 10       	push   0x101e0d78
1010e521:	6a 01                	push   0x1
1010e523:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e529:	f3 0f 10 4d 10       	movss  xmm1,DWORD PTR [ebp+0x10]
1010e52e:	83 c4 14             	add    esp,0x14
1010e531:	8b 06                	mov    eax,DWORD PTR [esi]
1010e533:	51                   	push   ecx
1010e534:	8b ce                	mov    ecx,esi
1010e536:	c7 46 78 80 da 10 10 	mov    DWORD PTR [esi+0x78],0x1010da80
1010e53d:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1010e542:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010e545:	5f                   	pop    edi
1010e546:	5e                   	pop    esi
1010e547:	5b                   	pop    ebx
1010e548:	5d                   	pop    ebp
1010e549:	c2 10 00             	ret    0x10
1010e54c:	8b ce                	mov    ecx,esi
1010e54e:	c7 46 78 80 da 10 10 	mov    DWORD PTR [esi+0x78],0x1010da80
1010e555:	e8 26 f5 ff ff       	call   0x1010da80
1010e55a:	5f                   	pop    edi
1010e55b:	5e                   	pop    esi
1010e55c:	5b                   	pop    ebx
1010e55d:	5d                   	pop    ebp
1010e55e:	c2 10 00             	ret    0x10
