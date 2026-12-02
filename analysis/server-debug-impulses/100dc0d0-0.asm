
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100dc0d0 <.text+0xdb0d0>:
100dc0d0:	55                   	push   ebp
100dc0d1:	8b ec                	mov    ebp,esp
100dc0d3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc0d8:	81 ec 88 00 00 00    	sub    esp,0x88
100dc0de:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
100dc0e4:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
100dc0e7:	53                   	push   ebx
100dc0e8:	03 c2                	add    eax,edx
100dc0ea:	ba 20 85 1a 10       	mov    edx,0x101a8520
100dc0ef:	57                   	push   edi
100dc0f0:	8b f9                	mov    edi,ecx
100dc0f2:	8b c8                	mov    ecx,eax
100dc0f4:	8a 19                	mov    bl,BYTE PTR [ecx]
100dc0f6:	3a 1a                	cmp    bl,BYTE PTR [edx]
100dc0f8:	75 1a                	jne    0x100dc114
100dc0fa:	84 db                	test   bl,bl
100dc0fc:	74 12                	je     0x100dc110
100dc0fe:	8a 59 01             	mov    bl,BYTE PTR [ecx+0x1]
100dc101:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100dc104:	75 0e                	jne    0x100dc114
100dc106:	83 c1 02             	add    ecx,0x2
100dc109:	83 c2 02             	add    edx,0x2
100dc10c:	84 db                	test   bl,bl
100dc10e:	75 e4                	jne    0x100dc0f4
100dc110:	33 c9                	xor    ecx,ecx
100dc112:	eb 05                	jmp    0x100dc119
100dc114:	1b c9                	sbb    ecx,ecx
100dc116:	83 c9 01             	or     ecx,0x1
100dc119:	85 c9                	test   ecx,ecx
100dc11b:	0f 84 2e 06 00 00    	je     0x100dc74f
100dc121:	ba 5c 85 1a 10       	mov    edx,0x101a855c
100dc126:	8b c8                	mov    ecx,eax
100dc128:	8a 19                	mov    bl,BYTE PTR [ecx]
100dc12a:	3a 1a                	cmp    bl,BYTE PTR [edx]
100dc12c:	75 1a                	jne    0x100dc148
100dc12e:	84 db                	test   bl,bl
100dc130:	74 12                	je     0x100dc144
100dc132:	8a 59 01             	mov    bl,BYTE PTR [ecx+0x1]
100dc135:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100dc138:	75 0e                	jne    0x100dc148
100dc13a:	83 c1 02             	add    ecx,0x2
100dc13d:	83 c2 02             	add    edx,0x2
100dc140:	84 db                	test   bl,bl
100dc142:	75 e4                	jne    0x100dc128
100dc144:	33 c9                	xor    ecx,ecx
100dc146:	eb 05                	jmp    0x100dc14d
100dc148:	1b c9                	sbb    ecx,ecx
100dc14a:	83 c9 01             	or     ecx,0x1
100dc14d:	85 c9                	test   ecx,ecx
100dc14f:	0f 84 fa 05 00 00    	je     0x100dc74f
100dc155:	ba c0 85 1a 10       	mov    edx,0x101a85c0
100dc15a:	8b c8                	mov    ecx,eax
100dc15c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100dc160:	8a 19                	mov    bl,BYTE PTR [ecx]
100dc162:	3a 1a                	cmp    bl,BYTE PTR [edx]
100dc164:	75 1a                	jne    0x100dc180
100dc166:	84 db                	test   bl,bl
100dc168:	74 12                	je     0x100dc17c
100dc16a:	8a 59 01             	mov    bl,BYTE PTR [ecx+0x1]
100dc16d:	3a 5a 01             	cmp    bl,BYTE PTR [edx+0x1]
100dc170:	75 0e                	jne    0x100dc180
100dc172:	83 c1 02             	add    ecx,0x2
100dc175:	83 c2 02             	add    edx,0x2
100dc178:	84 db                	test   bl,bl
100dc17a:	75 e4                	jne    0x100dc160
100dc17c:	33 c9                	xor    ecx,ecx
100dc17e:	eb 05                	jmp    0x100dc185
100dc180:	1b c9                	sbb    ecx,ecx
100dc182:	83 c9 01             	or     ecx,0x1
100dc185:	85 c9                	test   ecx,ecx
100dc187:	0f 84 c2 05 00 00    	je     0x100dc74f
100dc18d:	b9 8c 85 1a 10       	mov    ecx,0x101a858c
100dc192:	8a 10                	mov    dl,BYTE PTR [eax]
100dc194:	3a 11                	cmp    dl,BYTE PTR [ecx]
100dc196:	75 1a                	jne    0x100dc1b2
100dc198:	84 d2                	test   dl,dl
100dc19a:	74 12                	je     0x100dc1ae
100dc19c:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100dc19f:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100dc1a2:	75 0e                	jne    0x100dc1b2
100dc1a4:	83 c0 02             	add    eax,0x2
100dc1a7:	83 c1 02             	add    ecx,0x2
100dc1aa:	84 d2                	test   dl,dl
100dc1ac:	75 e4                	jne    0x100dc192
100dc1ae:	33 c0                	xor    eax,eax
100dc1b0:	eb 05                	jmp    0x100dc1b7
100dc1b2:	1b c0                	sbb    eax,eax
100dc1b4:	83 c8 01             	or     eax,0x1
100dc1b7:	85 c0                	test   eax,eax
100dc1b9:	0f 84 90 05 00 00    	je     0x100dc74f
100dc1bf:	83 bf a0 1e 00 00 00 	cmp    DWORD PTR [edi+0x1ea0],0x0
100dc1c6:	0f 85 83 05 00 00    	jne    0x100dc74f
100dc1cc:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100dc1cf:	83 c0 b4             	add    eax,0xffffffb4
100dc1d2:	83 f8 7e             	cmp    eax,0x7e
100dc1d5:	0f 87 74 05 00 00    	ja     0x100dc74f
100dc1db:	0f b6 80 94 c7 0d 10 	movzx  eax,BYTE PTR [eax+0x100dc794]
100dc1e2:	56                   	push   esi
100dc1e3:	ff 24 85 58 c7 0d 10 	jmp    DWORD PTR [eax*4+0x100dc758]
100dc1ea:	83 3d 98 64 22 10 00 	cmp    DWORD PTR ds:0x10226498,0x0
100dc1f1:	75 23                	jne    0x100dc216
100dc1f3:	68 9c b9 1d 10       	push   0x101db99c
100dc1f8:	6a 01                	push   0x1
100dc1fa:	c7 05 98 64 22 10 01 	mov    DWORD PTR ds:0x10226498,0x1
100dc201:	00 00 00 
100dc204:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc20a:	83 c4 08             	add    esp,0x8
100dc20d:	5e                   	pop    esi
100dc20e:	5f                   	pop    edi
100dc20f:	5b                   	pop    ebx
100dc210:	8b e5                	mov    esp,ebp
100dc212:	5d                   	pop    ebp
100dc213:	c2 04 00             	ret    0x4
100dc216:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100dc219:	f3 0f 10 48 78       	movss  xmm1,DWORD PTR [eax+0x78]
100dc21e:	8d 45 f4             	lea    eax,[ebp-0xc]
100dc221:	50                   	push   eax
100dc222:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100dc229:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100dc22e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100dc235:	e8 e6 d0 03 00       	call   0x10119320
100dc23a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc23f:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc242:	f3 0f 10 0d c4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afec4
100dc249:	10 
100dc24a:	6a 00                	push   0x0
100dc24c:	f3 0f 10 58 2c       	movss  xmm3,DWORD PTR [eax+0x2c]
100dc251:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100dc256:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100dc25b:	8d 41 50             	lea    eax,[ecx+0x50]
100dc25e:	f3 0f 59 d9          	mulss  xmm3,xmm1
100dc262:	50                   	push   eax
100dc263:	f3 0f 59 d1          	mulss  xmm2,xmm1
100dc267:	8d 45 f4             	lea    eax,[ebp-0xc]
100dc26a:	50                   	push   eax
100dc26b:	f3 0f 58 59 0c       	addss  xmm3,DWORD PTR [ecx+0xc]
100dc270:	f3 0f 59 c1          	mulss  xmm0,xmm1
100dc274:	68 c8 b9 1d 10       	push   0x101db9c8
100dc279:	f3 0f 58 51 10       	addss  xmm2,DWORD PTR [ecx+0x10]
100dc27e:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100dc283:	f3 0f 11 5d f8       	movss  DWORD PTR [ebp-0x8],xmm3
100dc288:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
100dc28d:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100dc292:	e8 b9 b6 f3 ff       	call   0x10017950
100dc297:	83 c4 14             	add    esp,0x14
100dc29a:	5e                   	pop    esi
100dc29b:	5f                   	pop    edi
100dc29c:	5b                   	pop    ebx
100dc29d:	8b e5                	mov    esp,ebp
100dc29f:	5d                   	pop    ebp
100dc2a0:	c2 04 00             	ret    0x4
100dc2a3:	68 d4 b6 1c 10       	push   0x101cb6d4
100dc2a8:	ff 15 30 30 22 10    	call   DWORD PTR ds:0x10223030
100dc2ae:	83 c4 04             	add    esp,0x4
100dc2b1:	85 c0                	test   eax,eax
100dc2b3:	0f 84 95 04 00 00    	je     0x100dc74e
100dc2b9:	51                   	push   ecx
100dc2ba:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100dc2c1:	6a 03                	push   0x3
100dc2c3:	57                   	push   edi
100dc2c4:	57                   	push   edi
100dc2c5:	50                   	push   eax
100dc2c6:	e8 25 5d 02 00       	call   0x10101ff0
100dc2cb:	83 c4 14             	add    esp,0x14
100dc2ce:	5e                   	pop    esi
100dc2cf:	5f                   	pop    edi
100dc2d0:	5b                   	pop    ebx
100dc2d1:	8b e5                	mov    esp,ebp
100dc2d3:	5d                   	pop    ebp
100dc2d4:	c2 04 00             	ret    0x4
100dc2d7:	68 d4 b6 1c 10       	push   0x101cb6d4
100dc2dc:	ff 15 30 30 22 10    	call   DWORD PTR ds:0x10223030
100dc2e2:	83 c4 04             	add    esp,0x4
100dc2e5:	85 c0                	test   eax,eax
100dc2e7:	0f 84 61 04 00 00    	je     0x100dc74e
100dc2ed:	51                   	push   ecx
100dc2ee:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100dc2f5:	6a 01                	push   0x1
100dc2f7:	57                   	push   edi
100dc2f8:	57                   	push   edi
100dc2f9:	50                   	push   eax
100dc2fa:	e8 f1 5c 02 00       	call   0x10101ff0
100dc2ff:	83 c4 14             	add    esp,0x14
100dc302:	5e                   	pop    esi
100dc303:	5f                   	pop    edi
100dc304:	5b                   	pop    ebx
100dc305:	8b e5                	mov    esp,ebp
100dc307:	5d                   	pop    ebp
100dc308:	c2 04 00             	ret    0x4
100dc30b:	68 d4 b6 1c 10       	push   0x101cb6d4
100dc310:	ff 15 30 30 22 10    	call   DWORD PTR ds:0x10223030
100dc316:	83 c4 04             	add    esp,0x4
100dc319:	85 c0                	test   eax,eax
100dc31b:	0f 84 2d 04 00 00    	je     0x100dc74e
100dc321:	51                   	push   ecx
100dc322:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100dc329:	6a 00                	push   0x0
100dc32b:	57                   	push   edi
100dc32c:	57                   	push   edi
100dc32d:	50                   	push   eax
100dc32e:	e8 bd 5c 02 00       	call   0x10101ff0
100dc333:	83 c4 14             	add    esp,0x14
100dc336:	5e                   	pop    esi
100dc337:	5f                   	pop    edi
100dc338:	5b                   	pop    ebx
100dc339:	8b e5                	mov    esp,ebp
100dc33b:	5d                   	pop    ebp
100dc33c:	c2 04 00             	ret    0x4
100dc33f:	57                   	push   edi
100dc340:	e8 9b 33 00 00       	call   0x100df6e0
100dc345:	83 c4 04             	add    esp,0x4
100dc348:	85 c0                	test   eax,eax
100dc34a:	0f 84 fe 03 00 00    	je     0x100dc74e
100dc350:	8b 10                	mov    edx,DWORD PTR [eax]
100dc352:	8b c8                	mov    ecx,eax
100dc354:	ff 52 78             	call   DWORD PTR [edx+0x78]
100dc357:	85 c0                	test   eax,eax
100dc359:	0f 84 ef 03 00 00    	je     0x100dc74e
100dc35f:	8b 10                	mov    edx,DWORD PTR [eax]
100dc361:	8b c8                	mov    ecx,eax
100dc363:	ff 92 b4 01 00 00    	call   DWORD PTR [edx+0x1b4]
100dc369:	5e                   	pop    esi
100dc36a:	5f                   	pop    edi
100dc36b:	5b                   	pop    ebx
100dc36c:	8b e5                	mov    esp,ebp
100dc36e:	5d                   	pop    ebp
100dc36f:	c2 04 00             	ret    0x4
100dc372:	b9 78 22 23 10       	mov    ecx,0x10232278
100dc377:	e8 a4 42 04 00       	call   0x10120620
100dc37c:	5e                   	pop    esi
100dc37d:	5f                   	pop    edi
100dc37e:	5b                   	pop    ebx
100dc37f:	8b e5                	mov    esp,ebp
100dc381:	5d                   	pop    ebp
100dc382:	c2 04 00             	ret    0x4
100dc385:	83 bf e8 24 00 00 00 	cmp    DWORD PTR [edi+0x24e8],0x0
100dc38c:	74 21                	je     0x100dc3af
100dc38e:	68 dc b9 1d 10       	push   0x101db9dc
100dc393:	6a 01                	push   0x1
100dc395:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc39b:	83 c4 08             	add    esp,0x8
100dc39e:	33 c0                	xor    eax,eax
100dc3a0:	89 87 e8 24 00 00    	mov    DWORD PTR [edi+0x24e8],eax
100dc3a6:	5e                   	pop    esi
100dc3a7:	5f                   	pop    edi
100dc3a8:	5b                   	pop    ebx
100dc3a9:	8b e5                	mov    esp,ebp
100dc3ab:	5d                   	pop    ebp
100dc3ac:	c2 04 00             	ret    0x4
100dc3af:	68 f0 b9 1d 10       	push   0x101db9f0
100dc3b4:	6a 01                	push   0x1
100dc3b6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc3bc:	83 c4 08             	add    esp,0x8
100dc3bf:	b8 01 00 00 00       	mov    eax,0x1
100dc3c4:	89 87 e8 24 00 00    	mov    DWORD PTR [edi+0x24e8],eax
100dc3ca:	5e                   	pop    esi
100dc3cb:	5f                   	pop    edi
100dc3cc:	5b                   	pop    ebx
100dc3cd:	8b e5                	mov    esp,ebp
100dc3cf:	5d                   	pop    ebp
100dc3d0:	c2 04 00             	ret    0x4
100dc3d3:	57                   	push   edi
100dc3d4:	e8 07 33 00 00       	call   0x100df6e0
100dc3d9:	8b f0                	mov    esi,eax
100dc3db:	83 c4 04             	add    esp,0x4
100dc3de:	85 f6                	test   esi,esi
100dc3e0:	0f 84 68 03 00 00    	je     0x100dc74e
100dc3e6:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100dc3ec:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100dc3ef:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
100dc3f5:	03 0a                	add    ecx,DWORD PTR [edx]
100dc3f7:	51                   	push   ecx
100dc3f8:	68 04 ba 1d 10       	push   0x101dba04
100dc3fd:	6a 01                	push   0x1
100dc3ff:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc405:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100dc408:	83 c4 0c             	add    esp,0xc
100dc40b:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
100dc411:	85 c9                	test   ecx,ecx
100dc413:	74 20                	je     0x100dc435
100dc415:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc41a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100dc420:	03 c1                	add    eax,ecx
100dc422:	50                   	push   eax
100dc423:	68 14 ba 1d 10       	push   0x101dba14
100dc428:	6a 01                	push   0x1
100dc42a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc430:	83 c4 0c             	add    esp,0xc
100dc433:	eb 10                	jmp    0x100dc445
100dc435:	68 28 ba 1d 10       	push   0x101dba28
100dc43a:	6a 01                	push   0x1
100dc43c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc442:	83 c4 08             	add    esp,0x8
100dc445:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100dc448:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100dc44e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc453:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100dc459:	51                   	push   ecx
100dc45a:	68 48 ba 1d 10       	push   0x101dba48
100dc45f:	6a 01                	push   0x1
100dc461:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc467:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100dc46a:	83 c4 0c             	add    esp,0xc
100dc46d:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100dc470:	85 c9                	test   ecx,ecx
100dc472:	74 1e                	je     0x100dc492
100dc474:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc479:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100dc47f:	03 c1                	add    eax,ecx
100dc481:	50                   	push   eax
100dc482:	68 54 ba 1d 10       	push   0x101dba54
100dc487:	6a 01                	push   0x1
100dc489:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc48f:	83 c4 0c             	add    esp,0xc
100dc492:	8b 06                	mov    eax,DWORD PTR [esi]
100dc494:	8b ce                	mov    ecx,esi
100dc496:	ff 50 5c             	call   DWORD PTR [eax+0x5c]
100dc499:	50                   	push   eax
100dc49a:	e8 c1 a3 03 00       	call   0x10116860
100dc49f:	50                   	push   eax
100dc4a0:	68 64 ba 1d 10       	push   0x101dba64
100dc4a5:	6a 01                	push   0x1
100dc4a7:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc4ad:	83 c4 10             	add    esp,0x10
100dc4b0:	5e                   	pop    esi
100dc4b1:	5f                   	pop    edi
100dc4b2:	5b                   	pop    ebx
100dc4b3:	8b e5                	mov    esp,ebp
100dc4b5:	5d                   	pop    ebp
100dc4b6:	c2 04 00             	ret    0x4
100dc4b9:	6a 00                	push   0x0
100dc4bb:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100dc4c1:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc4c4:	8b f0                	mov    esi,eax
100dc4c6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc4cb:	f3 0f 10 0d d4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afed4
100dc4d2:	10 
100dc4d3:	f3 0f 10 a9 7c 01 00 	movss  xmm5,DWORD PTR [ecx+0x17c]
100dc4da:	00 
100dc4db:	f3 0f 10 b1 80 01 00 	movss  xmm6,DWORD PTR [ecx+0x180]
100dc4e2:	00 
100dc4e3:	f3 0f 10 a1 78 01 00 	movss  xmm4,DWORD PTR [ecx+0x178]
100dc4ea:	00 
100dc4eb:	f3 0f 58 69 0c       	addss  xmm5,DWORD PTR [ecx+0xc]
100dc4f0:	f3 0f 58 71 10       	addss  xmm6,DWORD PTR [ecx+0x10]
100dc4f5:	f3 0f 58 61 08       	addss  xmm4,DWORD PTR [ecx+0x8]
100dc4fa:	f3 0f 11 6d f8       	movss  DWORD PTR [ebp-0x8],xmm5
100dc4ff:	f3 0f 11 75 fc       	movss  DWORD PTR [ebp-0x4],xmm6
100dc504:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
100dc509:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100dc50e:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100dc513:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100dc518:	8d 45 b0             	lea    eax,[ebp-0x50]
100dc51b:	f3 0f 59 c1          	mulss  xmm0,xmm1
100dc51f:	50                   	push   eax
100dc520:	f3 0f 59 d1          	mulss  xmm2,xmm1
100dc524:	8d 45 e8             	lea    eax,[ebp-0x18]
100dc527:	f3 0f 59 d9          	mulss  xmm3,xmm1
100dc52b:	f3 0f 58 c4          	addss  xmm0,xmm4
100dc52f:	f3 0f 58 d5          	addss  xmm2,xmm5
100dc533:	f3 0f 58 de          	addss  xmm3,xmm6
100dc537:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100dc53c:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
100dc541:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
100dc546:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100dc54c:	6a 01                	push   0x1
100dc54e:	50                   	push   eax
100dc54f:	8d 45 f4             	lea    eax,[ebp-0xc]
100dc552:	50                   	push   eax
100dc553:	e8 a8 e2 03 00       	call   0x1011a800
100dc558:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
100dc55b:	85 c0                	test   eax,eax
100dc55d:	0f 45 f0             	cmovne esi,eax
100dc560:	8d 45 e8             	lea    eax,[ebp-0x18]
100dc563:	50                   	push   eax
100dc564:	8d 45 f4             	lea    eax,[ebp-0xc]
100dc567:	50                   	push   eax
100dc568:	56                   	push   esi
100dc569:	ff 15 d8 2f 22 10    	call   DWORD PTR ds:0x10222fd8
100dc56f:	83 c4 24             	add    esp,0x24
100dc572:	85 c0                	test   eax,eax
100dc574:	0f 84 d4 01 00 00    	je     0x100dc74e
100dc57a:	50                   	push   eax
100dc57b:	68 70 ba 1d 10       	push   0x101dba70
100dc580:	6a 01                	push   0x1
100dc582:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc588:	83 c4 0c             	add    esp,0xc
100dc58b:	5e                   	pop    esi
100dc58c:	5f                   	pop    edi
100dc58d:	5b                   	pop    ebx
100dc58e:	8b e5                	mov    esp,ebp
100dc590:	5d                   	pop    ebp
100dc591:	c2 04 00             	ret    0x4
100dc594:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc597:	6a 00                	push   0x0
100dc599:	8d 41 50             	lea    eax,[ecx+0x50]
100dc59c:	50                   	push   eax
100dc59d:	8d 41 08             	lea    eax,[ecx+0x8]
100dc5a0:	50                   	push   eax
100dc5a1:	68 e4 75 1d 10       	push   0x101d75e4
100dc5a6:	e8 a5 b3 f3 ff       	call   0x10017950
100dc5ab:	83 c4 10             	add    esp,0x10
100dc5ae:	5e                   	pop    esi
100dc5af:	5f                   	pop    edi
100dc5b0:	5b                   	pop    ebx
100dc5b1:	8b e5                	mov    esp,ebp
100dc5b3:	5d                   	pop    ebp
100dc5b4:	c2 04 00             	ret    0x4
100dc5b7:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc5ba:	6a 00                	push   0x0
100dc5bc:	8d 41 50             	lea    eax,[ecx+0x50]
100dc5bf:	50                   	push   eax
100dc5c0:	8d 41 08             	lea    eax,[ecx+0x8]
100dc5c3:	50                   	push   eax
100dc5c4:	68 f4 75 1d 10       	push   0x101d75f4
100dc5c9:	e8 82 b3 f3 ff       	call   0x10017950
100dc5ce:	83 c4 10             	add    esp,0x10
100dc5d1:	5e                   	pop    esi
100dc5d2:	5f                   	pop    edi
100dc5d3:	5b                   	pop    ebx
100dc5d4:	8b e5                	mov    esp,ebp
100dc5d6:	5d                   	pop    ebp
100dc5d7:	c2 04 00             	ret    0x4
100dc5da:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc5dd:	6a 00                	push   0x0
100dc5df:	8d 41 50             	lea    eax,[ecx+0x50]
100dc5e2:	50                   	push   eax
100dc5e3:	8d 41 08             	lea    eax,[ecx+0x8]
100dc5e6:	50                   	push   eax
100dc5e7:	68 80 ba 1d 10       	push   0x101dba80
100dc5ec:	e8 5f b3 f3 ff       	call   0x10017950
100dc5f1:	83 c4 10             	add    esp,0x10
100dc5f4:	5e                   	pop    esi
100dc5f5:	5f                   	pop    edi
100dc5f6:	5b                   	pop    ebx
100dc5f7:	8b e5                	mov    esp,ebp
100dc5f9:	5d                   	pop    ebp
100dc5fa:	c2 04 00             	ret    0x4
100dc5fd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100dc600:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100dc605:	6a 07                	push   0x7
100dc607:	83 c0 08             	add    eax,0x8
100dc60a:	50                   	push   eax
100dc60b:	e8 90 08 ff ff       	call   0x100ccea0
100dc610:	50                   	push   eax
100dc611:	68 04 72 1d 10       	push   0x101d7204
100dc616:	6a 01                	push   0x1
100dc618:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100dc61e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100dc621:	83 c4 0c             	add    esp,0xc
100dc624:	83 c0 08             	add    eax,0x8
100dc627:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100dc62c:	6a 07                	push   0x7
100dc62e:	50                   	push   eax
100dc62f:	e8 6c 08 ff ff       	call   0x100ccea0
100dc634:	50                   	push   eax
100dc635:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100dc63a:	e8 51 2b ff ff       	call   0x100cf190
100dc63f:	5e                   	pop    esi
100dc640:	5f                   	pop    edi
100dc641:	5b                   	pop    ebx
100dc642:	8b e5                	mov    esp,ebp
100dc644:	5d                   	pop    ebp
100dc645:	c2 04 00             	ret    0x4
100dc648:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100dc64b:	83 c0 74             	add    eax,0x74
100dc64e:	50                   	push   eax
100dc64f:	e8 cc cc 03 00       	call   0x10119320
100dc654:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100dc657:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dc65c:	f3 0f 10 15 c4 fe 1a 	movss  xmm2,DWORD PTR ds:0x101afec4
100dc663:	10 
100dc664:	f3 0f 10 89 78 01 00 	movss  xmm1,DWORD PTR [ecx+0x178]
100dc66b:	00 
100dc66c:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100dc671:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
100dc676:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
100dc67b:	f3 0f 10 59 0c       	movss  xmm3,DWORD PTR [ecx+0xc]
100dc680:	f3 0f 10 a9 7c 01 00 	movss  xmm5,DWORD PTR [ecx+0x17c]
100dc687:	00 
100dc688:	f3 0f 10 71 10       	movss  xmm6,DWORD PTR [ecx+0x10]
100dc68d:	f3 0f 58 eb          	addss  xmm5,xmm3
100dc691:	f3 0f 10 a1 80 01 00 	movss  xmm4,DWORD PTR [ecx+0x180]
100dc698:	00 
100dc699:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
100dc69e:	f3 0f 58 f4          	addss  xmm6,xmm4
100dc6a2:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100dc6a7:	8d 85 78 ff ff ff    	lea    eax,[ebp-0x88]
100dc6ad:	f3 0f 59 c2          	mulss  xmm0,xmm2
100dc6b1:	50                   	push   eax
100dc6b2:	f3 0f 59 fa          	mulss  xmm7,xmm2
100dc6b6:	8d 45 f4             	lea    eax,[ebp-0xc]
100dc6b9:	f3 0f 58 c8          	addss  xmm1,xmm0
100dc6bd:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100dc6c2:	f3 0f 59 c2          	mulss  xmm0,xmm2
100dc6c6:	f3 0f 58 ef          	addss  xmm5,xmm7
100dc6ca:	f3 0f 58 f0          	addss  xmm6,xmm0
100dc6ce:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
100dc6d3:	f3 0f 11 6d f8       	movss  DWORD PTR [ebp-0x8],xmm5
100dc6d8:	f3 0f 11 75 fc       	movss  DWORD PTR [ebp-0x4],xmm6
100dc6dd:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
100dc6e4:	00 
100dc6e5:	f3 0f 10 89 80 01 00 	movss  xmm1,DWORD PTR [ecx+0x180]
100dc6ec:	00 
100dc6ed:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100dc6f2:	f3 0f 58 51 0c       	addss  xmm2,DWORD PTR [ecx+0xc]
100dc6f7:	f3 0f 58 49 10       	addss  xmm1,DWORD PTR [ecx+0x10]
100dc6fc:	f3 0f 58 81 78 01 00 	addss  xmm0,DWORD PTR [ecx+0x178]
100dc703:	00 
100dc704:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
100dc709:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
100dc70e:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100dc713:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100dc719:	6a 01                	push   0x1
100dc71b:	50                   	push   eax
100dc71c:	8d 45 e8             	lea    eax,[ebp-0x18]
100dc71f:	50                   	push   eax
100dc720:	e8 db e0 03 00       	call   0x1011a800
100dc725:	f3 0f 10 45 88       	movss  xmm0,DWORD PTR [ebp-0x78]
100dc72a:	83 c4 18             	add    esp,0x18
100dc72d:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100dc734:	9f                   	lahf
100dc735:	f6 c4 44             	test   ah,0x44
100dc738:	7b 14                	jnp    0x100dc74e
100dc73a:	6a 00                	push   0x0
100dc73c:	e8 bf d7 ff ff       	call   0x100d9f00
100dc741:	83 c4 04             	add    esp,0x4
100dc744:	8b c8                	mov    ecx,eax
100dc746:	ff 77 04             	push   DWORD PTR [edi+0x4]
100dc749:	e8 b2 82 01 00       	call   0x100f4a00
100dc74e:	5e                   	pop    esi
100dc74f:	5f                   	pop    edi
100dc750:	5b                   	pop    ebx
100dc751:	8b e5                	mov    esp,ebp
100dc753:	5d                   	pop    ebp
100dc754:	c2 04 00             	ret    0x4
