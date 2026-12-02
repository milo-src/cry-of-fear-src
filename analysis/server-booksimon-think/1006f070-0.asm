
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006f070 <.text+0x6e070>:
1006f070:	55                   	push   ebp
1006f071:	8b ec                	mov    ebp,esp
1006f073:	83 e4 f8             	and    esp,0xfffffff8
1006f076:	81 ec a4 00 00 00    	sub    esp,0xa4
1006f07c:	53                   	push   ebx
1006f07d:	8b d9                	mov    ebx,ecx
1006f07f:	56                   	push   esi
1006f080:	57                   	push   edi
1006f081:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f084:	f6 80 18 01 00 00 80 	test   BYTE PTR [eax+0x118],0x80
1006f08b:	0f 85 4b 0f 00 00    	jne    0x1006ffdc
1006f091:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006f098:	00 
1006f099:	0f 57 c9             	xorps  xmm1,xmm1
1006f09c:	0f 2e c1             	ucomiss xmm0,xmm1
1006f09f:	9f                   	lahf
1006f0a0:	f6 c4 44             	test   ah,0x44
1006f0a3:	0f 8a ca 03 00 00    	jp     0x1006f473
1006f0a9:	6a 02                	push   0x2
1006f0ab:	e8 50 f7 f9 ff       	call   0x1000e800
1006f0b0:	85 c0                	test   eax,eax
1006f0b2:	74 0b                	je     0x1006f0bf
1006f0b4:	6a 00                	push   0x0
1006f0b6:	6a 02                	push   0x2
1006f0b8:	8b cb                	mov    ecx,ebx
1006f0ba:	e8 81 fa f9 ff       	call   0x1000eb40
1006f0bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f0c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f0c8:	0f 2f 83 78 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x378]
1006f0cf:	0f 86 9b 03 00 00    	jbe    0x1006f470
1006f0d5:	be 01 00 00 00       	mov    esi,0x1
1006f0da:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
1006f0e0:	0f 8c 8a 03 00 00    	jl     0x1006f470
1006f0e6:	56                   	push   esi
1006f0e7:	e8 94 a5 0a 00       	call   0x10119680
1006f0ec:	8b f8                	mov    edi,eax
1006f0ee:	83 c4 04             	add    esp,0x4
1006f0f1:	85 ff                	test   edi,edi
1006f0f3:	0f 84 8c 00 00 00    	je     0x1006f185
1006f0f9:	8b 17                	mov    edx,DWORD PTR [edi]
1006f0fb:	8b cf                	mov    ecx,edi
1006f0fd:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1006f103:	85 c0                	test   eax,eax
1006f105:	74 7e                	je     0x1006f185
1006f107:	8b 03                	mov    eax,DWORD PTR [ebx]
1006f109:	8b cb                	mov    ecx,ebx
1006f10b:	57                   	push   edi
1006f10c:	ff 90 54 01 00 00    	call   DWORD PTR [eax+0x154]
1006f112:	85 c0                	test   eax,eax
1006f114:	74 6f                	je     0x1006f185
1006f116:	8b 03                	mov    eax,DWORD PTR [ebx]
1006f118:	8b cb                	mov    ecx,ebx
1006f11a:	57                   	push   edi
1006f11b:	ff 90 14 01 00 00    	call   DWORD PTR [eax+0x114]
1006f121:	85 c0                	test   eax,eax
1006f123:	74 60                	je     0x1006f185
1006f125:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006f128:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1006f12b:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1006f130:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1006f135:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
1006f13a:	f3 0f 5c 49 08       	subss  xmm1,DWORD PTR [ecx+0x8]
1006f13f:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f144:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
1006f149:	f3 0f 59 d2          	mulss  xmm2,xmm2
1006f14d:	f3 0f 59 c9          	mulss  xmm1,xmm1
1006f151:	f3 0f 59 c0          	mulss  xmm0,xmm0
1006f155:	f3 0f 58 d1          	addss  xmm2,xmm1
1006f159:	0f 57 c9             	xorps  xmm1,xmm1
1006f15c:	f3 0f 58 d0          	addss  xmm2,xmm0
1006f160:	0f 5a c2             	cvtps2pd xmm0,xmm2
1006f163:	66 0f 2e c8          	ucomisd xmm1,xmm0
1006f167:	77 06                	ja     0x1006f16f
1006f169:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1006f16d:	eb 05                	jmp    0x1006f174
1006f16f:	e8 1c cd 0f 00       	call   0x1016be90
1006f174:	f3 0f 10 0d d4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afed4
1006f17b:	10 
1006f17c:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1006f180:	0f 2f c8             	comiss xmm1,xmm0
1006f183:	73 17                	jae    0x1006f19c
1006f185:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f18a:	46                   	inc    esi
1006f18b:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
1006f191:	0f 8e 4f ff ff ff    	jle    0x1006f0e6
1006f197:	e9 d4 02 00 00       	jmp    0x1006f470
1006f19c:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f19f:	83 c0 50             	add    eax,0x50
1006f1a2:	50                   	push   eax
1006f1a3:	e8 78 a1 0a 00       	call   0x10119320
1006f1a8:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f1ab:	8d 4c 24 10          	lea    ecx,[esp+0x10]
1006f1af:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1006f1b2:	0f 57 c0             	xorps  xmm0,xmm0
1006f1b5:	83 c4 04             	add    esp,0x4
1006f1b8:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
1006f1bd:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
1006f1c2:	f3 0f 58 d0          	addss  xmm2,xmm0
1006f1c6:	f3 0f 58 c8          	addss  xmm1,xmm0
1006f1ca:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f1cf:	f3 0f 58 05 10 98 1b 	addss  xmm0,DWORD PTR ds:0x101b9810
1006f1d6:	10 
1006f1d7:	8b 07                	mov    eax,DWORD PTR [edi]
1006f1d9:	51                   	push   ecx
1006f1da:	8d 4c 24 64          	lea    ecx,[esp+0x64]
1006f1de:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
1006f1e4:	51                   	push   ecx
1006f1e5:	8b cf                	mov    ecx,edi
1006f1e7:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
1006f1ed:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
1006f1f3:	ff 90 08 01 00 00    	call   DWORD PTR [eax+0x108]
1006f1f9:	8d 4c 24 18          	lea    ecx,[esp+0x18]
1006f1fd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f201:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
1006f206:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
1006f20b:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1006f210:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006f213:	f3 0f 5c 4e 0c       	subss  xmm1,DWORD PTR [esi+0xc]
1006f218:	f3 0f 5c 56 10       	subss  xmm2,DWORD PTR [esi+0x10]
1006f21d:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
1006f222:	f3 0f 10 58 0c       	movss  xmm3,DWORD PTR [eax+0xc]
1006f227:	f3 0f 58 e0          	addss  xmm4,xmm0
1006f22b:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f230:	f3 0f 58 d9          	addss  xmm3,xmm1
1006f234:	f3 0f 58 c2          	addss  xmm0,xmm2
1006f238:	8d 44 24 38          	lea    eax,[esp+0x38]
1006f23c:	50                   	push   eax
1006f23d:	f3 0f 5c 64 24 10    	subss  xmm4,DWORD PTR [esp+0x10]
1006f243:	f3 0f 5c 5c 24 14    	subss  xmm3,DWORD PTR [esp+0x14]
1006f249:	f3 0f 5c 44 24 18    	subss  xmm0,DWORD PTR [esp+0x18]
1006f24f:	f3 0f 11 64 24 1c    	movss  DWORD PTR [esp+0x1c],xmm4
1006f255:	f3 0f 11 5c 24 20    	movss  DWORD PTR [esp+0x20],xmm3
1006f25b:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
1006f261:	e8 0a 8c fa ff       	call   0x10017e70
1006f266:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f269:	6a 64                	push   0x64
1006f26b:	6a 00                	push   0x0
1006f26d:	83 ec 08             	sub    esp,0x8
1006f270:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006f277:	3f 
1006f278:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006f27f:	68 44 91 1b 10       	push   0x101b9144
1006f284:	6a 01                	push   0x1
1006f286:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f28c:	e8 5f d7 08 00       	call   0x100fc9f0
1006f291:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
1006f297:	83 c4 1c             	add    esp,0x1c
1006f29a:	6a 00                	push   0x0
1006f29c:	6a 01                	push   0x1
1006f29e:	6a 0a                	push   0xa
1006f2a0:	6a 09                	push   0x9
1006f2a2:	83 ec 10             	sub    esp,0x10
1006f2a5:	8b c4                	mov    eax,esp
1006f2a7:	c7 44 24 0c 00 00 80 	mov    DWORD PTR [esp+0xc],0x44800000
1006f2ae:	44 
1006f2af:	83 ec 0c             	sub    esp,0xc
1006f2b2:	c7 00 e3 aa 32 3d    	mov    DWORD PTR [eax],0x3d32aae3
1006f2b8:	c7 40 04 e3 aa 32 3d 	mov    DWORD PTR [eax+0x4],0x3d32aae3
1006f2bf:	c7 40 08 e3 aa 32 3d 	mov    DWORD PTR [eax+0x8],0x3d32aae3
1006f2c6:	8b c4                	mov    eax,esp
1006f2c8:	83 ec 0c             	sub    esp,0xc
1006f2cb:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006f2cf:	f3 0f 10 44 24 74    	movss  xmm0,DWORD PTR [esp+0x74]
1006f2d5:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006f2da:	f3 0f 10 44 24 78    	movss  xmm0,DWORD PTR [esp+0x78]
1006f2e0:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006f2e5:	8b c4                	mov    eax,esp
1006f2e7:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1006f2ed:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006f2f1:	f3 0f 10 44 24 48    	movss  xmm0,DWORD PTR [esp+0x48]
1006f2f7:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006f2fc:	8b cb                	mov    ecx,ebx
1006f2fe:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
1006f304:	6a 05                	push   0x5
1006f306:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006f30b:	e8 e0 91 01 00       	call   0x100884f0
1006f310:	83 ec 08             	sub    esp,0x8
1006f313:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1006f31a:	3f 
1006f31b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1006f322:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1006f328:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f32d:	83 c4 08             	add    esp,0x8
1006f330:	8b cb                	mov    ecx,ebx
1006f332:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f336:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006f33d:	10 
1006f33e:	6a 01                	push   0x1
1006f340:	6a 02                	push   0x2
1006f342:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1006f348:	d8 44 24 30          	fadd   DWORD PTR [esp+0x30]
1006f34c:	d9 9b 78 03 00 00    	fstp   DWORD PTR [ebx+0x378]
1006f352:	e8 e9 f7 f9 ff       	call   0x1000eb40
1006f357:	8d 44 24 54          	lea    eax,[esp+0x54]
1006f35b:	8b cb                	mov    ecx,ebx
1006f35d:	50                   	push   eax
1006f35e:	8d 44 24 30          	lea    eax,[esp+0x30]
1006f362:	50                   	push   eax
1006f363:	6a 02                	push   0x2
1006f365:	e8 56 f4 f9 ff       	call   0x1000e7c0
1006f36a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f36d:	6a 00                	push   0x0
1006f36f:	83 c0 08             	add    eax,0x8
1006f372:	50                   	push   eax
1006f373:	ff 35 5c 65 22 10    	push   DWORD PTR ds:0x1022655c
1006f379:	6a 05                	push   0x5
1006f37b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1006f381:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
1006f387:	83 c4 0c             	add    esp,0xc
1006f38a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006f38f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1006f395:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
1006f39b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006f3a0:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1006f3a6:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
1006f3ac:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006f3b1:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1006f3b7:	6a 0a                	push   0xa
1006f3b9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006f3bf:	6a 05                	push   0x5
1006f3c1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006f3c7:	6a 1e                	push   0x1e
1006f3c9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006f3cf:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1006f3d5:	6a 00                	push   0x0
1006f3d7:	8d 44 24 40          	lea    eax,[esp+0x40]
1006f3db:	50                   	push   eax
1006f3dc:	68 7c 97 1b 10       	push   0x101b977c
1006f3e1:	e8 1a 00 03 00       	call   0x1009f400
1006f3e6:	83 c4 1c             	add    esp,0x1c
1006f3e9:	8b f0                	mov    esi,eax
1006f3eb:	8b ce                	mov    ecx,esi
1006f3ed:	6a 00                	push   0x0
1006f3ef:	68 80 00 00 00       	push   0x80
1006f3f4:	68 ff 00 00 00       	push   0xff
1006f3f9:	68 ff 00 00 00       	push   0xff
1006f3fe:	68 ff 00 00 00       	push   0xff
1006f403:	6a 05                	push   0x5
1006f405:	e8 76 11 00 00       	call   0x10070580
1006f40a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006f40d:	51                   	push   ecx
1006f40e:	8b ce                	mov    ecx,esi
1006f410:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1006f417:	c7 80 48 01 00 00 00 	mov    DWORD PTR [eax+0x148],0x3e800000
1006f41e:	00 80 3e 
1006f421:	8b 06                	mov    eax,DWORD PTR [esi]
1006f423:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006f426:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1006f42d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f430:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
1006f436:	85 ff                	test   edi,edi
1006f438:	74 36                	je     0x1006f470
1006f43a:	57                   	push   edi
1006f43b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1006f441:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006f444:	83 c4 04             	add    esp,0x4
1006f447:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
1006f44d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006f450:	c7 80 14 01 00 00 02 	mov    DWORD PTR [eax+0x114],0x2
1006f457:	00 00 00 
1006f45a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006f45d:	89 b8 98 01 00 00    	mov    DWORD PTR [eax+0x198],edi
1006f463:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006f466:	c7 80 08 01 00 00 0c 	mov    DWORD PTR [eax+0x108],0xc
1006f46d:	00 00 00 
1006f470:	0f 57 c9             	xorps  xmm1,xmm1
1006f473:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f476:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006f47d:	00 
1006f47e:	0f 2e c1             	ucomiss xmm0,xmm1
1006f481:	9f                   	lahf
1006f482:	f6 c4 44             	test   ah,0x44
1006f485:	0f 8b 92 01 00 00    	jnp    0x1006f61d
1006f48b:	6a 02                	push   0x2
1006f48d:	8b cb                	mov    ecx,ebx
1006f48f:	e8 6c f3 f9 ff       	call   0x1000e800
1006f494:	85 c0                	test   eax,eax
1006f496:	74 0b                	je     0x1006f4a3
1006f498:	6a 00                	push   0x0
1006f49a:	6a 02                	push   0x2
1006f49c:	8b cb                	mov    ecx,ebx
1006f49e:	e8 9d f6 f9 ff       	call   0x1000eb40
1006f4a3:	80 bb 70 03 00 00 00 	cmp    BYTE PTR [ebx+0x370],0x0
1006f4aa:	75 3e                	jne    0x1006f4ea
1006f4ac:	80 bb 71 03 00 00 00 	cmp    BYTE PTR [ebx+0x371],0x0
1006f4b3:	74 35                	je     0x1006f4ea
1006f4b5:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f4b8:	6a 64                	push   0x64
1006f4ba:	6a 00                	push   0x0
1006f4bc:	83 ec 08             	sub    esp,0x8
1006f4bf:	c6 83 71 03 00 00 00 	mov    BYTE PTR [ebx+0x371],0x0
1006f4c6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006f4cd:	3f 
1006f4ce:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006f4d5:	68 94 97 1b 10       	push   0x101b9794
1006f4da:	6a 01                	push   0x1
1006f4dc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f4e2:	e8 09 d5 08 00       	call   0x100fc9f0
1006f4e7:	83 c4 1c             	add    esp,0x1c
1006f4ea:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f4f0:	33 f6                	xor    esi,esi
1006f4f2:	85 c9                	test   ecx,ecx
1006f4f4:	74 65                	je     0x1006f55b
1006f4f6:	81 c1 90 03 00 00    	add    ecx,0x390
1006f4fc:	e8 7f 82 fa ff       	call   0x10017780
1006f501:	85 c0                	test   eax,eax
1006f503:	74 56                	je     0x1006f55b
1006f505:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f50b:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
1006f50e:	81 c1 90 03 00 00    	add    ecx,0x390
1006f514:	e8 87 82 fa ff       	call   0x100177a0
1006f519:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006f51c:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1006f521:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1006f526:	f3 0f 5c 46 0c       	subss  xmm0,DWORD PTR [esi+0xc]
1006f52b:	f3 0f 5c 4e 08       	subss  xmm1,DWORD PTR [esi+0x8]
1006f530:	f3 0f 59 c0          	mulss  xmm0,xmm0
1006f534:	f3 0f 59 c9          	mulss  xmm1,xmm1
1006f538:	f3 0f 58 c1          	addss  xmm0,xmm1
1006f53c:	0f 57 c9             	xorps  xmm1,xmm1
1006f53f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006f542:	66 0f 2e c8          	ucomisd xmm1,xmm0
1006f546:	77 06                	ja     0x1006f54e
1006f548:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1006f54c:	eb 05                	jmp    0x1006f553
1006f54e:	e8 3d c9 0f 00       	call   0x1016be90
1006f553:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1006f557:	f3 0f 2c f0          	cvttss2si esi,xmm0
1006f55b:	83 bb 7c 03 00 00 00 	cmp    DWORD PTR [ebx+0x37c],0x0
1006f562:	8d 8b 80 03 00 00    	lea    ecx,[ebx+0x380]
1006f568:	7f 05                	jg     0x1006f56f
1006f56a:	83 39 01             	cmp    DWORD PTR [ecx],0x1
1006f56d:	74 3a                	je     0x1006f5a9
1006f56f:	8b 83 68 03 00 00    	mov    eax,DWORD PTR [ebx+0x368]
1006f575:	3b 83 6c 03 00 00    	cmp    eax,DWORD PTR [ebx+0x36c]
1006f57b:	7c 0a                	jl     0x1006f587
1006f57d:	83 39 01             	cmp    DWORD PTR [ecx],0x1
1006f580:	74 27                	je     0x1006f5a9
1006f582:	e9 93 00 00 00       	jmp    0x1006f61a
1006f587:	83 bb 80 03 00 00 01 	cmp    DWORD PTR [ebx+0x380],0x1
1006f58e:	8d 8b 80 03 00 00    	lea    ecx,[ebx+0x380]
1006f594:	0f 85 80 00 00 00    	jne    0x1006f61a
1006f59a:	85 f6                	test   esi,esi
1006f59c:	7e 7c                	jle    0x1006f61a
1006f59e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f5a1:	3b b0 4c 02 00 00    	cmp    esi,DWORD PTR [eax+0x24c]
1006f5a7:	7f 71                	jg     0x1006f61a
1006f5a9:	8b 83 84 03 00 00    	mov    eax,DWORD PTR [ebx+0x384]
1006f5af:	c7 01 03 00 00 00    	mov    DWORD PTR [ecx],0x3
1006f5b5:	83 e8 00             	sub    eax,0x0
1006f5b8:	74 18                	je     0x1006f5d2
1006f5ba:	83 e8 01             	sub    eax,0x1
1006f5bd:	74 0c                	je     0x1006f5cb
1006f5bf:	83 e8 01             	sub    eax,0x1
1006f5c2:	75 1a                	jne    0x1006f5de
1006f5c4:	68 d8 97 1b 10       	push   0x101b97d8
1006f5c9:	eb 0c                	jmp    0x1006f5d7
1006f5cb:	68 c8 97 1b 10       	push   0x101b97c8
1006f5d0:	eb 05                	jmp    0x1006f5d7
1006f5d2:	68 b4 97 1b 10       	push   0x101b97b4
1006f5d7:	8b cb                	mov    ecx,ebx
1006f5d9:	e8 e2 2a 05 00       	call   0x100c20c0
1006f5de:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f5e1:	ff b0 2c 01 00 00    	push   DWORD PTR [eax+0x12c]
1006f5e7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f5ed:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006f5f3:	83 c4 04             	add    esp,0x4
1006f5f6:	50                   	push   eax
1006f5f7:	e8 94 fd f9 ff       	call   0x1000f390
1006f5fc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f601:	83 c4 08             	add    esp,0x8
1006f604:	d9 5c 24 28          	fstp   DWORD PTR [esp+0x28]
1006f608:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
1006f60e:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1006f612:	f3 0f 11 83 74 03 00 	movss  DWORD PTR [ebx+0x374],xmm0
1006f619:	00 
1006f61a:	0f 57 c9             	xorps  xmm1,xmm1
1006f61d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f620:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006f627:	00 
1006f628:	0f 2e c1             	ucomiss xmm0,xmm1
1006f62b:	9f                   	lahf
1006f62c:	f6 c4 44             	test   ah,0x44
1006f62f:	0f 8b 0b 01 00 00    	jnp    0x1006f740
1006f635:	8b 83 80 03 00 00    	mov    eax,DWORD PTR [ebx+0x380]
1006f63b:	83 f8 03             	cmp    eax,0x3
1006f63e:	75 26                	jne    0x1006f666
1006f640:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f645:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f649:	0f 2f 83 74 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x374]
1006f650:	0f 86 ea 00 00 00    	jbe    0x1006f740
1006f656:	53                   	push   ebx
1006f657:	e8 a4 a2 0a 00       	call   0x10119900
1006f65c:	83 c4 04             	add    esp,0x4
1006f65f:	5f                   	pop    edi
1006f660:	5e                   	pop    esi
1006f661:	5b                   	pop    ebx
1006f662:	8b e5                	mov    esp,ebp
1006f664:	5d                   	pop    ebp
1006f665:	c3                   	ret
1006f666:	83 f8 02             	cmp    eax,0x2
1006f669:	0f 85 d1 00 00 00    	jne    0x1006f740
1006f66f:	8b 83 68 03 00 00    	mov    eax,DWORD PTR [ebx+0x368]
1006f675:	3b 83 6c 03 00 00    	cmp    eax,DWORD PTR [ebx+0x36c]
1006f67b:	0f 8d bf 00 00 00    	jge    0x1006f740
1006f681:	8b 83 84 03 00 00    	mov    eax,DWORD PTR [ebx+0x384]
1006f687:	83 e8 00             	sub    eax,0x0
1006f68a:	74 72                	je     0x1006f6fe
1006f68c:	83 e8 01             	sub    eax,0x1
1006f68f:	74 3d                	je     0x1006f6ce
1006f691:	83 e8 01             	sub    eax,0x1
1006f694:	0f 85 a6 00 00 00    	jne    0x1006f740
1006f69a:	68 64 97 1b 10       	push   0x101b9764
1006f69f:	8b cb                	mov    ecx,ebx
1006f6a1:	e8 0a f3 f9 ff       	call   0x1000e9b0
1006f6a6:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1006f6a9:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1006f6af:	0f 85 88 00 00 00    	jne    0x1006f73d
1006f6b5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f6ba:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f6be:	0f 2f 83 74 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x374]
1006f6c5:	76 76                	jbe    0x1006f73d
1006f6c7:	68 70 97 1b 10       	push   0x101b9770
1006f6cc:	eb 5e                	jmp    0x1006f72c
1006f6ce:	68 48 97 1b 10       	push   0x101b9748
1006f6d3:	8b cb                	mov    ecx,ebx
1006f6d5:	e8 d6 f2 f9 ff       	call   0x1000e9b0
1006f6da:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1006f6dd:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1006f6e3:	75 58                	jne    0x1006f73d
1006f6e5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f6ea:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f6ee:	0f 2f 83 74 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x374]
1006f6f5:	76 46                	jbe    0x1006f73d
1006f6f7:	68 58 97 1b 10       	push   0x101b9758
1006f6fc:	eb 2e                	jmp    0x1006f72c
1006f6fe:	68 28 97 1b 10       	push   0x101b9728
1006f703:	8b cb                	mov    ecx,ebx
1006f705:	e8 a6 f2 f9 ff       	call   0x1000e9b0
1006f70a:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1006f70d:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1006f713:	75 28                	jne    0x1006f73d
1006f715:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f71a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f71e:	0f 2f 83 74 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x374]
1006f725:	76 16                	jbe    0x1006f73d
1006f727:	68 38 97 1b 10       	push   0x101b9738
1006f72c:	8b cb                	mov    ecx,ebx
1006f72e:	c7 83 80 03 00 00 01 	mov    DWORD PTR [ebx+0x380],0x1
1006f735:	00 00 00 
1006f738:	e8 83 29 05 00       	call   0x100c20c0
1006f73d:	0f 57 c9             	xorps  xmm1,xmm1
1006f740:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f743:	c6 83 70 03 00 00 00 	mov    BYTE PTR [ebx+0x370],0x0
1006f74a:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006f751:	00 
1006f752:	0f 2e c1             	ucomiss xmm0,xmm1
1006f755:	9f                   	lahf
1006f756:	f6 c4 44             	test   ah,0x44
1006f759:	0f 8b 8c 07 00 00    	jnp    0x1006feeb
1006f75f:	83 bb 80 03 00 00 01 	cmp    DWORD PTR [ebx+0x380],0x1
1006f766:	0f 85 7f 07 00 00    	jne    0x1006feeb
1006f76c:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f772:	85 c9                	test   ecx,ecx
1006f774:	75 4b                	jne    0x1006f7c1
1006f776:	68 30 21 1a 10       	push   0x101a2130
1006f77b:	51                   	push   ecx
1006f77c:	e8 df 8c 0a 00       	call   0x10118460
1006f781:	8b f0                	mov    esi,eax
1006f783:	83 c4 08             	add    esp,0x8
1006f786:	85 f6                	test   esi,esi
1006f788:	0f 84 5a 07 00 00    	je     0x1006fee8
1006f78e:	8b 16                	mov    edx,DWORD PTR [esi]
1006f790:	8b ce                	mov    ecx,esi
1006f792:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1006f798:	85 c0                	test   eax,eax
1006f79a:	0f 84 48 07 00 00    	je     0x1006fee8
1006f7a0:	ff 76 04             	push   DWORD PTR [esi+0x4]
1006f7a3:	e8 38 2e fa ff       	call   0x100125e0
1006f7a8:	83 c4 04             	add    esp,0x4
1006f7ab:	0f 57 c9             	xorps  xmm1,xmm1
1006f7ae:	85 c0                	test   eax,eax
1006f7b0:	0f 84 35 07 00 00    	je     0x1006feeb
1006f7b6:	89 83 8c 03 00 00    	mov    DWORD PTR [ebx+0x38c],eax
1006f7bc:	e9 2a 07 00 00       	jmp    0x1006feeb
1006f7c1:	81 c1 90 03 00 00    	add    ecx,0x390
1006f7c7:	e8 b4 7f fa ff       	call   0x10017780
1006f7cc:	85 c0                	test   eax,eax
1006f7ce:	0f 84 14 07 00 00    	je     0x1006fee8
1006f7d4:	8d 44 24 6c          	lea    eax,[esp+0x6c]
1006f7d8:	8b cb                	mov    ecx,ebx
1006f7da:	50                   	push   eax
1006f7db:	8d 44 24 64          	lea    eax,[esp+0x64]
1006f7df:	50                   	push   eax
1006f7e0:	6a 00                	push   0x0
1006f7e2:	e8 d9 ef f9 ff       	call   0x1000e7c0
1006f7e7:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f7ed:	81 c1 90 03 00 00    	add    ecx,0x390
1006f7f3:	e8 a8 7f fa ff       	call   0x100177a0
1006f7f8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006f7fb:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1006f800:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
1006f806:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1006f80b:	f3 0f 11 44 24 3c    	movss  DWORD PTR [esp+0x3c],xmm0
1006f811:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f816:	8d 44 24 78          	lea    eax,[esp+0x78]
1006f81a:	f3 0f 58 05 30 16 1b 	addss  xmm0,DWORD PTR ds:0x101b1630
1006f821:	10 
1006f822:	50                   	push   eax
1006f823:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f826:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
1006f82c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f832:	8d 44 24 40          	lea    eax,[esp+0x40]
1006f836:	6a 00                	push   0x0
1006f838:	50                   	push   eax
1006f839:	8d 44 24 70          	lea    eax,[esp+0x70]
1006f83d:	50                   	push   eax
1006f83e:	e8 bd af 0a 00       	call   0x1011a800
1006f843:	8b b4 24 bc 00 00 00 	mov    esi,DWORD PTR [esp+0xbc]
1006f84a:	83 c4 14             	add    esp,0x14
1006f84d:	85 f6                	test   esi,esi
1006f84f:	0f 84 93 06 00 00    	je     0x1006fee8
1006f855:	8b 76 7c             	mov    esi,DWORD PTR [esi+0x7c]
1006f858:	85 f6                	test   esi,esi
1006f85a:	0f 84 88 06 00 00    	je     0x1006fee8
1006f860:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f866:	81 c1 90 03 00 00    	add    ecx,0x390
1006f86c:	e8 1f 7f fa ff       	call   0x10017790
1006f871:	3b f0                	cmp    esi,eax
1006f873:	0f 85 6f 06 00 00    	jne    0x1006fee8
1006f879:	80 bb 70 03 00 00 00 	cmp    BYTE PTR [ebx+0x370],0x0
1006f880:	75 07                	jne    0x1006f889
1006f882:	c6 83 70 03 00 00 01 	mov    BYTE PTR [ebx+0x370],0x1
1006f889:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006f88e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f892:	0f 2f 83 78 03 00 00 	comiss xmm0,DWORD PTR [ebx+0x378]
1006f899:	0f 86 49 06 00 00    	jbe    0x1006fee8
1006f89f:	83 bb 7c 03 00 00 00 	cmp    DWORD PTR [ebx+0x37c],0x0
1006f8a6:	0f 8e 3c 06 00 00    	jle    0x1006fee8
1006f8ac:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f8af:	83 c0 50             	add    eax,0x50
1006f8b2:	50                   	push   eax
1006f8b3:	e8 68 9a 0a 00       	call   0x10119320
1006f8b8:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f8bb:	0f 57 c0             	xorps  xmm0,xmm0
1006f8be:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f8c4:	83 c4 04             	add    esp,0x4
1006f8c7:	81 c1 90 03 00 00    	add    ecx,0x390
1006f8cd:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
1006f8d2:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
1006f8d7:	f3 0f 58 d0          	addss  xmm2,xmm0
1006f8db:	f3 0f 58 c8          	addss  xmm1,xmm0
1006f8df:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f8e4:	f3 0f 58 05 10 98 1b 	addss  xmm0,DWORD PTR ds:0x101b9810
1006f8eb:	10 
1006f8ec:	f3 0f 11 54 24 0c    	movss  DWORD PTR [esp+0xc],xmm2
1006f8f2:	f3 0f 11 4c 24 10    	movss  DWORD PTR [esp+0x10],xmm1
1006f8f8:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
1006f8fe:	e8 9d 7e fa ff       	call   0x100177a0
1006f903:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f909:	8b f0                	mov    esi,eax
1006f90b:	81 c1 90 03 00 00    	add    ecx,0x390
1006f911:	e8 8a 7e fa ff       	call   0x100177a0
1006f916:	8b 16                	mov    edx,DWORD PTR [esi]
1006f918:	8b ce                	mov    ecx,esi
1006f91a:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1006f91d:	8d 44 24 0c          	lea    eax,[esp+0xc]
1006f921:	50                   	push   eax
1006f922:	8d 44 24 4c          	lea    eax,[esp+0x4c]
1006f926:	50                   	push   eax
1006f927:	ff 92 08 01 00 00    	call   DWORD PTR [edx+0x108]
1006f92d:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006f933:	81 c1 90 03 00 00    	add    ecx,0x390
1006f939:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006f93d:	f3 0f 5c 47 08       	subss  xmm0,DWORD PTR [edi+0x8]
1006f942:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
1006f948:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1006f94d:	f3 0f 5c 47 0c       	subss  xmm0,DWORD PTR [edi+0xc]
1006f952:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
1006f958:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1006f95d:	f3 0f 5c 47 10       	subss  xmm0,DWORD PTR [edi+0x10]
1006f962:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1006f968:	e8 33 7e fa ff       	call   0x100177a0
1006f96d:	f3 0f 10 54 24 28    	movss  xmm2,DWORD PTR [esp+0x28]
1006f973:	8d 4c 24 48          	lea    ecx,[esp+0x48]
1006f977:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006f97a:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
1006f97f:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1006f984:	f3 0f 58 50 08       	addss  xmm2,DWORD PTR [eax+0x8]
1006f989:	f3 0f 58 4c 24 44    	addss  xmm1,DWORD PTR [esp+0x44]
1006f98f:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
1006f995:	8d 44 24 18          	lea    eax,[esp+0x18]
1006f999:	50                   	push   eax
1006f99a:	f3 0f 5c 54 24 10    	subss  xmm2,DWORD PTR [esp+0x10]
1006f9a0:	f3 0f 5c 4c 24 14    	subss  xmm1,DWORD PTR [esp+0x14]
1006f9a6:	f3 0f 5c 44 24 18    	subss  xmm0,DWORD PTR [esp+0x18]
1006f9ac:	f3 0f 11 54 24 4c    	movss  DWORD PTR [esp+0x4c],xmm2
1006f9b2:	f3 0f 11 4c 24 50    	movss  DWORD PTR [esp+0x50],xmm1
1006f9b8:	f3 0f 11 44 24 54    	movss  DWORD PTR [esp+0x54],xmm0
1006f9be:	e8 ad 84 fa ff       	call   0x10017e70
1006f9c3:	8b 83 8c 03 00 00    	mov    eax,DWORD PTR [ebx+0x38c]
1006f9c9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006f9cc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f9d2:	6a 00                	push   0x0
1006f9d4:	ff 35 08 66 22 10    	push   DWORD PTR ds:0x10226608
1006f9da:	6a 01                	push   0x1
1006f9dc:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1006f9e2:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006f9e5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006f9eb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1006f9f1:	50                   	push   eax
1006f9f2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1006f9f8:	6a 01                	push   0x1
1006f9fa:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006fa00:	83 c4 1c             	add    esp,0x1c
1006fa03:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1006fa09:	8b 83 84 03 00 00    	mov    eax,DWORD PTR [ebx+0x384]
1006fa0f:	83 e8 00             	sub    eax,0x0
1006fa12:	0f 84 36 03 00 00    	je     0x1006fd4e
1006fa18:	83 e8 01             	sub    eax,0x1
1006fa1b:	0f 84 9a 01 00 00    	je     0x1006fbbb
1006fa21:	83 e8 01             	sub    eax,0x1
1006fa24:	0f 85 be 04 00 00    	jne    0x1006fee8
1006fa2a:	38 83 71 03 00 00    	cmp    BYTE PTR [ebx+0x371],al
1006fa30:	75 34                	jne    0x1006fa66
1006fa32:	6a 64                	push   0x64
1006fa34:	50                   	push   eax
1006fa35:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fa38:	83 ec 08             	sub    esp,0x8
1006fa3b:	c6 83 71 03 00 00 01 	mov    BYTE PTR [ebx+0x371],0x1
1006fa42:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006fa49:	3f 
1006fa4a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006fa51:	68 e8 97 1b 10       	push   0x101b97e8
1006fa56:	6a 01                	push   0x1
1006fa58:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006fa5e:	e8 8d cf 08 00       	call   0x100fc9f0
1006fa63:	83 c4 1c             	add    esp,0x1c
1006fa66:	ff 8b 7c 03 00 00    	dec    DWORD PTR [ebx+0x37c]
1006fa6c:	8d 44 24 54          	lea    eax,[esp+0x54]
1006fa70:	50                   	push   eax
1006fa71:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fa75:	8b cb                	mov    ecx,ebx
1006fa77:	50                   	push   eax
1006fa78:	6a 03                	push   0x3
1006fa7a:	e8 41 ed f9 ff       	call   0x1000e7c0
1006fa7f:	6a 00                	push   0x0
1006fa81:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fa85:	50                   	push   eax
1006fa86:	68 7c 97 1b 10       	push   0x101b977c
1006fa8b:	e8 70 f9 02 00       	call   0x1009f400
1006fa90:	83 c4 0c             	add    esp,0xc
1006fa93:	8b f0                	mov    esi,eax
1006fa95:	8b ce                	mov    ecx,esi
1006fa97:	6a 00                	push   0x0
1006fa99:	68 80 00 00 00       	push   0x80
1006fa9e:	68 ff 00 00 00       	push   0xff
1006faa3:	68 ff 00 00 00       	push   0xff
1006faa8:	68 ff 00 00 00       	push   0xff
1006faad:	6a 05                	push   0x5
1006faaf:	e8 cc 0a 00 00       	call   0x10070580
1006fab4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fab7:	51                   	push   ecx
1006fab8:	8b ce                	mov    ecx,esi
1006faba:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1006fac1:	c7 80 48 01 00 00 00 	mov    DWORD PTR [eax+0x148],0x3e800000
1006fac8:	00 80 3e 
1006facb:	8b 06                	mov    eax,DWORD PTR [esi]
1006facd:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006fad0:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1006fad7:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fada:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
1006fae0:	85 ff                	test   edi,edi
1006fae2:	74 36                	je     0x1006fb1a
1006fae4:	57                   	push   edi
1006fae5:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1006faeb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006faee:	83 c4 04             	add    esp,0x4
1006faf1:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
1006faf7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fafa:	c7 80 14 01 00 00 03 	mov    DWORD PTR [eax+0x114],0x3
1006fb01:	00 00 00 
1006fb04:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fb07:	89 b8 98 01 00 00    	mov    DWORD PTR [eax+0x198],edi
1006fb0d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fb10:	c7 80 08 01 00 00 0c 	mov    DWORD PTR [eax+0x108],0xc
1006fb17:	00 00 00 
1006fb1a:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
1006fb20:	8b cb                	mov    ecx,ebx
1006fb22:	6a 00                	push   0x0
1006fb24:	6a 01                	push   0x1
1006fb26:	6a 01                	push   0x1
1006fb28:	6a 09                	push   0x9
1006fb2a:	83 ec 10             	sub    esp,0x10
1006fb2d:	8b c4                	mov    eax,esp
1006fb2f:	c7 44 24 0c 00 00 80 	mov    DWORD PTR [esp+0xc],0x44800000
1006fb36:	44 
1006fb37:	83 ec 0c             	sub    esp,0xc
1006fb3a:	c7 00 f1 80 b2 3d    	mov    DWORD PTR [eax],0x3db280f1
1006fb40:	c7 40 04 f1 80 b2 3d 	mov    DWORD PTR [eax+0x4],0x3db280f1
1006fb47:	c7 40 08 f1 80 b2 3d 	mov    DWORD PTR [eax+0x8],0x3db280f1
1006fb4e:	8b c4                	mov    eax,esp
1006fb50:	83 ec 0c             	sub    esp,0xc
1006fb53:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fb57:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
1006fb5d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fb62:	f3 0f 10 44 24 58    	movss  xmm0,DWORD PTR [esp+0x58]
1006fb68:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fb6d:	8b c4                	mov    eax,esp
1006fb6f:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1006fb75:	6a 01                	push   0x1
1006fb77:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fb7b:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
1006fb81:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fb86:	f3 0f 10 44 24 50    	movss  xmm0,DWORD PTR [esp+0x50]
1006fb8c:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fb91:	e8 5a 89 01 00       	call   0x100884f0
1006fb96:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006fb9b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006fb9f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006fba2:	f2 0f 58 05 08 98 1b 	addsd  xmm0,QWORD PTR ds:0x101b9808
1006fba9:	10 
1006fbaa:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006fbae:	f3 0f 11 83 78 03 00 	movss  DWORD PTR [ebx+0x378],xmm0
1006fbb5:	00 
1006fbb6:	e9 2d 03 00 00       	jmp    0x1006fee8
1006fbbb:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fbbe:	6a 64                	push   0x64
1006fbc0:	6a 00                	push   0x0
1006fbc2:	83 ec 08             	sub    esp,0x8
1006fbc5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006fbcc:	3f 
1006fbcd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006fbd4:	68 28 08 1b 10       	push   0x101b0828
1006fbd9:	6a 01                	push   0x1
1006fbdb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006fbe1:	e8 0a ce 08 00       	call   0x100fc9f0
1006fbe6:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
1006fbec:	83 c4 1c             	add    esp,0x1c
1006fbef:	8b cb                	mov    ecx,ebx
1006fbf1:	6a 00                	push   0x0
1006fbf3:	6a 01                	push   0x1
1006fbf5:	6a 04                	push   0x4
1006fbf7:	6a 09                	push   0x9
1006fbf9:	83 ec 10             	sub    esp,0x10
1006fbfc:	8b c4                	mov    eax,esp
1006fbfe:	c7 44 24 0c 00 00 80 	mov    DWORD PTR [esp+0xc],0x44800000
1006fc05:	44 
1006fc06:	83 ec 0c             	sub    esp,0xc
1006fc09:	c7 00 4d f3 0e 3d    	mov    DWORD PTR [eax],0x3d0ef34d
1006fc0f:	c7 40 04 4d f3 0e 3d 	mov    DWORD PTR [eax+0x4],0x3d0ef34d
1006fc16:	c7 40 08 4d f3 0e 3d 	mov    DWORD PTR [eax+0x8],0x3d0ef34d
1006fc1d:	8b c4                	mov    eax,esp
1006fc1f:	83 ec 0c             	sub    esp,0xc
1006fc22:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fc26:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
1006fc2c:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fc31:	f3 0f 10 44 24 58    	movss  xmm0,DWORD PTR [esp+0x58]
1006fc37:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fc3c:	8b c4                	mov    eax,esp
1006fc3e:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1006fc44:	6a 05                	push   0x5
1006fc46:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fc4a:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
1006fc50:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fc55:	f3 0f 10 44 24 50    	movss  xmm0,DWORD PTR [esp+0x50]
1006fc5b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fc60:	e8 8b 88 01 00       	call   0x100884f0
1006fc65:	83 ec 08             	sub    esp,0x8
1006fc68:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1006fc6f:	3f 
1006fc70:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1006fc77:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1006fc7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006fc82:	83 c4 08             	add    esp,0x8
1006fc85:	dd 5c 24 18          	fstp   QWORD PTR [esp+0x18]
1006fc89:	8b cb                	mov    ecx,ebx
1006fc8b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006fc8f:	8d 44 24 54          	lea    eax,[esp+0x54]
1006fc93:	ff 8b 7c 03 00 00    	dec    DWORD PTR [ebx+0x37c]
1006fc99:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006fc9c:	50                   	push   eax
1006fc9d:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fca1:	50                   	push   eax
1006fca2:	6a 01                	push   0x1
1006fca4:	f2 0f 58 05 00 94 1b 	addsd  xmm0,QWORD PTR ds:0x101b9400
1006fcab:	10 
1006fcac:	f2 0f 58 44 24 24    	addsd  xmm0,QWORD PTR [esp+0x24]
1006fcb2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006fcb6:	f3 0f 11 83 78 03 00 	movss  DWORD PTR [ebx+0x378],xmm0
1006fcbd:	00 
1006fcbe:	e8 fd ea f9 ff       	call   0x1000e7c0
1006fcc3:	6a 00                	push   0x0
1006fcc5:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fcc9:	50                   	push   eax
1006fcca:	68 7c 97 1b 10       	push   0x101b977c
1006fccf:	e8 2c f7 02 00       	call   0x1009f400
1006fcd4:	83 c4 0c             	add    esp,0xc
1006fcd7:	8b f0                	mov    esi,eax
1006fcd9:	8b ce                	mov    ecx,esi
1006fcdb:	6a 00                	push   0x0
1006fcdd:	68 80 00 00 00       	push   0x80
1006fce2:	68 ff 00 00 00       	push   0xff
1006fce7:	68 ff 00 00 00       	push   0xff
1006fcec:	68 ff 00 00 00       	push   0xff
1006fcf1:	6a 05                	push   0x5
1006fcf3:	e8 88 08 00 00       	call   0x10070580
1006fcf8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fcfb:	51                   	push   ecx
1006fcfc:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1006fd03:	c7 80 48 01 00 00 cd 	mov    DWORD PTR [eax+0x148],0x3dcccccd
1006fd0a:	cc cc 3d 
1006fd0d:	8b 06                	mov    eax,DWORD PTR [esi]
1006fd0f:	8b ce                	mov    ecx,esi
1006fd11:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006fd14:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1006fd1b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fd1e:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
1006fd24:	85 ff                	test   edi,edi
1006fd26:	0f 84 bc 01 00 00    	je     0x1006fee8
1006fd2c:	57                   	push   edi
1006fd2d:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1006fd33:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006fd36:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
1006fd3c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fd3f:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
1006fd46:	00 00 00 
1006fd49:	e9 81 01 00 00       	jmp    0x1006fecf
1006fd4e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fd51:	6a 64                	push   0x64
1006fd53:	6a 00                	push   0x0
1006fd55:	83 ec 08             	sub    esp,0x8
1006fd58:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006fd5f:	3f 
1006fd60:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006fd67:	68 44 91 1b 10       	push   0x101b9144
1006fd6c:	6a 01                	push   0x1
1006fd6e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006fd74:	e8 77 cc 08 00       	call   0x100fc9f0
1006fd79:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
1006fd7f:	83 c4 1c             	add    esp,0x1c
1006fd82:	8b cb                	mov    ecx,ebx
1006fd84:	6a 00                	push   0x0
1006fd86:	6a 02                	push   0x2
1006fd88:	6a 0a                	push   0xa
1006fd8a:	6a 09                	push   0x9
1006fd8c:	83 ec 10             	sub    esp,0x10
1006fd8f:	8b c4                	mov    eax,esp
1006fd91:	c7 44 24 0c 00 00 80 	mov    DWORD PTR [esp+0xc],0x44800000
1006fd98:	44 
1006fd99:	83 ec 0c             	sub    esp,0xc
1006fd9c:	c7 00 e3 aa 32 3d    	mov    DWORD PTR [eax],0x3d32aae3
1006fda2:	c7 40 04 e3 aa 32 3d 	mov    DWORD PTR [eax+0x4],0x3d32aae3
1006fda9:	c7 40 08 e3 aa 32 3d 	mov    DWORD PTR [eax+0x8],0x3d32aae3
1006fdb0:	8b c4                	mov    eax,esp
1006fdb2:	83 ec 0c             	sub    esp,0xc
1006fdb5:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fdb9:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
1006fdbf:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fdc4:	f3 0f 10 44 24 58    	movss  xmm0,DWORD PTR [esp+0x58]
1006fdca:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fdcf:	8b c4                	mov    eax,esp
1006fdd1:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1006fdd7:	6a 05                	push   0x5
1006fdd9:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1006fddd:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
1006fde3:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1006fde8:	f3 0f 10 44 24 50    	movss  xmm0,DWORD PTR [esp+0x50]
1006fdee:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1006fdf3:	e8 f8 86 01 00       	call   0x100884f0
1006fdf8:	83 ec 08             	sub    esp,0x8
1006fdfb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1006fe02:	3f 
1006fe03:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1006fe0a:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1006fe10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006fe15:	83 c4 08             	add    esp,0x8
1006fe18:	8b cb                	mov    ecx,ebx
1006fe1a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006fe1e:	8d 44 24 54          	lea    eax,[esp+0x54]
1006fe22:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006fe29:	10 
1006fe2a:	ff 8b 7c 03 00 00    	dec    DWORD PTR [ebx+0x37c]
1006fe30:	50                   	push   eax
1006fe31:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fe35:	50                   	push   eax
1006fe36:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
1006fe3c:	d8 44 24 20          	fadd   DWORD PTR [esp+0x20]
1006fe40:	6a 02                	push   0x2
1006fe42:	d9 9b 78 03 00 00    	fstp   DWORD PTR [ebx+0x378]
1006fe48:	e8 73 e9 f9 ff       	call   0x1000e7c0
1006fe4d:	6a 00                	push   0x0
1006fe4f:	8d 44 24 30          	lea    eax,[esp+0x30]
1006fe53:	50                   	push   eax
1006fe54:	68 7c 97 1b 10       	push   0x101b977c
1006fe59:	e8 a2 f5 02 00       	call   0x1009f400
1006fe5e:	83 c4 0c             	add    esp,0xc
1006fe61:	8b f0                	mov    esi,eax
1006fe63:	8b ce                	mov    ecx,esi
1006fe65:	6a 00                	push   0x0
1006fe67:	68 80 00 00 00       	push   0x80
1006fe6c:	68 ff 00 00 00       	push   0xff
1006fe71:	68 ff 00 00 00       	push   0xff
1006fe76:	68 ff 00 00 00       	push   0xff
1006fe7b:	6a 05                	push   0x5
1006fe7d:	e8 fe 06 00 00       	call   0x10070580
1006fe82:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fe85:	51                   	push   ecx
1006fe86:	8b ce                	mov    ecx,esi
1006fe88:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1006fe8f:	c7 80 48 01 00 00 00 	mov    DWORD PTR [eax+0x148],0x3e800000
1006fe96:	00 80 3e 
1006fe99:	8b 06                	mov    eax,DWORD PTR [esi]
1006fe9b:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006fe9e:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1006fea5:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006fea8:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
1006feae:	85 ff                	test   edi,edi
1006feb0:	74 36                	je     0x1006fee8
1006feb2:	57                   	push   edi
1006feb3:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1006feb9:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006febc:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
1006fec2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fec5:	c7 80 14 01 00 00 02 	mov    DWORD PTR [eax+0x114],0x2
1006fecc:	00 00 00 
1006fecf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fed2:	83 c4 04             	add    esp,0x4
1006fed5:	89 b8 98 01 00 00    	mov    DWORD PTR [eax+0x198],edi
1006fedb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006fede:	c7 80 08 01 00 00 0c 	mov    DWORD PTR [eax+0x108],0xc
1006fee5:	00 00 00 
1006fee8:	0f 57 c9             	xorps  xmm1,xmm1
1006feeb:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006feee:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006fef5:	00 
1006fef6:	0f 2e c1             	ucomiss xmm0,xmm1
1006fef9:	9f                   	lahf
1006fefa:	f6 c4 44             	test   ah,0x44
1006fefd:	0f 8b d9 00 00 00    	jnp    0x1006ffdc
1006ff03:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006ff09:	85 c9                	test   ecx,ecx
1006ff0b:	0f 84 cb 00 00 00    	je     0x1006ffdc
1006ff11:	81 c1 90 03 00 00    	add    ecx,0x390
1006ff17:	e8 64 78 fa ff       	call   0x10017780
1006ff1c:	85 c0                	test   eax,eax
1006ff1e:	0f 84 b8 00 00 00    	je     0x1006ffdc
1006ff24:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006ff27:	83 c0 50             	add    eax,0x50
1006ff2a:	50                   	push   eax
1006ff2b:	e8 f0 93 0a 00       	call   0x10119320
1006ff30:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006ff36:	83 c4 04             	add    esp,0x4
1006ff39:	81 c1 90 03 00 00    	add    ecx,0x390
1006ff3f:	e8 5c 78 fa ff       	call   0x100177a0
1006ff44:	8b 8b 8c 03 00 00    	mov    ecx,DWORD PTR [ebx+0x38c]
1006ff4a:	83 ec 0c             	sub    esp,0xc
1006ff4d:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
1006ff50:	81 c1 90 03 00 00    	add    ecx,0x390
1006ff56:	8b fc                	mov    edi,esp
1006ff58:	e8 43 78 fa ff       	call   0x100177a0
1006ff5d:	8b cb                	mov    ecx,ebx
1006ff5f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006ff62:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1006ff67:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
1006ff6c:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1006ff71:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
1006ff76:	f3 0f 5c 4e 10       	subss  xmm1,DWORD PTR [esi+0x10]
1006ff7b:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1006ff80:	f3 0f 11 57 04       	movss  DWORD PTR [edi+0x4],xmm2
1006ff85:	f3 0f 11 4f 08       	movss  DWORD PTR [edi+0x8],xmm1
1006ff8a:	f3 0f 11 07          	movss  DWORD PTR [edi],xmm0
1006ff8e:	e8 cd 27 05 00       	call   0x100c2760
1006ff93:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1006ff96:	f3 0f 10 15 cc 13 1a 	movss  xmm2,DWORD PTR ds:0x101a13cc
1006ff9d:	10 
1006ff9e:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1006ffa2:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
1006ffa8:	f3 0f 5c 48 54       	subss  xmm1,DWORD PTR [eax+0x54]
1006ffad:	0f 2f 0d c4 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a13c4
1006ffb4:	76 04                	jbe    0x1006ffba
1006ffb6:	f3 0f 5c ca          	subss  xmm1,xmm2
1006ffba:	f3 0f 10 05 d4 13 1a 	movss  xmm0,DWORD PTR ds:0x101a13d4
1006ffc1:	10 
1006ffc2:	0f 2f c1             	comiss xmm0,xmm1
1006ffc5:	76 04                	jbe    0x1006ffcb
1006ffc7:	f3 0f 58 ca          	addss  xmm1,xmm2
1006ffcb:	51                   	push   ecx
1006ffcc:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1006ffd1:	8b cb                	mov    ecx,ebx
1006ffd3:	6a 02                	push   0x2
1006ffd5:	e8 96 eb f9 ff       	call   0x1000eb70
1006ffda:	dd d8                	fstp   st(0)
1006ffdc:	8b cb                	mov    ecx,ebx
1006ffde:	e8 4d 04 05 00       	call   0x100c0430
1006ffe3:	5f                   	pop    edi
1006ffe4:	5e                   	pop    esi
1006ffe5:	5b                   	pop    ebx
1006ffe6:	8b e5                	mov    esp,ebp
1006ffe8:	5d                   	pop    ebp
1006ffe9:	c3                   	ret
