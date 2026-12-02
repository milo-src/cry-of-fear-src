
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ab000 <.text+0xaa000>:
100ab000:	55                   	push   ebp
100ab001:	8b ec                	mov    ebp,esp
100ab003:	83 ec 58             	sub    esp,0x58
100ab006:	56                   	push   esi
100ab007:	8b f1                	mov    esi,ecx
100ab009:	57                   	push   edi
100ab00a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab00d:	c7 80 b8 00 00 00 00 	mov    DWORD PTR [eax+0xb8],0x0
100ab014:	00 00 00 
100ab017:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab01a:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100ab021:	00 00 00 
100ab024:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab027:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100ab02d:	85 c9                	test   ecx,ecx
100ab02f:	75 0a                	jne    0x100ab03b
100ab031:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
100ab036:	8b 78 10             	mov    edi,DWORD PTR [eax+0x10]
100ab039:	eb 28                	jmp    0x100ab063
100ab03b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ab040:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ab046:	03 c1                	add    eax,ecx
100ab048:	50                   	push   eax
100ab049:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100ab04c:	8d 45 e0             	lea    eax,[ebp-0x20]
100ab04f:	56                   	push   esi
100ab050:	50                   	push   eax
100ab051:	e8 ba d0 00 00       	call   0x100b8110
100ab056:	83 c4 10             	add    esp,0x10
100ab059:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100ab05d:	8b 78 08             	mov    edi,DWORD PTR [eax+0x8]
100ab060:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab063:	66 0f d6 45 ec       	movq   QWORD PTR [ebp-0x14],xmm0
100ab068:	8d 4d a8             	lea    ecx,[ebp-0x58]
100ab06b:	f3 0f 10 5d ec       	movss  xmm3,DWORD PTR [ebp-0x14]
100ab070:	f3 0f 10 55 f0       	movss  xmm2,DWORD PTR [ebp-0x10]
100ab075:	66 0f d6 45 f8       	movq   QWORD PTR [ebp-0x8],xmm0
100ab07a:	0f 57 c0             	xorps  xmm0,xmm0
100ab07d:	89 7d f4             	mov    DWORD PTR [ebp-0xc],edi
100ab080:	f3 0f 58 d8          	addss  xmm3,xmm0
100ab084:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
100ab089:	f3 0f 58 d0          	addss  xmm2,xmm0
100ab08d:	0f 28 c1             	movaps xmm0,xmm1
100ab090:	f3 0f 5c 05 28 97 1a 	subss  xmm0,DWORD PTR ds:0x101a9728
100ab097:	10 
100ab098:	f3 0f 58 0d d8 1e 1a 	addss  xmm1,DWORD PTR ds:0x101a1ed8
100ab09f:	10 
100ab0a0:	51                   	push   ecx
100ab0a1:	f3 0f 11 5d ec       	movss  DWORD PTR [ebp-0x14],xmm3
100ab0a6:	f3 0f 11 55 f0       	movss  DWORD PTR [ebp-0x10],xmm2
100ab0ab:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100ab0b0:	f3 0f 11 5d e0       	movss  DWORD PTR [ebp-0x20],xmm3
100ab0b5:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
100ab0ba:	f3 0f 11 4d e8       	movss  DWORD PTR [ebp-0x18],xmm1
100ab0bf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ab0c5:	8d 45 ec             	lea    eax,[ebp-0x14]
100ab0c8:	6a 01                	push   0x1
100ab0ca:	50                   	push   eax
100ab0cb:	8d 45 e0             	lea    eax,[ebp-0x20]
100ab0ce:	50                   	push   eax
100ab0cf:	e8 2c f7 06 00       	call   0x1011a800
100ab0d4:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
100ab0d9:	83 c4 14             	add    esp,0x14
100ab0dc:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100ab0e3:	9f                   	lahf
100ab0e4:	f6 c4 44             	test   ah,0x44
100ab0e7:	7b 74                	jnp    0x100ab15d
100ab0e9:	8b 86 68 03 00 00    	mov    eax,DWORD PTR [esi+0x368]
100ab0ef:	f3 0f 10 4d cc       	movss  xmm1,DWORD PTR [ebp-0x34]
100ab0f4:	83 e8 18             	sub    eax,0x18
100ab0f7:	f3 0f 10 55 d0       	movss  xmm2,DWORD PTR [ebp-0x30]
100ab0fc:	f3 0f 10 5d d4       	movss  xmm3,DWORD PTR [ebp-0x2c]
100ab101:	f3 0f 10 65 bc       	movss  xmm4,DWORD PTR [ebp-0x44]
100ab106:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ab109:	66 0f 6e c0          	movd   xmm0,eax
100ab10d:	83 c1 08             	add    ecx,0x8
100ab110:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ab113:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ab117:	f3 0f 59 d0          	mulss  xmm2,xmm0
100ab11b:	f3 0f 59 d8          	mulss  xmm3,xmm0
100ab11f:	f3 0f 10 05 24 ac 1c 	movss  xmm0,DWORD PTR ds:0x101cac24
100ab126:	10 
100ab127:	f3 0f 59 c8          	mulss  xmm1,xmm0
100ab12b:	f3 0f 59 d0          	mulss  xmm2,xmm0
100ab12f:	f3 0f 59 d8          	mulss  xmm3,xmm0
100ab133:	f3 0f 58 e1          	addss  xmm4,xmm1
100ab137:	f3 0f 10 4d c0       	movss  xmm1,DWORD PTR [ebp-0x40]
100ab13c:	f3 0f 10 45 c4       	movss  xmm0,DWORD PTR [ebp-0x3c]
100ab141:	f3 0f 58 ca          	addss  xmm1,xmm2
100ab145:	f3 0f 58 c3          	addss  xmm0,xmm3
100ab149:	0f 14 e1             	unpcklps xmm4,xmm1
100ab14c:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
100ab151:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
100ab154:	66 0f d6 21          	movq   QWORD PTR [ecx],xmm4
100ab158:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100ab15b:	eb 10                	jmp    0x100ab16d
100ab15d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab160:	f3 0f 7e 45 f8       	movq   xmm0,QWORD PTR [ebp-0x8]
100ab165:	66 0f d6 40 08       	movq   QWORD PTR [eax+0x8],xmm0
100ab16a:	89 78 10             	mov    DWORD PTR [eax+0x10],edi
100ab16d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab170:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
100ab177:	75 3e                	jne    0x100ab1b7
100ab179:	83 ec 08             	sub    esp,0x8
100ab17c:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100ab183:	3f 
100ab184:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ab18b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100ab191:	f3 0f 10 05 d8 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dd8
100ab198:	10 
100ab199:	8d 45 a8             	lea    eax,[ebp-0x58]
100ab19c:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100ab19f:	83 c4 08             	add    esp,0x8
100ab1a2:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
100ab1a6:	76 04                	jbe    0x100ab1ac
100ab1a8:	6a 0b                	push   0xb
100ab1aa:	eb 02                	jmp    0x100ab1ae
100ab1ac:	6a 0c                	push   0xc
100ab1ae:	50                   	push   eax
100ab1af:	e8 fc ce 06 00       	call   0x101180b0
100ab1b4:	83 c4 08             	add    esp,0x8
100ab1b7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab1ba:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
100ab1c1:	8d 50 08             	lea    edx,[eax+0x8]
100ab1c4:	0f 85 18 01 00 00    	jne    0x100ab2e2
100ab1ca:	8b 02                	mov    eax,DWORD PTR [edx]
100ab1cc:	83 ec 0c             	sub    esp,0xc
100ab1cf:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100ab1d6:	00 
100ab1d7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ab1de:	00 
100ab1df:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ab1e6:	56                   	push   esi
100ab1e7:	51                   	push   ecx
100ab1e8:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ab1ef:	6a 00                	push   0x0
100ab1f1:	83 ec 0c             	sub    esp,0xc
100ab1f4:	8b cc                	mov    ecx,esp
100ab1f6:	6a 01                	push   0x1
100ab1f8:	89 01                	mov    DWORD PTR [ecx],eax
100ab1fa:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100ab1fd:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100ab200:	8b 42 08             	mov    eax,DWORD PTR [edx+0x8]
100ab203:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100ab206:	b9 e8 ab 1c 10       	mov    ecx,0x101cabe8
100ab20b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ab210:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100ab216:	51                   	push   ecx
100ab217:	e8 44 8e fe ff       	call   0x10094060
100ab21c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100ab21f:	83 c4 20             	add    esp,0x20
100ab222:	8b 42 08             	mov    eax,DWORD PTR [edx+0x8]
100ab225:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100ab22c:	00 
100ab22d:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ab234:	00 
100ab235:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ab23c:	56                   	push   esi
100ab23d:	51                   	push   ecx
100ab23e:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ab245:	6a 00                	push   0x0
100ab247:	83 ec 0c             	sub    esp,0xc
100ab24a:	8b cc                	mov    ecx,esp
100ab24c:	6a 01                	push   0x1
100ab24e:	89 01                	mov    DWORD PTR [ecx],eax
100ab250:	8b 42 0c             	mov    eax,DWORD PTR [edx+0xc]
100ab253:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100ab256:	8b 42 10             	mov    eax,DWORD PTR [edx+0x10]
100ab259:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100ab25c:	b9 ac af 1a 10       	mov    ecx,0x101aafac
100ab261:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ab266:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100ab26c:	51                   	push   ecx
100ab26d:	e8 ee 8d fe ff       	call   0x10094060
100ab272:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab275:	6a 00                	push   0x0
100ab277:	83 c0 08             	add    eax,0x8
100ab27a:	50                   	push   eax
100ab27b:	ff 35 5c 65 22 10    	push   DWORD PTR ds:0x1022655c
100ab281:	6a 05                	push   0x5
100ab283:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ab289:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab28c:	83 c4 38             	add    esp,0x38
100ab28f:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100ab294:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab299:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab29f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab2a2:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100ab2a7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab2ac:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab2b2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab2b5:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100ab2ba:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab2bf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab2c5:	6a 19                	push   0x19
100ab2c7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab2cd:	6a 0f                	push   0xf
100ab2cf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab2d5:	6a 1e                	push   0x1e
100ab2d7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab2dd:	83 c4 10             	add    esp,0x10
100ab2e0:	eb 7a                	jmp    0x100ab35c
100ab2e2:	6a 00                	push   0x0
100ab2e4:	52                   	push   edx
100ab2e5:	6a 17                	push   0x17
100ab2e7:	6a 05                	push   0x5
100ab2e9:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ab2ef:	6a 03                	push   0x3
100ab2f1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab2f7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab2fa:	83 c4 10             	add    esp,0x10
100ab2fd:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100ab302:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab307:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab30d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab310:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100ab315:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab31a:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab320:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab323:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100ab328:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab32d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100ab333:	0f bf 05 10 1f 23 10 	movsx  eax,WORD PTR ds:0x10231f10
100ab33a:	50                   	push   eax
100ab33b:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100ab341:	6a 00                	push   0x0
100ab343:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab349:	6a 0f                	push   0xf
100ab34b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab351:	6a 00                	push   0x0
100ab353:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ab359:	83 c4 14             	add    esp,0x14
100ab35c:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ab362:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab365:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100ab36c:	75 1e                	jne    0x100ab38c
100ab36e:	66 0f 6e 86 68 03 00 	movd   xmm0,DWORD PTR [esi+0x368]
100ab375:	00 
100ab376:	6a 40                	push   0x40
100ab378:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ab37b:	6a 00                	push   0x0
100ab37d:	51                   	push   ecx
100ab37e:	8b ce                	mov    ecx,esi
100ab380:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ab385:	50                   	push   eax
100ab386:	50                   	push   eax
100ab387:	e8 54 f6 fd ff       	call   0x1008a9e0
100ab38c:	8b 06                	mov    eax,DWORD PTR [esi]
100ab38e:	51                   	push   ecx
100ab38f:	8b ce                	mov    ecx,esi
100ab391:	c7 46 78 60 ac 0a 10 	mov    DWORD PTR [esi+0x78],0x100aac60
100ab398:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
100ab39f:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ab3a2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab3a5:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
100ab3ac:	75 32                	jne    0x100ab3e0
100ab3ae:	6a 03                	push   0x3
100ab3b0:	6a 00                	push   0x0
100ab3b2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ab3b8:	8b f8                	mov    edi,eax
100ab3ba:	83 c4 08             	add    esp,0x8
100ab3bd:	85 ff                	test   edi,edi
100ab3bf:	7e 1f                	jle    0x100ab3e0
100ab3c1:	6a 00                	push   0x0
100ab3c3:	8d 45 cc             	lea    eax,[ebp-0x34]
100ab3c6:	50                   	push   eax
100ab3c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ab3ca:	83 c0 08             	add    eax,0x8
100ab3cd:	50                   	push   eax
100ab3ce:	68 00 ac 1c 10       	push   0x101cac00
100ab3d3:	e8 78 c5 f6 ff       	call   0x10017950
100ab3d8:	83 c4 10             	add    esp,0x10
100ab3db:	83 ef 01             	sub    edi,0x1
100ab3de:	75 e1                	jne    0x100ab3c1
100ab3e0:	5f                   	pop    edi
100ab3e1:	5e                   	pop    esi
100ab3e2:	8b e5                	mov    esp,ebp
100ab3e4:	5d                   	pop    ebp
100ab3e5:	c2 10 00             	ret    0x10
