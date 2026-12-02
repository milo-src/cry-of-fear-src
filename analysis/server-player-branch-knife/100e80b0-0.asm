
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e80b0 <.text+0xe70b0>:
100e80b0:	55                   	push   ebp
100e80b1:	8b ec                	mov    ebp,esp
100e80b3:	83 ec 68             	sub    esp,0x68
100e80b6:	53                   	push   ebx
100e80b7:	56                   	push   esi
100e80b8:	57                   	push   edi
100e80b9:	8b f9                	mov    edi,ecx
100e80bb:	e8 f0 dc 00 00       	call   0x100f5db0
100e80c0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e80c3:	6a 64                	push   0x64
100e80c5:	6a 00                	push   0x0
100e80c7:	83 ec 08             	sub    esp,0x8
100e80ca:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e80d1:	3f 
100e80d2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e80d9:	68 60 de 1a 10       	push   0x101ade60
100e80de:	6a 01                	push   0x1
100e80e0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e80e6:	e8 05 49 01 00       	call   0x100fc9f0
100e80eb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e80ee:	83 c0 74             	add    eax,0x74
100e80f1:	50                   	push   eax
100e80f2:	e8 29 12 03 00       	call   0x10119320
100e80f7:	8b 07                	mov    eax,DWORD PTR [edi]
100e80f9:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e80fc:	83 c4 20             	add    esp,0x20
100e80ff:	51                   	push   ecx
100e8100:	8b cf                	mov    ecx,edi
100e8102:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e8108:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e810d:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e8114:	10 
100e8115:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e811a:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e811f:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e8124:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e8129:	8d 45 98             	lea    eax,[ebp-0x68]
100e812c:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e8130:	50                   	push   eax
100e8131:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e8134:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e8138:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e813c:	f3 0f 58 e1          	addss  xmm4,xmm1
100e8140:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e8145:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e814a:	f3 0f 58 ca          	addss  xmm1,xmm2
100e814e:	f3 0f 58 c3          	addss  xmm0,xmm3
100e8152:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e8157:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e815c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e8161:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8167:	8d 45 e8             	lea    eax,[ebp-0x18]
100e816a:	6a 00                	push   0x0
100e816c:	50                   	push   eax
100e816d:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8170:	50                   	push   eax
100e8171:	e8 8a 26 03 00       	call   0x1011a800
100e8176:	83 c4 08             	add    esp,0x8
100e8179:	8b cf                	mov    ecx,edi
100e817b:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100e8182:	00 
100e8183:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100e818a:	3f 
100e818b:	c7 04 24 00 00 80 c0 	mov    DWORD PTR [esp],0xc0800000
100e8192:	e8 19 10 01 00       	call   0x100f91b0
100e8197:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e819c:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e81a3:	10 
100e81a4:	0f 2f c1             	comiss xmm0,xmm1
100e81a7:	0f 82 c3 00 00 00    	jb     0x100e8270
100e81ad:	8d 45 98             	lea    eax,[ebp-0x68]
100e81b0:	50                   	push   eax
100e81b1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e81b4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e81ba:	8d 45 e8             	lea    eax,[ebp-0x18]
100e81bd:	6a 03                	push   0x3
100e81bf:	6a 00                	push   0x0
100e81c1:	50                   	push   eax
100e81c2:	8d 45 f4             	lea    eax,[ebp-0xc]
100e81c5:	50                   	push   eax
100e81c6:	e8 15 26 03 00       	call   0x1011a7e0
100e81cb:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e81d2:	10 
100e81d3:	83 c4 18             	add    esp,0x18
100e81d6:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e81da:	0f 86 50 02 00 00    	jbe    0x100e8430
100e81e0:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e81e3:	85 c0                	test   eax,eax
100e81e5:	75 0e                	jne    0x100e81f5
100e81e7:	50                   	push   eax
100e81e8:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e81ee:	83 c4 04             	add    esp,0x4
100e81f1:	85 c0                	test   eax,eax
100e81f3:	74 13                	je     0x100e8208
100e81f5:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e81f8:	85 c9                	test   ecx,ecx
100e81fa:	74 0c                	je     0x100e8208
100e81fc:	8b 01                	mov    eax,DWORD PTR [ecx]
100e81fe:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e8204:	85 c0                	test   eax,eax
100e8206:	74 4b                	je     0x100e8253
100e8208:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e820b:	8b cf                	mov    ecx,edi
100e820d:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e8213:	50                   	push   eax
100e8214:	8d 45 dc             	lea    eax,[ebp-0x24]
100e8217:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e821e:	50                   	push   eax
100e821f:	8d 45 d0             	lea    eax,[ebp-0x30]
100e8222:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e8229:	50                   	push   eax
100e822a:	8d 45 98             	lea    eax,[ebp-0x68]
100e822d:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e8234:	50                   	push   eax
100e8235:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8238:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e823f:	50                   	push   eax
100e8240:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e8247:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e824e:	e8 cd 75 ff ff       	call   0x100df820
100e8253:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e8258:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e825b:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e8262:	10 
100e8263:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e8268:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e826d:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e8270:	0f 2f c8             	comiss xmm1,xmm0
100e8273:	0f 86 b7 01 00 00    	jbe    0x100e8430
100e8279:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e827c:	85 c0                	test   eax,eax
100e827e:	75 12                	jne    0x100e8292
100e8280:	50                   	push   eax
100e8281:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e8287:	83 c4 04             	add    esp,0x4
100e828a:	85 c0                	test   eax,eax
100e828c:	0f 84 1e 01 00 00    	je     0x100e83b0
100e8292:	8b 58 7c             	mov    ebx,DWORD PTR [eax+0x7c]
100e8295:	85 db                	test   ebx,ebx
100e8297:	0f 84 13 01 00 00    	je     0x100e83b0
100e829d:	e8 ce 3d 03 00       	call   0x1011c070
100e82a2:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e82a8:	8d 45 98             	lea    eax,[ebp-0x68]
100e82ab:	68 00 10 00 04       	push   0x4001000
100e82b0:	50                   	push   eax
100e82b1:	83 ec 0c             	sub    esp,0xc
100e82b4:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e82b7:	8b cc                	mov    ecx,esp
100e82b9:	51                   	push   ecx
100e82ba:	89 01                	mov    DWORD PTR [ecx],eax
100e82bc:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e82bf:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e82c2:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e82c5:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e82c8:	8b cb                	mov    ecx,ebx
100e82ca:	f3 0f 10 05 40 68 22 	movss  xmm0,DWORD PTR ds:0x10226840
100e82d1:	10 
100e82d2:	8b 03                	mov    eax,DWORD PTR [ebx]
100e82d4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e82d9:	ff 77 04             	push   DWORD PTR [edi+0x4]
100e82dc:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e82df:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e82e2:	50                   	push   eax
100e82e3:	50                   	push   eax
100e82e4:	e8 07 36 03 00       	call   0x1011b8f0
100e82e9:	8b 03                	mov    eax,DWORD PTR [ebx]
100e82eb:	83 c4 08             	add    esp,0x8
100e82ee:	8b cb                	mov    ecx,ebx
100e82f0:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e82f3:	85 c0                	test   eax,eax
100e82f5:	0f 84 b5 00 00 00    	je     0x100e83b0
100e82fb:	8b 03                	mov    eax,DWORD PTR [ebx]
100e82fd:	8b cb                	mov    ecx,ebx
100e82ff:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e8302:	83 f8 01             	cmp    eax,0x1
100e8305:	0f 84 a5 00 00 00    	je     0x100e83b0
100e830b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e830e:	83 ec 10             	sub    esp,0x10
100e8311:	83 c0 08             	add    eax,0x8
100e8314:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e831b:	40 
100e831c:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e8323:	3d 
100e8324:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e832b:	3e 
100e832c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8333:	50                   	push   eax
100e8334:	e8 a7 1a 03 00       	call   0x10119de0
100e8339:	6a 01                	push   0x1
100e833b:	6a 00                	push   0x0
100e833d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e8343:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100e8346:	83 c4 1c             	add    esp,0x1c
100e8349:	83 f8 01             	cmp    eax,0x1
100e834c:	b9 84 ba 1b 10       	mov    ecx,0x101bba84
100e8351:	ba 54 ba 1b 10       	mov    edx,0x101bba54
100e8356:	0f 45 d1             	cmovne edx,ecx
100e8359:	6a 64                	push   0x64
100e835b:	6a 00                	push   0x0
100e835d:	83 ec 08             	sub    esp,0x8
100e8360:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8367:	3f 
100e8368:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e836f:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
100e8375:	52                   	push   edx
100e8376:	6a 01                	push   0x1
100e8378:	50                   	push   eax
100e8379:	e8 72 46 01 00       	call   0x100fc9f0
100e837e:	8b 03                	mov    eax,DWORD PTR [ebx]
100e8380:	83 c4 1c             	add    esp,0x1c
100e8383:	8b cb                	mov    ecx,ebx
100e8385:	ff 50 70             	call   DWORD PTR [eax+0x70]
100e8388:	3d f7 00 00 00       	cmp    eax,0xf7
100e838d:	0f 85 9d 00 00 00    	jne    0x100e8430
100e8393:	8b 87 08 1f 00 00    	mov    eax,DWORD PTR [edi+0x1f08]
100e8399:	83 f8 0a             	cmp    eax,0xa
100e839c:	0f 8d 8e 00 00 00    	jge    0x100e8430
100e83a2:	40                   	inc    eax
100e83a3:	89 87 08 1f 00 00    	mov    DWORD PTR [edi+0x1f08],eax
100e83a9:	5f                   	pop    edi
100e83aa:	5e                   	pop    esi
100e83ab:	5b                   	pop    ebx
100e83ac:	8b e5                	mov    esp,ebp
100e83ae:	5d                   	pop    ebp
100e83af:	c3                   	ret
100e83b0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e83b3:	83 ec 10             	sub    esp,0x10
100e83b6:	83 c0 08             	add    eax,0x8
100e83b9:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e83c0:	40 
100e83c1:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e83c8:	3e 
100e83c9:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e83d0:	3e 
100e83d1:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e83d8:	50                   	push   eax
100e83d9:	e8 02 1a 03 00       	call   0x10119de0
100e83de:	8d 45 98             	lea    eax,[ebp-0x68]
100e83e1:	6a 05                	push   0x5
100e83e3:	50                   	push   eax
100e83e4:	e8 d7 3c 03 00       	call   0x1011c0c0
100e83e9:	6a 01                	push   0x1
100e83eb:	6a 00                	push   0x0
100e83ed:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e83f3:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100e83f6:	83 c4 24             	add    esp,0x24
100e83f9:	6a 64                	push   0x64
100e83fb:	6a 00                	push   0x0
100e83fd:	83 ec 08             	sub    esp,0x8
100e8400:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8407:	3f 
100e8408:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e840f:	83 f8 01             	cmp    eax,0x1
100e8412:	75 07                	jne    0x100e841b
100e8414:	68 08 ed 1a 10       	push   0x101aed08
100e8419:	eb 05                	jmp    0x100e8420
100e841b:	68 38 ed 1a 10       	push   0x101aed38
100e8420:	6a 01                	push   0x1
100e8422:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e8428:	e8 c3 45 01 00       	call   0x100fc9f0
100e842d:	83 c4 1c             	add    esp,0x1c
100e8430:	5f                   	pop    edi
100e8431:	5e                   	pop    esi
100e8432:	5b                   	pop    ebx
100e8433:	8b e5                	mov    esp,ebp
100e8435:	5d                   	pop    ebp
100e8436:	c3                   	ret
