
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d250 <.text+0x10c250>:
1010d250:	55                   	push   ebp
1010d251:	8b ec                	mov    ebp,esp
1010d253:	53                   	push   ebx
1010d254:	56                   	push   esi
1010d255:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010d258:	ba 78 fa 1b 10       	mov    edx,0x101bfa78
1010d25d:	57                   	push   edi
1010d25e:	8b f9                	mov    edi,ecx
1010d260:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1010d263:	8b c3                	mov    eax,ebx
1010d265:	8a 08                	mov    cl,BYTE PTR [eax]
1010d267:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010d269:	75 1a                	jne    0x1010d285
1010d26b:	84 c9                	test   cl,cl
1010d26d:	74 12                	je     0x1010d281
1010d26f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d272:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010d275:	75 0e                	jne    0x1010d285
1010d277:	83 c0 02             	add    eax,0x2
1010d27a:	83 c2 02             	add    edx,0x2
1010d27d:	84 c9                	test   cl,cl
1010d27f:	75 e4                	jne    0x1010d265
1010d281:	33 c0                	xor    eax,eax
1010d283:	eb 05                	jmp    0x1010d28a
1010d285:	1b c0                	sbb    eax,eax
1010d287:	83 c8 01             	or     eax,0x1
1010d28a:	85 c0                	test   eax,eax
1010d28c:	75 20                	jne    0x1010d2ae
1010d28e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d291:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d297:	83 c4 04             	add    esp,0x4
1010d29a:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1010d2a0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d2a7:	5f                   	pop    edi
1010d2a8:	5e                   	pop    esi
1010d2a9:	5b                   	pop    ebx
1010d2aa:	5d                   	pop    ebp
1010d2ab:	c2 04 00             	ret    0x4
1010d2ae:	b9 34 fe 1d 10       	mov    ecx,0x101dfe34
1010d2b3:	8b c3                	mov    eax,ebx
1010d2b5:	8a 10                	mov    dl,BYTE PTR [eax]
1010d2b7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d2b9:	75 1a                	jne    0x1010d2d5
1010d2bb:	84 d2                	test   dl,dl
1010d2bd:	74 12                	je     0x1010d2d1
1010d2bf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d2c2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d2c5:	75 0e                	jne    0x1010d2d5
1010d2c7:	83 c0 02             	add    eax,0x2
1010d2ca:	83 c1 02             	add    ecx,0x2
1010d2cd:	84 d2                	test   dl,dl
1010d2cf:	75 e4                	jne    0x1010d2b5
1010d2d1:	33 c0                	xor    eax,eax
1010d2d3:	eb 05                	jmp    0x1010d2da
1010d2d5:	1b c0                	sbb    eax,eax
1010d2d7:	83 c8 01             	or     eax,0x1
1010d2da:	85 c0                	test   eax,eax
1010d2dc:	75 1f                	jne    0x1010d2fd
1010d2de:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d2e1:	e8 78 e2 05 00       	call   0x1016b55e
1010d2e6:	83 c4 04             	add    esp,0x4
1010d2e9:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
1010d2ef:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d2f6:	5f                   	pop    edi
1010d2f7:	5e                   	pop    esi
1010d2f8:	5b                   	pop    ebx
1010d2f9:	5d                   	pop    ebp
1010d2fa:	c2 04 00             	ret    0x4
1010d2fd:	b9 40 fe 1d 10       	mov    ecx,0x101dfe40
1010d302:	8b c3                	mov    eax,ebx
1010d304:	8a 10                	mov    dl,BYTE PTR [eax]
1010d306:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010d308:	75 1a                	jne    0x1010d324
1010d30a:	84 d2                	test   dl,dl
1010d30c:	74 12                	je     0x1010d320
1010d30e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010d311:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010d314:	75 0e                	jne    0x1010d324
1010d316:	83 c0 02             	add    eax,0x2
1010d319:	83 c1 02             	add    ecx,0x2
1010d31c:	84 d2                	test   dl,dl
1010d31e:	75 e4                	jne    0x1010d304
1010d320:	33 c0                	xor    eax,eax
1010d322:	eb 05                	jmp    0x1010d329
1010d324:	1b c0                	sbb    eax,eax
1010d326:	83 c8 01             	or     eax,0x1
1010d329:	85 c0                	test   eax,eax
1010d32b:	75 20                	jne    0x1010d34d
1010d32d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d330:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d336:	83 c4 04             	add    esp,0x4
1010d339:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
1010d33f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d346:	5f                   	pop    edi
1010d347:	5e                   	pop    esi
1010d348:	5b                   	pop    ebx
1010d349:	5d                   	pop    ebp
1010d34a:	c2 04 00             	ret    0x4
1010d34d:	68 4c fe 1d 10       	push   0x101dfe4c
1010d352:	53                   	push   ebx
1010d353:	e8 48 d8 ef ff       	call   0x1000aba0
1010d358:	83 c4 08             	add    esp,0x8
1010d35b:	85 c0                	test   eax,eax
1010d35d:	74 1f                	je     0x1010d37e
1010d35f:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d362:	e8 f7 e1 05 00       	call   0x1016b55e
1010d367:	83 c4 04             	add    esp,0x4
1010d36a:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
1010d370:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d377:	5f                   	pop    edi
1010d378:	5e                   	pop    esi
1010d379:	5b                   	pop    ebx
1010d37a:	5d                   	pop    ebp
1010d37b:	c2 04 00             	ret    0x4
1010d37e:	68 88 fa 1b 10       	push   0x101bfa88
1010d383:	53                   	push   ebx
1010d384:	e8 17 d8 ef ff       	call   0x1000aba0
1010d389:	83 c4 08             	add    esp,0x8
1010d38c:	85 c0                	test   eax,eax
1010d38e:	74 20                	je     0x1010d3b0
1010d390:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d393:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d399:	83 c4 04             	add    esp,0x4
1010d39c:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
1010d3a2:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d3a9:	5f                   	pop    edi
1010d3aa:	5e                   	pop    esi
1010d3ab:	5b                   	pop    ebx
1010d3ac:	5d                   	pop    ebp
1010d3ad:	c2 04 00             	ret    0x4
1010d3b0:	68 58 fe 1d 10       	push   0x101dfe58
1010d3b5:	53                   	push   ebx
1010d3b6:	e8 e5 d7 ef ff       	call   0x1000aba0
1010d3bb:	83 c4 08             	add    esp,0x8
1010d3be:	85 c0                	test   eax,eax
1010d3c0:	74 1f                	je     0x1010d3e1
1010d3c2:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d3c5:	e8 94 e1 05 00       	call   0x1016b55e
1010d3ca:	83 c4 04             	add    esp,0x4
1010d3cd:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
1010d3d3:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d3da:	5f                   	pop    edi
1010d3db:	5e                   	pop    esi
1010d3dc:	5b                   	pop    ebx
1010d3dd:	5d                   	pop    ebp
1010d3de:	c2 04 00             	ret    0x4
1010d3e1:	68 64 fe 1d 10       	push   0x101dfe64
1010d3e6:	53                   	push   ebx
1010d3e7:	e8 b4 d7 ef ff       	call   0x1000aba0
1010d3ec:	83 c4 08             	add    esp,0x8
1010d3ef:	85 c0                	test   eax,eax
1010d3f1:	74 20                	je     0x1010d413
1010d3f3:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d3f6:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d3fc:	83 c4 04             	add    esp,0x4
1010d3ff:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
1010d405:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d40c:	5f                   	pop    edi
1010d40d:	5e                   	pop    esi
1010d40e:	5b                   	pop    ebx
1010d40f:	5d                   	pop    ebp
1010d410:	c2 04 00             	ret    0x4
1010d413:	68 74 fe 1d 10       	push   0x101dfe74
1010d418:	53                   	push   ebx
1010d419:	e8 82 d7 ef ff       	call   0x1000aba0
1010d41e:	83 c4 08             	add    esp,0x8
1010d421:	85 c0                	test   eax,eax
1010d423:	74 1f                	je     0x1010d444
1010d425:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010d428:	e8 31 e1 05 00       	call   0x1016b55e
1010d42d:	83 c4 04             	add    esp,0x4
1010d430:	89 87 f8 00 00 00    	mov    DWORD PTR [edi+0xf8],eax
1010d436:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010d43d:	5f                   	pop    edi
1010d43e:	5e                   	pop    esi
1010d43f:	5b                   	pop    ebx
1010d440:	5d                   	pop    ebp
1010d441:	c2 04 00             	ret    0x4
1010d444:	56                   	push   esi
1010d445:	8b cf                	mov    ecx,edi
1010d447:	e8 54 07 f0 ff       	call   0x1000dba0
1010d44c:	5f                   	pop    edi
1010d44d:	5e                   	pop    esi
1010d44e:	5b                   	pop    ebx
1010d44f:	5d                   	pop    ebp
1010d450:	c2 04 00             	ret    0x4
