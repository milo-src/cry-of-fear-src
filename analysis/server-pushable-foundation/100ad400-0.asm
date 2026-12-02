
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad400 <.text+0xac400>:
100ad400:	55                   	push   ebp
100ad401:	8b ec                	mov    ebp,esp
100ad403:	51                   	push   ecx
100ad404:	56                   	push   esi
100ad405:	57                   	push   edi
100ad406:	8b f9                	mov    edi,ecx
100ad408:	8b 87 ec 00 00 00    	mov    eax,DWORD PTR [edi+0xec]
100ad40e:	83 f8 08             	cmp    eax,0x8
100ad411:	0f 87 0a 01 00 00    	ja     0x100ad521
100ad417:	ff 24 85 80 d5 0a 10 	jmp    DWORD PTR [eax*4+0x100ad580]
100ad41e:	68 30 b2 1c 10       	push   0x101cb230
100ad423:	be 1c b2 1c 10       	mov    esi,0x101cb21c
100ad428:	e8 03 96 06 00       	call   0x10116a30
100ad42d:	68 48 b2 1c 10       	push   0x101cb248
100ad432:	e8 f9 95 06 00       	call   0x10116a30
100ad437:	83 c4 08             	add    esp,0x8
100ad43a:	e9 e5 00 00 00       	jmp    0x100ad524
100ad43f:	68 78 b2 1c 10       	push   0x101cb278
100ad444:	be 60 b2 1c 10       	mov    esi,0x101cb260
100ad449:	e8 e2 95 06 00       	call   0x10116a30
100ad44e:	68 90 b2 1c 10       	push   0x101cb290
100ad453:	e8 d8 95 06 00       	call   0x10116a30
100ad458:	83 c4 08             	add    esp,0x8
100ad45b:	e9 c4 00 00 00       	jmp    0x100ad524
100ad460:	68 50 56 1a 10       	push   0x101a5650
100ad465:	e8 c6 95 06 00       	call   0x10116a30
100ad46a:	68 64 56 1a 10       	push   0x101a5664
100ad46f:	e8 bc 95 06 00       	call   0x10116a30
100ad474:	68 c0 b2 1c 10       	push   0x101cb2c0
100ad479:	be a8 b2 1c 10       	mov    esi,0x101cb2a8
100ad47e:	e8 ad 95 06 00       	call   0x10116a30
100ad483:	68 d8 b2 1c 10       	push   0x101cb2d8
100ad488:	e8 a3 95 06 00       	call   0x10116a30
100ad48d:	83 c4 10             	add    esp,0x10
100ad490:	e9 8f 00 00 00       	jmp    0x100ad524
100ad495:	68 08 b3 1c 10       	push   0x101cb308
100ad49a:	be f0 b2 1c 10       	mov    esi,0x101cb2f0
100ad49f:	e8 8c 95 06 00       	call   0x10116a30
100ad4a4:	68 20 b3 1c 10       	push   0x101cb320
100ad4a9:	e8 82 95 06 00       	call   0x10116a30
100ad4ae:	83 c4 08             	add    esp,0x8
100ad4b1:	eb 71                	jmp    0x100ad524
100ad4b3:	68 c0 b2 1c 10       	push   0x101cb2c0
100ad4b8:	be 38 b3 1c 10       	mov    esi,0x101cb338
100ad4bd:	e8 6e 95 06 00       	call   0x10116a30
100ad4c2:	68 d8 b2 1c 10       	push   0x101cb2d8
100ad4c7:	e8 64 95 06 00       	call   0x10116a30
100ad4cc:	83 c4 08             	add    esp,0x8
100ad4cf:	eb 53                	jmp    0x100ad524
100ad4d1:	68 6c b3 1c 10       	push   0x101cb36c
100ad4d6:	be 54 b3 1c 10       	mov    esi,0x101cb354
100ad4db:	e8 50 95 06 00       	call   0x10116a30
100ad4e0:	68 88 b3 1c 10       	push   0x101cb388
100ad4e5:	e8 46 95 06 00       	call   0x10116a30
100ad4ea:	83 c4 08             	add    esp,0x8
100ad4ed:	eb 35                	jmp    0x100ad524
100ad4ef:	68 6c b3 1c 10       	push   0x101cb36c
100ad4f4:	be a4 b3 1c 10       	mov    esi,0x101cb3a4
100ad4f9:	e8 32 95 06 00       	call   0x10116a30
100ad4fe:	68 88 b3 1c 10       	push   0x101cb388
100ad503:	e8 28 95 06 00       	call   0x10116a30
100ad508:	83 c4 08             	add    esp,0x8
100ad50b:	eb 17                	jmp    0x100ad524
100ad50d:	68 d0 b3 1c 10       	push   0x101cb3d0
100ad512:	be b8 b3 1c 10       	mov    esi,0x101cb3b8
100ad517:	e8 14 95 06 00       	call   0x10116a30
100ad51c:	83 c4 04             	add    esp,0x4
100ad51f:	eb 03                	jmp    0x100ad524
100ad521:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
100ad524:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100ad52a:	e8 81 fb ff ff       	call   0x100ad0b0
100ad52f:	8b 8f fc 00 00 00    	mov    ecx,DWORD PTR [edi+0xfc]
100ad535:	83 c4 04             	add    esp,0x4
100ad538:	85 c9                	test   ecx,ecx
100ad53a:	74 0d                	je     0x100ad549
100ad53c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad541:	8b b0 98 00 00 00    	mov    esi,DWORD PTR [eax+0x98]
100ad547:	03 f1                	add    esi,ecx
100ad549:	56                   	push   esi
100ad54a:	e8 41 94 06 00       	call   0x10116990
100ad54f:	8b 8f 00 01 00 00    	mov    ecx,DWORD PTR [edi+0x100]
100ad555:	83 c4 04             	add    esp,0x4
100ad558:	89 87 f4 00 00 00    	mov    DWORD PTR [edi+0xf4],eax
100ad55e:	5f                   	pop    edi
100ad55f:	5e                   	pop    esi
100ad560:	85 c9                	test   ecx,ecx
100ad562:	74 16                	je     0x100ad57a
100ad564:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad569:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ad56f:	03 c1                	add    eax,ecx
100ad571:	50                   	push   eax
100ad572:	e8 19 c2 06 00       	call   0x10119790
100ad577:	83 c4 04             	add    esp,0x4
100ad57a:	8b e5                	mov    esp,ebp
100ad57c:	5d                   	pop    ebp
100ad57d:	c3                   	ret
