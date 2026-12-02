
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100952b0 <.text+0x942b0>:
100952b0:	55                   	push   ebp
100952b1:	8b ec                	mov    ebp,esp
100952b3:	53                   	push   ebx
100952b4:	56                   	push   esi
100952b5:	57                   	push   edi
100952b6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100952b9:	8b d9                	mov    ebx,ecx
100952bb:	ba 20 0d 1c 10       	mov    edx,0x101c0d20
100952c0:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100952c3:	8b c6                	mov    eax,esi
100952c5:	8a 08                	mov    cl,BYTE PTR [eax]
100952c7:	3a 0a                	cmp    cl,BYTE PTR [edx]
100952c9:	75 1a                	jne    0x100952e5
100952cb:	84 c9                	test   cl,cl
100952cd:	74 12                	je     0x100952e1
100952cf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100952d2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100952d5:	75 0e                	jne    0x100952e5
100952d7:	83 c0 02             	add    eax,0x2
100952da:	83 c2 02             	add    edx,0x2
100952dd:	84 c9                	test   cl,cl
100952df:	75 e4                	jne    0x100952c5
100952e1:	33 c0                	xor    eax,eax
100952e3:	eb 05                	jmp    0x100952ea
100952e5:	1b c0                	sbb    eax,eax
100952e7:	83 c8 01             	or     eax,0x1
100952ea:	85 c0                	test   eax,eax
100952ec:	75 1f                	jne    0x1009530d
100952ee:	ff 77 08             	push   DWORD PTR [edi+0x8]
100952f1:	e8 68 62 0d 00       	call   0x1016b55e
100952f6:	83 c4 04             	add    esp,0x4
100952f9:	89 83 dc 00 00 00    	mov    DWORD PTR [ebx+0xdc],eax
100952ff:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095306:	5f                   	pop    edi
10095307:	5e                   	pop    esi
10095308:	5b                   	pop    ebx
10095309:	5d                   	pop    ebp
1009530a:	c2 04 00             	ret    0x4
1009530d:	b9 28 0d 1c 10       	mov    ecx,0x101c0d28
10095312:	8b c6                	mov    eax,esi
10095314:	8a 10                	mov    dl,BYTE PTR [eax]
10095316:	3a 11                	cmp    dl,BYTE PTR [ecx]
10095318:	75 1a                	jne    0x10095334
1009531a:	84 d2                	test   dl,dl
1009531c:	74 12                	je     0x10095330
1009531e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10095321:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10095324:	75 0e                	jne    0x10095334
10095326:	83 c0 02             	add    eax,0x2
10095329:	83 c1 02             	add    ecx,0x2
1009532c:	84 d2                	test   dl,dl
1009532e:	75 e4                	jne    0x10095314
10095330:	33 c0                	xor    eax,eax
10095332:	eb 05                	jmp    0x10095339
10095334:	1b c0                	sbb    eax,eax
10095336:	83 c8 01             	or     eax,0x1
10095339:	85 c0                	test   eax,eax
1009533b:	75 1f                	jne    0x1009535c
1009533d:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095340:	e8 19 62 0d 00       	call   0x1016b55e
10095345:	83 c4 04             	add    esp,0x4
10095348:	89 83 e0 00 00 00    	mov    DWORD PTR [ebx+0xe0],eax
1009534e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095355:	5f                   	pop    edi
10095356:	5e                   	pop    esi
10095357:	5b                   	pop    ebx
10095358:	5d                   	pop    ebp
10095359:	c2 04 00             	ret    0x4
1009535c:	b8 34 0d 1c 10       	mov    eax,0x101c0d34
10095361:	8a 0e                	mov    cl,BYTE PTR [esi]
10095363:	3a 08                	cmp    cl,BYTE PTR [eax]
10095365:	75 1a                	jne    0x10095381
10095367:	84 c9                	test   cl,cl
10095369:	74 12                	je     0x1009537d
1009536b:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
1009536e:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10095371:	75 0e                	jne    0x10095381
10095373:	83 c6 02             	add    esi,0x2
10095376:	83 c0 02             	add    eax,0x2
10095379:	84 c9                	test   cl,cl
1009537b:	75 e4                	jne    0x10095361
1009537d:	33 c0                	xor    eax,eax
1009537f:	eb 05                	jmp    0x10095386
10095381:	1b c0                	sbb    eax,eax
10095383:	83 c8 01             	or     eax,0x1
10095386:	85 c0                	test   eax,eax
10095388:	75 2b                	jne    0x100953b5
1009538a:	ff 77 08             	push   DWORD PTR [edi+0x8]
1009538d:	e8 cc 61 0d 00       	call   0x1016b55e
10095392:	83 c4 04             	add    esp,0x4
10095395:	66 0f 6e c0          	movd   xmm0,eax
10095399:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009539c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009539f:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
100953a6:	00 
100953a7:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100953ae:	5f                   	pop    edi
100953af:	5e                   	pop    esi
100953b0:	5b                   	pop    ebx
100953b1:	5d                   	pop    ebp
100953b2:	c2 04 00             	ret    0x4
100953b5:	57                   	push   edi
100953b6:	8b cb                	mov    ecx,ebx
100953b8:	e8 e3 87 f7 ff       	call   0x1000dba0
100953bd:	5f                   	pop    edi
100953be:	5e                   	pop    esi
100953bf:	5b                   	pop    ebx
100953c0:	5d                   	pop    ebp
100953c1:	c2 04 00             	ret    0x4
