
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fc2d0 <.text+0xfb2d0>:
100fc2d0:	55                   	push   ebp
100fc2d1:	8b ec                	mov    ebp,esp
100fc2d3:	83 ec 08             	sub    esp,0x8
100fc2d6:	53                   	push   ebx
100fc2d7:	56                   	push   esi
100fc2d8:	57                   	push   edi
100fc2d9:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100fc2dc:	33 c0                	xor    eax,eax
100fc2de:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100fc2e1:	8b cf                	mov    ecx,edi
100fc2e3:	83 cb ff             	or     ebx,0xffffffff
100fc2e6:	8b 07                	mov    eax,DWORD PTR [edi]
100fc2e8:	ff 90 48 01 00 00    	call   DWORD PTR [eax+0x148]
100fc2ee:	85 c0                	test   eax,eax
100fc2f0:	0f 84 c3 00 00 00    	je     0x100fc3b9
100fc2f6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100fc2f9:	33 c0                	xor    eax,eax
100fc2fb:	81 c1 14 25 00 00    	add    ecx,0x2514
100fc301:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100fc304:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100fc307:	8b 31                	mov    esi,DWORD PTR [ecx]
100fc309:	85 f6                	test   esi,esi
100fc30b:	74 7b                	je     0x100fc388
100fc30d:	0f 1f 00             	nop    DWORD PTR [eax]
100fc310:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
100fc317:	8b 88 b0 18 23 10    	mov    ecx,DWORD PTR [eax+0x102318b0]
100fc31d:	83 f9 ff             	cmp    ecx,0xffffffff
100fc320:	7e 30                	jle    0x100fc352
100fc322:	6b 87 68 01 00 00 2c 	imul   eax,DWORD PTR [edi+0x168],0x2c
100fc329:	3b 88 b0 18 23 10    	cmp    ecx,DWORD PTR [eax+0x102318b0]
100fc32f:	75 21                	jne    0x100fc352
100fc331:	3b f7                	cmp    esi,edi
100fc333:	74 1d                	je     0x100fc352
100fc335:	8b 06                	mov    eax,DWORD PTR [esi]
100fc337:	8b ce                	mov    ecx,esi
100fc339:	ff 90 40 01 00 00    	call   DWORD PTR [eax+0x140]
100fc33f:	85 c0                	test   eax,eax
100fc341:	74 35                	je     0x100fc378
100fc343:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100fc346:	56                   	push   esi
100fc347:	e8 04 9b ff ff       	call   0x100f5e50
100fc34c:	85 c0                	test   eax,eax
100fc34e:	75 5b                	jne    0x100fc3ab
100fc350:	eb 26                	jmp    0x100fc378
100fc352:	3b cb                	cmp    ecx,ebx
100fc354:	7e 22                	jle    0x100fc378
100fc356:	3b f7                	cmp    esi,edi
100fc358:	74 1e                	je     0x100fc378
100fc35a:	8b 06                	mov    eax,DWORD PTR [esi]
100fc35c:	8b ce                	mov    ecx,esi
100fc35e:	ff 90 40 01 00 00    	call   DWORD PTR [eax+0x140]
100fc364:	85 c0                	test   eax,eax
100fc366:	74 10                	je     0x100fc378
100fc368:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
100fc36f:	89 75 f8             	mov    DWORD PTR [ebp-0x8],esi
100fc372:	8b 98 b0 18 23 10    	mov    ebx,DWORD PTR [eax+0x102318b0]
100fc378:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100fc37e:	85 f6                	test   esi,esi
100fc380:	75 8e                	jne    0x100fc310
100fc382:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100fc385:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100fc388:	40                   	inc    eax
100fc389:	83 c1 04             	add    ecx,0x4
100fc38c:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100fc38f:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
100fc392:	83 f8 06             	cmp    eax,0x6
100fc395:	0f 8c 6c ff ff ff    	jl     0x100fc307
100fc39b:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100fc39e:	85 c0                	test   eax,eax
100fc3a0:	74 17                	je     0x100fc3b9
100fc3a2:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100fc3a5:	50                   	push   eax
100fc3a6:	e8 a5 9a ff ff       	call   0x100f5e50
100fc3ab:	5f                   	pop    edi
100fc3ac:	5e                   	pop    esi
100fc3ad:	b8 01 00 00 00       	mov    eax,0x1
100fc3b2:	5b                   	pop    ebx
100fc3b3:	8b e5                	mov    esp,ebp
100fc3b5:	5d                   	pop    ebp
100fc3b6:	c2 08 00             	ret    0x8
100fc3b9:	5f                   	pop    edi
100fc3ba:	5e                   	pop    esi
100fc3bb:	33 c0                	xor    eax,eax
100fc3bd:	5b                   	pop    ebx
100fc3be:	8b e5                	mov    esp,ebp
100fc3c0:	5d                   	pop    ebp
100fc3c1:	c2 08 00             	ret    0x8
