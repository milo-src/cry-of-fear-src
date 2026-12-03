
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10059110 <.text+0x58110>:
10059110:	55                   	push   ebp
10059111:	8b ec                	mov    ebp,esp
10059113:	6a ff                	push   0xffffffff
10059115:	68 67 48 13 10       	push   0x10134867
1005911a:	64 a1 00 00 00 00    	mov    eax,fs:0x0
10059120:	50                   	push   eax
10059121:	81 ec e0 05 00 00    	sub    esp,0x5e0
10059127:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1005912c:	33 c5                	xor    eax,ebp
1005912e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10059131:	53                   	push   ebx
10059132:	56                   	push   esi
10059133:	57                   	push   edi
10059134:	50                   	push   eax
10059135:	8d 45 f4             	lea    eax,[ebp-0xc]
10059138:	64 a3 00 00 00 00    	mov    fs:0x0,eax
1005913e:	a1 60 f3 1b 10       	mov    eax,ds:0x101bf360
10059143:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10059148:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
1005914f:	9f                   	lahf
10059150:	f6 c4 44             	test   ah,0x44
10059153:	0f 8b cc 02 00 00    	jnp    0x10059425
10059159:	b9 f8 e5 1b 10       	mov    ecx,0x101be5f8
1005915e:	e8 0d ab ff ff       	call   0x10053c70
10059163:	85 c0                	test   eax,eax
10059165:	0f 84 ba 02 00 00    	je     0x10059425
1005916b:	83 3d 68 bf 1c 10 00 	cmp    DWORD PTR ds:0x101cbf68,0x0
10059172:	0f 85 ad 02 00 00    	jne    0x10059425
10059178:	68 24 c3 14 10       	push   0x1014c324
1005917d:	c7 05 68 bf 1c 10 01 	mov    DWORD PTR ds:0x101cbf68,0x1
10059184:	00 00 00 
10059187:	e8 44 43 02 00       	call   0x1007d4d0
1005918c:	6a 00                	push   0x0
1005918e:	6a 05                	push   0x5
10059190:	68 38 c3 14 10       	push   0x1014c338
10059195:	ff 15 44 27 1b 10    	call   DWORD PTR ds:0x101b2744
1005919b:	8b c8                	mov    ecx,eax
1005919d:	83 c4 10             	add    esp,0x10
100591a0:	89 8d 18 fa ff ff    	mov    DWORD PTR [ebp-0x5e8],ecx
100591a6:	85 c9                	test   ecx,ecx
100591a8:	75 12                	jne    0x100591bc
100591aa:	68 54 c3 14 10       	push   0x1014c354
100591af:	e8 4c 42 02 00       	call   0x1007d400
100591b4:	83 c4 04             	add    esp,0x4
100591b7:	e9 69 02 00 00       	jmp    0x10059425
100591bc:	33 c0                	xor    eax,eax
100591be:	8b f1                	mov    esi,ecx
100591c0:	89 85 28 fa ff ff    	mov    DWORD PTR [ebp-0x5d8],eax
100591c6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
100591cd:	00 00 00 
100591d0:	89 b5 24 fa ff ff    	mov    DWORD PTR [ebp-0x5dc],esi
100591d6:	33 ff                	xor    edi,edi
100591d8:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
100591de:	50                   	push   eax
100591df:	56                   	push   esi
100591e0:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
100591e6:	8b f0                	mov    esi,eax
100591e8:	83 c4 08             	add    esp,0x8
100591eb:	85 f6                	test   esi,esi
100591ed:	0f 84 12 02 00 00    	je     0x10059405
100591f3:	80 bd f0 fe ff ff 7b 	cmp    BYTE PTR [ebp-0x110],0x7b
100591fa:	74 03                	je     0x100591ff
100591fc:	47                   	inc    edi
100591fd:	eb d9                	jmp    0x100591d8
100591ff:	33 db                	xor    ebx,ebx
10059201:	8d 85 34 fa ff ff    	lea    eax,[ebp-0x5cc]
10059207:	89 85 2c fa ff ff    	mov    DWORD PTR [ebp-0x5d4],eax
1005920d:	0f 1f 00             	nop    DWORD PTR [eax]
10059210:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
10059216:	50                   	push   eax
10059217:	56                   	push   esi
10059218:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1005921e:	8b f0                	mov    esi,eax
10059220:	83 c4 08             	add    esp,0x8
10059223:	89 b5 20 fa ff ff    	mov    DWORD PTR [ebp-0x5e0],esi
10059229:	85 f6                	test   esi,esi
1005922b:	0f 84 d4 01 00 00    	je     0x10059405
10059231:	80 bd f0 fe ff ff 7d 	cmp    BYTE PTR [ebp-0x110],0x7d
10059238:	0f 84 2b 01 00 00    	je     0x10059369
1005923e:	83 fb 40             	cmp    ebx,0x40
10059241:	7c 18                	jl     0x1005925b
10059243:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
10059249:	50                   	push   eax
1005924a:	6a 40                	push   0x40
1005924c:	68 84 c3 14 10       	push   0x1014c384
10059251:	e8 aa 41 02 00       	call   0x1007d400
10059256:	83 c4 0c             	add    esp,0xc
10059259:	eb b5                	jmp    0x10059210
1005925b:	8d 85 b0 fe ff ff    	lea    eax,[ebp-0x150]
10059261:	50                   	push   eax
10059262:	56                   	push   esi
10059263:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
10059269:	83 c4 08             	add    esp,0x8
1005926c:	85 c0                	test   eax,eax
1005926e:	0f 84 91 01 00 00    	je     0x10059405
10059274:	8d 8d 70 fe ff ff    	lea    ecx,[ebp-0x190]
1005927a:	51                   	push   ecx
1005927b:	50                   	push   eax
1005927c:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
10059282:	83 c4 08             	add    esp,0x8
10059285:	85 c0                	test   eax,eax
10059287:	0f 84 78 01 00 00    	je     0x10059405
1005928d:	8d 8d 30 fe ff ff    	lea    ecx,[ebp-0x1d0]
10059293:	51                   	push   ecx
10059294:	50                   	push   eax
10059295:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
1005929b:	8b f0                	mov    esi,eax
1005929d:	83 c4 08             	add    esp,0x8
100592a0:	85 f6                	test   esi,esi
100592a2:	0f 84 5d 01 00 00    	je     0x10059405
100592a8:	8d 8d f0 fe ff ff    	lea    ecx,[ebp-0x110]
100592ae:	8d 51 01             	lea    edx,[ecx+0x1]
100592b1:	8a 01                	mov    al,BYTE PTR [ecx]
100592b3:	41                   	inc    ecx
100592b4:	84 c0                	test   al,al
100592b6:	75 f9                	jne    0x100592b1
100592b8:	2b ca                	sub    ecx,edx
100592ba:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
100592c0:	50                   	push   eax
100592c1:	83 f9 10             	cmp    ecx,0x10
100592c4:	76 12                	jbe    0x100592d8
100592c6:	68 b8 c3 14 10       	push   0x1014c3b8
100592cb:	e8 30 41 02 00       	call   0x1007d400
100592d0:	83 c4 08             	add    esp,0x8
100592d3:	e9 38 ff ff ff       	jmp    0x10059210
100592d8:	e8 e3 fc ff ff       	call   0x10058fc0
100592dd:	83 c4 04             	add    esp,0x4
100592e0:	85 c0                	test   eax,eax
100592e2:	0f 84 28 ff ff ff    	je     0x10059210
100592e8:	8b 8d 2c fa ff ff    	mov    ecx,DWORD PTR [ebp-0x5d4]
100592ee:	89 41 fc             	mov    DWORD PTR [ecx-0x4],eax
100592f1:	8d 85 b0 fe ff ff    	lea    eax,[ebp-0x150]
100592f7:	50                   	push   eax
100592f8:	e8 53 e8 09 00       	call   0x100f7b50
100592fd:	dc 0d 00 c7 13 10    	fmul   QWORD PTR ds:0x1013c700
10059303:	8b 8d 2c fa ff ff    	mov    ecx,DWORD PTR [ebp-0x5d4]
10059309:	dd 9d 1c fa ff ff    	fstp   QWORD PTR [ebp-0x5e4]
1005930f:	f2 0f 2c 85 1c fa ff 	cvttsd2si eax,QWORD PTR [ebp-0x5e4]
10059316:	ff 
10059317:	89 01                	mov    DWORD PTR [ecx],eax
10059319:	8d 85 70 fe ff ff    	lea    eax,[ebp-0x190]
1005931f:	50                   	push   eax
10059320:	e8 2b e8 09 00       	call   0x100f7b50
10059325:	dc 0d 00 c7 13 10    	fmul   QWORD PTR ds:0x1013c700
1005932b:	8b 8d 2c fa ff ff    	mov    ecx,DWORD PTR [ebp-0x5d4]
10059331:	dd 9d 1c fa ff ff    	fstp   QWORD PTR [ebp-0x5e4]
10059337:	f2 0f 2c 85 1c fa ff 	cvttsd2si eax,QWORD PTR [ebp-0x5e4]
1005933e:	ff 
1005933f:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10059342:	8d 85 30 fe ff ff    	lea    eax,[ebp-0x1d0]
10059348:	50                   	push   eax
10059349:	e8 02 e8 09 00       	call   0x100f7b50
1005934e:	dc 0d e0 ee 13 10    	fmul   QWORD PTR ds:0x1013eee0
10059354:	83 c4 0c             	add    esp,0xc
10059357:	8b 85 2c fa ff ff    	mov    eax,DWORD PTR [ebp-0x5d4]
1005935d:	43                   	inc    ebx
1005935e:	d9 58 08             	fstp   DWORD PTR [eax+0x8]
10059361:	83 c0 10             	add    eax,0x10
10059364:	e9 9e fe ff ff       	jmp    0x10059207
10059369:	85 ff                	test   edi,edi
1005936b:	0f 8e 5f fe ff ff    	jle    0x100591d0
10059371:	8b b5 28 fa ff ff    	mov    esi,DWORD PTR [ebp-0x5d8]
10059377:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
1005937e:	00 00 
10059380:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
10059386:	50                   	push   eax
10059387:	ff b5 24 fa ff ff    	push   DWORD PTR [ebp-0x5dc]
1005938d:	ff 15 48 27 1b 10    	call   DWORD PTR ds:0x101b2748
10059393:	83 c4 08             	add    esp,0x8
10059396:	89 85 24 fa ff ff    	mov    DWORD PTR [ebp-0x5dc],eax
1005939c:	85 db                	test   ebx,ebx
1005939e:	75 16                	jne    0x100593b6
100593a0:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
100593a6:	50                   	push   eax
100593a7:	68 f0 c3 14 10       	push   0x1014c3f0
100593ac:	e8 4f 40 02 00       	call   0x1007d400
100593b1:	83 c4 08             	add    esp,0x8
100593b4:	eb 39                	jmp    0x100593ef
100593b6:	6a 1c                	push   0x1c
100593b8:	e8 0e b1 05 00       	call   0x100b44cb
100593bd:	83 c4 04             	add    esp,0x4
100593c0:	89 85 14 fa ff ff    	mov    DWORD PTR [ebp-0x5ec],eax
100593c6:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100593cd:	85 c0                	test   eax,eax
100593cf:	74 16                	je     0x100593e7
100593d1:	8d 8d 30 fa ff ff    	lea    ecx,[ebp-0x5d0]
100593d7:	51                   	push   ecx
100593d8:	53                   	push   ebx
100593d9:	8d 8d f0 fe ff ff    	lea    ecx,[ebp-0x110]
100593df:	51                   	push   ecx
100593e0:	8b c8                	mov    ecx,eax
100593e2:	e8 a9 e4 ff ff       	call   0x10057890
100593e7:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [ebp-0x4],0xffffffff
100593ee:	46                   	inc    esi
100593ef:	83 ef 01             	sub    edi,0x1
100593f2:	75 8c                	jne    0x10059380
100593f4:	89 b5 28 fa ff ff    	mov    DWORD PTR [ebp-0x5d8],esi
100593fa:	8b b5 20 fa ff ff    	mov    esi,DWORD PTR [ebp-0x5e0]
10059400:	e9 cb fd ff ff       	jmp    0x100591d0
10059405:	ff b5 18 fa ff ff    	push   DWORD PTR [ebp-0x5e8]
1005940b:	ff 15 4c 27 1b 10    	call   DWORD PTR ds:0x101b274c
10059411:	8b 85 28 fa ff ff    	mov    eax,DWORD PTR [ebp-0x5d8]
10059417:	50                   	push   eax
10059418:	68 14 c4 14 10       	push   0x1014c414
1005941d:	e8 de 3f 02 00       	call   0x1007d400
10059422:	83 c4 0c             	add    esp,0xc
10059425:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
10059428:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
1005942f:	59                   	pop    ecx
10059430:	5f                   	pop    edi
10059431:	5e                   	pop    esi
10059432:	5b                   	pop    ebx
10059433:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
10059436:	33 cd                	xor    ecx,ebp
10059438:	e8 83 ae 05 00       	call   0x100b42c0
1005943d:	8b e5                	mov    esp,ebp
1005943f:	5d                   	pop    ebp
10059440:	c3                   	ret
