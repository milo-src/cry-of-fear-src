
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e7140 <.text+0xe6140>:
100e7140:	55                   	push   ebp
100e7141:	8b ec                	mov    ebp,esp
100e7143:	83 ec 68             	sub    esp,0x68
100e7146:	56                   	push   esi
100e7147:	57                   	push   edi
100e7148:	8b f1                	mov    esi,ecx
100e714a:	e8 61 ec 00 00       	call   0x100f5db0
100e714f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7152:	83 c0 74             	add    eax,0x74
100e7155:	50                   	push   eax
100e7156:	e8 c5 21 03 00       	call   0x10119320
100e715b:	8b 06                	mov    eax,DWORD PTR [esi]
100e715d:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e7160:	83 c4 04             	add    esp,0x4
100e7163:	51                   	push   ecx
100e7164:	8b ce                	mov    ecx,esi
100e7166:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e716c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e7171:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e7178:	10 
100e7179:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e717e:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e7183:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e7188:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e718d:	8d 45 98             	lea    eax,[ebp-0x68]
100e7190:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e7194:	50                   	push   eax
100e7195:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7198:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e719c:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e71a0:	f3 0f 58 e1          	addss  xmm4,xmm1
100e71a4:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e71a9:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e71ae:	f3 0f 58 ca          	addss  xmm1,xmm2
100e71b2:	f3 0f 58 c3          	addss  xmm0,xmm3
100e71b6:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e71bb:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e71c0:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e71c5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e71cb:	8d 45 e8             	lea    eax,[ebp-0x18]
100e71ce:	6a 00                	push   0x0
100e71d0:	50                   	push   eax
100e71d1:	8d 45 f4             	lea    eax,[ebp-0xc]
100e71d4:	50                   	push   eax
100e71d5:	e8 26 36 03 00       	call   0x1011a800
100e71da:	83 c4 08             	add    esp,0x8
100e71dd:	8b ce                	mov    ecx,esi
100e71df:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100e71e6:	00 
100e71e7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0xc1000000
100e71ee:	c1 
100e71ef:	c7 04 24 00 00 40 c0 	mov    DWORD PTR [esp],0xc0400000
100e71f6:	e8 b5 1f 01 00       	call   0x100f91b0
100e71fb:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7200:	0f 2f 05 90 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1390
100e7207:	0f 82 b6 00 00 00    	jb     0x100e72c3
100e720d:	8d 45 98             	lea    eax,[ebp-0x68]
100e7210:	50                   	push   eax
100e7211:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7214:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e721a:	8d 45 e8             	lea    eax,[ebp-0x18]
100e721d:	6a 03                	push   0x3
100e721f:	6a 00                	push   0x0
100e7221:	50                   	push   eax
100e7222:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7225:	50                   	push   eax
100e7226:	e8 b5 35 03 00       	call   0x1011a7e0
100e722b:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e7232:	10 
100e7233:	83 c4 18             	add    esp,0x18
100e7236:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e723a:	0f 86 83 00 00 00    	jbe    0x100e72c3
100e7240:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7243:	85 c0                	test   eax,eax
100e7245:	75 0e                	jne    0x100e7255
100e7247:	50                   	push   eax
100e7248:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e724e:	83 c4 04             	add    esp,0x4
100e7251:	85 c0                	test   eax,eax
100e7253:	74 13                	je     0x100e7268
100e7255:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e7258:	85 c9                	test   ecx,ecx
100e725a:	74 0c                	je     0x100e7268
100e725c:	8b 01                	mov    eax,DWORD PTR [ecx]
100e725e:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e7264:	85 c0                	test   eax,eax
100e7266:	74 4b                	je     0x100e72b3
100e7268:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e726b:	8b ce                	mov    ecx,esi
100e726d:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e7273:	50                   	push   eax
100e7274:	8d 45 dc             	lea    eax,[ebp-0x24]
100e7277:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e727e:	50                   	push   eax
100e727f:	8d 45 d0             	lea    eax,[ebp-0x30]
100e7282:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e7289:	50                   	push   eax
100e728a:	8d 45 98             	lea    eax,[ebp-0x68]
100e728d:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e7294:	50                   	push   eax
100e7295:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7298:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e729f:	50                   	push   eax
100e72a0:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e72a7:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e72ae:	e8 6d 85 ff ff       	call   0x100df820
100e72b3:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e72b8:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e72bb:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e72c0:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e72c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e72c6:	6a 64                	push   0x64
100e72c8:	6a 00                	push   0x0
100e72ca:	83 ec 08             	sub    esp,0x8
100e72cd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e72d4:	3f 
100e72d5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e72dc:	68 70 4e 1b 10       	push   0x101b4e70
100e72e1:	6a 01                	push   0x1
100e72e3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e72e9:	e8 02 57 01 00       	call   0x100fc9f0
100e72ee:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e72f5:	10 
100e72f6:	83 c4 1c             	add    esp,0x1c
100e72f9:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e72fd:	0f 86 7f 01 00 00    	jbe    0x100e7482
100e7303:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7306:	85 c0                	test   eax,eax
100e7308:	75 12                	jne    0x100e731c
100e730a:	50                   	push   eax
100e730b:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e7311:	83 c4 04             	add    esp,0x4
100e7314:	85 c0                	test   eax,eax
100e7316:	0f 84 f1 00 00 00    	je     0x100e740d
100e731c:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e731f:	85 ff                	test   edi,edi
100e7321:	0f 84 e6 00 00 00    	je     0x100e740d
100e7327:	e8 44 4d 03 00       	call   0x1011c070
100e732c:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e7332:	8d 45 98             	lea    eax,[ebp-0x68]
100e7335:	68 00 10 00 04       	push   0x4001000
100e733a:	50                   	push   eax
100e733b:	83 ec 0c             	sub    esp,0xc
100e733e:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e7341:	8b cc                	mov    ecx,esp
100e7343:	51                   	push   ecx
100e7344:	89 01                	mov    DWORD PTR [ecx],eax
100e7346:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e7349:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e734c:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e734f:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e7352:	8b cf                	mov    ecx,edi
100e7354:	f3 0f 10 05 38 68 22 	movss  xmm0,DWORD PTR ds:0x10226838
100e735b:	10 
100e735c:	8b 07                	mov    eax,DWORD PTR [edi]
100e735e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e7363:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e7366:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e7369:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e736c:	50                   	push   eax
100e736d:	50                   	push   eax
100e736e:	e8 7d 45 03 00       	call   0x1011b8f0
100e7373:	8b 07                	mov    eax,DWORD PTR [edi]
100e7375:	83 c4 08             	add    esp,0x8
100e7378:	8b cf                	mov    ecx,edi
100e737a:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e737d:	85 c0                	test   eax,eax
100e737f:	0f 84 88 00 00 00    	je     0x100e740d
100e7385:	8b 07                	mov    eax,DWORD PTR [edi]
100e7387:	8b cf                	mov    ecx,edi
100e7389:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e738c:	83 f8 01             	cmp    eax,0x1
100e738f:	74 7c                	je     0x100e740d
100e7391:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7394:	83 ec 10             	sub    esp,0x10
100e7397:	83 c0 08             	add    eax,0x8
100e739a:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e73a1:	40 
100e73a2:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e73a9:	3d 
100e73aa:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e73b1:	3e 
100e73b2:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e73b9:	50                   	push   eax
100e73ba:	e8 21 2a 03 00       	call   0x10119de0
100e73bf:	6a 01                	push   0x1
100e73c1:	6a 00                	push   0x0
100e73c3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e73c9:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100e73cc:	83 c4 1c             	add    esp,0x1c
100e73cf:	83 f8 01             	cmp    eax,0x1
100e73d2:	b9 18 4e 1b 10       	mov    ecx,0x101b4e18
100e73d7:	be 44 4e 1b 10       	mov    esi,0x101b4e44
100e73dc:	0f 45 ce             	cmovne ecx,esi
100e73df:	6a 64                	push   0x64
100e73e1:	6a 00                	push   0x0
100e73e3:	83 ec 08             	sub    esp,0x8
100e73e6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e73ed:	3f 
100e73ee:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e73f5:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100e73fb:	51                   	push   ecx
100e73fc:	6a 01                	push   0x1
100e73fe:	50                   	push   eax
100e73ff:	e8 ec 55 01 00       	call   0x100fc9f0
100e7404:	83 c4 1c             	add    esp,0x1c
100e7407:	5f                   	pop    edi
100e7408:	5e                   	pop    esi
100e7409:	8b e5                	mov    esp,ebp
100e740b:	5d                   	pop    ebp
100e740c:	c3                   	ret
100e740d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7410:	83 ec 10             	sub    esp,0x10
100e7413:	83 c0 08             	add    eax,0x8
100e7416:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e741d:	40 
100e741e:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e7425:	3e 
100e7426:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e742d:	3e 
100e742e:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100e7435:	50                   	push   eax
100e7436:	e8 a5 29 03 00       	call   0x10119de0
100e743b:	6a 01                	push   0x1
100e743d:	6a 00                	push   0x0
100e743f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e7445:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100e7448:	83 c4 1c             	add    esp,0x1c
100e744b:	6a 64                	push   0x64
100e744d:	6a 00                	push   0x0
100e744f:	83 ec 08             	sub    esp,0x8
100e7452:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7459:	3f 
100e745a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e7461:	83 f8 01             	cmp    eax,0x1
100e7464:	75 07                	jne    0x100e746d
100e7466:	68 c0 4d 1b 10       	push   0x101b4dc0
100e746b:	eb 05                	jmp    0x100e7472
100e746d:	68 ec 4d 1b 10       	push   0x101b4dec
100e7472:	6a 01                	push   0x1
100e7474:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e747a:	e8 71 55 01 00       	call   0x100fc9f0
100e747f:	83 c4 1c             	add    esp,0x1c
100e7482:	5f                   	pop    edi
100e7483:	5e                   	pop    esi
100e7484:	8b e5                	mov    esp,ebp
100e7486:	5d                   	pop    ebp
100e7487:	c3                   	ret
