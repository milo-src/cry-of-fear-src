
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b0f0 <.text+0x4a0f0>:
1004b0f0:	55                   	push   ebp
1004b0f1:	8b ec                	mov    ebp,esp
1004b0f3:	53                   	push   ebx
1004b0f4:	56                   	push   esi
1004b0f5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1004b0f8:	8b d9                	mov    ebx,ecx
1004b0fa:	57                   	push   edi
1004b0fb:	ba e4 0b 1b 10       	mov    edx,0x101b0be4
1004b100:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1004b103:	8b c7                	mov    eax,edi
1004b105:	8a 08                	mov    cl,BYTE PTR [eax]
1004b107:	3a 0a                	cmp    cl,BYTE PTR [edx]
1004b109:	75 1a                	jne    0x1004b125
1004b10b:	84 c9                	test   cl,cl
1004b10d:	74 12                	je     0x1004b121
1004b10f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1004b112:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1004b115:	75 0e                	jne    0x1004b125
1004b117:	83 c0 02             	add    eax,0x2
1004b11a:	83 c2 02             	add    edx,0x2
1004b11d:	84 c9                	test   cl,cl
1004b11f:	75 e4                	jne    0x1004b105
1004b121:	33 c0                	xor    eax,eax
1004b123:	eb 05                	jmp    0x1004b12a
1004b125:	1b c0                	sbb    eax,eax
1004b127:	83 c8 01             	or     eax,0x1
1004b12a:	85 c0                	test   eax,eax
1004b12c:	75 23                	jne    0x1004b151
1004b12e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b131:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b137:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1004b13a:	83 c4 04             	add    esp,0x4
1004b13d:	5f                   	pop    edi
1004b13e:	89 81 ec 01 00 00    	mov    DWORD PTR [ecx+0x1ec],eax
1004b144:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b14b:	5e                   	pop    esi
1004b14c:	5b                   	pop    ebx
1004b14d:	5d                   	pop    ebp
1004b14e:	c2 04 00             	ret    0x4
1004b151:	b9 f0 0b 1b 10       	mov    ecx,0x101b0bf0
1004b156:	8b c7                	mov    eax,edi
1004b158:	8a 10                	mov    dl,BYTE PTR [eax]
1004b15a:	3a 11                	cmp    dl,BYTE PTR [ecx]
1004b15c:	75 1a                	jne    0x1004b178
1004b15e:	84 d2                	test   dl,dl
1004b160:	74 12                	je     0x1004b174
1004b162:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1004b165:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1004b168:	75 0e                	jne    0x1004b178
1004b16a:	83 c0 02             	add    eax,0x2
1004b16d:	83 c1 02             	add    ecx,0x2
1004b170:	84 d2                	test   dl,dl
1004b172:	75 e4                	jne    0x1004b158
1004b174:	33 c0                	xor    eax,eax
1004b176:	eb 05                	jmp    0x1004b17d
1004b178:	1b c0                	sbb    eax,eax
1004b17a:	83 c8 01             	or     eax,0x1
1004b17d:	85 c0                	test   eax,eax
1004b17f:	75 23                	jne    0x1004b1a4
1004b181:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b184:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b18a:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1004b18d:	83 c4 04             	add    esp,0x4
1004b190:	5f                   	pop    edi
1004b191:	89 81 f0 01 00 00    	mov    DWORD PTR [ecx+0x1f0],eax
1004b197:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b19e:	5e                   	pop    esi
1004b19f:	5b                   	pop    ebx
1004b1a0:	5d                   	pop    ebp
1004b1a1:	c2 04 00             	ret    0x4
1004b1a4:	b9 fc 0b 1b 10       	mov    ecx,0x101b0bfc
1004b1a9:	8b c7                	mov    eax,edi
1004b1ab:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1004b1b0:	8a 10                	mov    dl,BYTE PTR [eax]
1004b1b2:	3a 11                	cmp    dl,BYTE PTR [ecx]
1004b1b4:	75 1a                	jne    0x1004b1d0
1004b1b6:	84 d2                	test   dl,dl
1004b1b8:	74 12                	je     0x1004b1cc
1004b1ba:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1004b1bd:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1004b1c0:	75 0e                	jne    0x1004b1d0
1004b1c2:	83 c0 02             	add    eax,0x2
1004b1c5:	83 c1 02             	add    ecx,0x2
1004b1c8:	84 d2                	test   dl,dl
1004b1ca:	75 e4                	jne    0x1004b1b0
1004b1cc:	33 c0                	xor    eax,eax
1004b1ce:	eb 05                	jmp    0x1004b1d5
1004b1d0:	1b c0                	sbb    eax,eax
1004b1d2:	83 c8 01             	or     eax,0x1
1004b1d5:	85 c0                	test   eax,eax
1004b1d7:	75 20                	jne    0x1004b1f9
1004b1d9:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b1dc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b1e2:	83 c4 04             	add    esp,0x4
1004b1e5:	89 83 10 01 00 00    	mov    DWORD PTR [ebx+0x110],eax
1004b1eb:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b1f2:	5f                   	pop    edi
1004b1f3:	5e                   	pop    esi
1004b1f4:	5b                   	pop    ebx
1004b1f5:	5d                   	pop    ebp
1004b1f6:	c2 04 00             	ret    0x4
1004b1f9:	68 44 57 1a 10       	push   0x101a5744
1004b1fe:	57                   	push   edi
1004b1ff:	e8 9c f9 fb ff       	call   0x1000aba0
1004b204:	83 c4 08             	add    esp,0x8
1004b207:	85 c0                	test   eax,eax
1004b209:	74 20                	je     0x1004b22b
1004b20b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b20e:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b214:	83 c4 04             	add    esp,0x4
1004b217:	89 83 14 01 00 00    	mov    DWORD PTR [ebx+0x114],eax
1004b21d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b224:	5f                   	pop    edi
1004b225:	5e                   	pop    esi
1004b226:	5b                   	pop    ebx
1004b227:	5d                   	pop    ebp
1004b228:	c2 04 00             	ret    0x4
1004b22b:	68 50 57 1a 10       	push   0x101a5750
1004b230:	57                   	push   edi
1004b231:	e8 6a f9 fb ff       	call   0x1000aba0
1004b236:	83 c4 08             	add    esp,0x8
1004b239:	85 c0                	test   eax,eax
1004b23b:	74 20                	je     0x1004b25d
1004b23d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b240:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b246:	83 c4 04             	add    esp,0x4
1004b249:	89 83 18 01 00 00    	mov    DWORD PTR [ebx+0x118],eax
1004b24f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b256:	5f                   	pop    edi
1004b257:	5e                   	pop    esi
1004b258:	5b                   	pop    ebx
1004b259:	5d                   	pop    ebp
1004b25a:	c2 04 00             	ret    0x4
1004b25d:	68 5c 57 1a 10       	push   0x101a575c
1004b262:	57                   	push   edi
1004b263:	e8 38 f9 fb ff       	call   0x1000aba0
1004b268:	83 c4 08             	add    esp,0x8
1004b26b:	85 c0                	test   eax,eax
1004b26d:	74 23                	je     0x1004b292
1004b26f:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b272:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b278:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1004b27b:	83 c4 04             	add    esp,0x4
1004b27e:	5f                   	pop    edi
1004b27f:	89 81 f4 01 00 00    	mov    DWORD PTR [ecx+0x1f4],eax
1004b285:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b28c:	5e                   	pop    esi
1004b28d:	5b                   	pop    ebx
1004b28e:	5d                   	pop    ebp
1004b28f:	c2 04 00             	ret    0x4
1004b292:	68 68 57 1a 10       	push   0x101a5768
1004b297:	57                   	push   edi
1004b298:	e8 03 f9 fb ff       	call   0x1000aba0
1004b29d:	83 c4 08             	add    esp,0x8
1004b2a0:	85 c0                	test   eax,eax
1004b2a2:	74 23                	je     0x1004b2c7
1004b2a4:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b2a7:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b2ad:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1004b2b0:	83 c4 04             	add    esp,0x4
1004b2b3:	5f                   	pop    edi
1004b2b4:	89 81 f8 01 00 00    	mov    DWORD PTR [ecx+0x1f8],eax
1004b2ba:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b2c1:	5e                   	pop    esi
1004b2c2:	5b                   	pop    ebx
1004b2c3:	5d                   	pop    ebp
1004b2c4:	c2 04 00             	ret    0x4
1004b2c7:	68 74 57 1a 10       	push   0x101a5774
1004b2cc:	57                   	push   edi
1004b2cd:	e8 ce f8 fb ff       	call   0x1000aba0
1004b2d2:	83 c4 08             	add    esp,0x8
1004b2d5:	85 c0                	test   eax,eax
1004b2d7:	74 20                	je     0x1004b2f9
1004b2d9:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b2dc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b2e2:	83 c4 04             	add    esp,0x4
1004b2e5:	89 83 1c 01 00 00    	mov    DWORD PTR [ebx+0x11c],eax
1004b2eb:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b2f2:	5f                   	pop    edi
1004b2f3:	5e                   	pop    esi
1004b2f4:	5b                   	pop    ebx
1004b2f5:	5d                   	pop    ebp
1004b2f6:	c2 04 00             	ret    0x4
1004b2f9:	68 80 57 1a 10       	push   0x101a5780
1004b2fe:	57                   	push   edi
1004b2ff:	e8 9c f8 fb ff       	call   0x1000aba0
1004b304:	83 c4 08             	add    esp,0x8
1004b307:	85 c0                	test   eax,eax
1004b309:	74 20                	je     0x1004b32b
1004b30b:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b30e:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b314:	83 c4 04             	add    esp,0x4
1004b317:	89 83 20 01 00 00    	mov    DWORD PTR [ebx+0x120],eax
1004b31d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b324:	5f                   	pop    edi
1004b325:	5e                   	pop    esi
1004b326:	5b                   	pop    ebx
1004b327:	5d                   	pop    ebp
1004b328:	c2 04 00             	ret    0x4
1004b32b:	68 04 0c 1b 10       	push   0x101b0c04
1004b330:	57                   	push   edi
1004b331:	e8 6a f8 fb ff       	call   0x1000aba0
1004b336:	83 c4 08             	add    esp,0x8
1004b339:	85 c0                	test   eax,eax
1004b33b:	74 20                	je     0x1004b35d
1004b33d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b340:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b346:	83 c4 04             	add    esp,0x4
1004b349:	89 83 24 01 00 00    	mov    DWORD PTR [ebx+0x124],eax
1004b34f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b356:	5f                   	pop    edi
1004b357:	5e                   	pop    esi
1004b358:	5b                   	pop    ebx
1004b359:	5d                   	pop    ebp
1004b35a:	c2 04 00             	ret    0x4
1004b35d:	68 10 0c 1b 10       	push   0x101b0c10
1004b362:	57                   	push   edi
1004b363:	e8 38 f8 fb ff       	call   0x1000aba0
1004b368:	83 c4 08             	add    esp,0x8
1004b36b:	85 c0                	test   eax,eax
1004b36d:	74 1f                	je     0x1004b38e
1004b36f:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b372:	e8 75 42 12 00       	call   0x1016f5ec
1004b377:	83 c4 04             	add    esp,0x4
1004b37a:	d9 9b 30 01 00 00    	fstp   DWORD PTR [ebx+0x130]
1004b380:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b387:	5f                   	pop    edi
1004b388:	5e                   	pop    esi
1004b389:	5b                   	pop    ebx
1004b38a:	5d                   	pop    ebp
1004b38b:	c2 04 00             	ret    0x4
1004b38e:	68 1c 0c 1b 10       	push   0x101b0c1c
1004b393:	57                   	push   edi
1004b394:	e8 07 f8 fb ff       	call   0x1000aba0
1004b399:	83 c4 08             	add    esp,0x8
1004b39c:	85 c0                	test   eax,eax
1004b39e:	74 1f                	je     0x1004b3bf
1004b3a0:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b3a3:	e8 44 42 12 00       	call   0x1016f5ec
1004b3a8:	83 c4 04             	add    esp,0x4
1004b3ab:	d9 9b 2c 01 00 00    	fstp   DWORD PTR [ebx+0x12c]
1004b3b1:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b3b8:	5f                   	pop    edi
1004b3b9:	5e                   	pop    esi
1004b3ba:	5b                   	pop    ebx
1004b3bb:	5d                   	pop    ebp
1004b3bc:	c2 04 00             	ret    0x4
1004b3bf:	68 2c 0c 1b 10       	push   0x101b0c2c
1004b3c4:	57                   	push   edi
1004b3c5:	e8 d6 f7 fb ff       	call   0x1000aba0
1004b3ca:	83 c4 08             	add    esp,0x8
1004b3cd:	85 c0                	test   eax,eax
1004b3cf:	74 24                	je     0x1004b3f5
1004b3d1:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b3d4:	e8 85 01 12 00       	call   0x1016b55e
1004b3d9:	83 c4 04             	add    esp,0x4
1004b3dc:	85 c0                	test   eax,eax
1004b3de:	0f 95 c0             	setne  al
1004b3e1:	88 83 08 01 00 00    	mov    BYTE PTR [ebx+0x108],al
1004b3e7:	5f                   	pop    edi
1004b3e8:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b3ef:	5e                   	pop    esi
1004b3f0:	5b                   	pop    ebx
1004b3f1:	5d                   	pop    ebp
1004b3f2:	c2 04 00             	ret    0x4
1004b3f5:	68 38 0c 1b 10       	push   0x101b0c38
1004b3fa:	57                   	push   edi
1004b3fb:	e8 a0 f7 fb ff       	call   0x1000aba0
1004b400:	83 c4 08             	add    esp,0x8
1004b403:	85 c0                	test   eax,eax
1004b405:	74 20                	je     0x1004b427
1004b407:	ff 76 08             	push   DWORD PTR [esi+0x8]
1004b40a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1004b410:	83 c4 04             	add    esp,0x4
1004b413:	89 83 04 01 00 00    	mov    DWORD PTR [ebx+0x104],eax
1004b419:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1004b420:	5f                   	pop    edi
1004b421:	5e                   	pop    esi
1004b422:	5b                   	pop    ebx
1004b423:	5d                   	pop    ebp
1004b424:	c2 04 00             	ret    0x4
1004b427:	56                   	push   esi
1004b428:	8b cb                	mov    ecx,ebx
1004b42a:	e8 91 6f 0b 00       	call   0x101023c0
1004b42f:	5f                   	pop    edi
1004b430:	5e                   	pop    esi
1004b431:	5b                   	pop    ebx
1004b432:	5d                   	pop    ebp
1004b433:	c2 04 00             	ret    0x4
