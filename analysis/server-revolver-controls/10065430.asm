
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065430 <.text+0x64430>:
10065430:	56                   	push   esi
10065431:	8b f1                	mov    esi,ecx
10065433:	8b 96 dc 01 00 00    	mov    edx,DWORD PTR [esi+0x1dc]
10065439:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006543f:	83 bc 90 40 25 00 00 	cmp    DWORD PTR [eax+edx*4+0x2540],0x0
10065446:	00 
10065447:	7f 67                	jg     0x100654b0
10065449:	8b 06                	mov    eax,DWORD PTR [esi]
1006544b:	6a 00                	push   0x0
1006544d:	6a 01                	push   0x1
1006544f:	6a 0a                	push   0xa
10065451:	66 c7 86 fc 01 00 00 	mov    WORD PTR [esi+0x1fc],0x0
10065458:	00 00 
1006545a:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10065461:	00 00 00 
10065464:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006546a:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065470:	6a 00                	push   0x0
10065472:	68 fc 72 1b 10       	push   0x101b72fc
10065477:	e8 c4 4d 08 00       	call   0x100ea240
1006547c:	8b 06                	mov    eax,DWORD PTR [esi]
1006547e:	51                   	push   ecx
1006547f:	8b ce                	mov    ecx,esi
10065481:	c7 46 78 60 57 06 10 	mov    DWORD PTR [esi+0x78],0x10065760
10065488:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1006548f:	ff 50 08             	call   DWORD PTR [eax+0x8]
10065492:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065497:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006549b:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100654a2:	10 
100654a3:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
100654a7:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
100654ae:	5e                   	pop    esi
100654af:	c3                   	ret
100654b0:	80 be fd 01 00 00 00 	cmp    BYTE PTR [esi+0x1fd],0x0
100654b7:	74 09                	je     0x100654c2
100654b9:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
100654c0:	7f 87                	jg     0x10065449
100654c2:	8b 8e e4 01 00 00    	mov    ecx,DWORD PTR [esi+0x1e4]
100654c8:	83 f9 05             	cmp    ecx,0x5
100654cb:	7d 27                	jge    0x100654f4
100654cd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100654d2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100654d6:	0f 5a c0             	cvtps2pd xmm0,xmm0
100654d9:	c6 86 fe 01 00 00 01 	mov    BYTE PTR [esi+0x1fe],0x1
100654e0:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
100654e7:	10 
100654e8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100654ec:	f3 0f 11 86 00 02 00 	movss  DWORD PTR [esi+0x200],xmm0
100654f3:	00 
100654f4:	83 f9 04             	cmp    ecx,0x4
100654f7:	77 78                	ja     0x10065571
100654f9:	ff 24 8d 40 56 06 10 	jmp    DWORD PTR [ecx*4+0x10065640]
10065500:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065503:	6a 00                	push   0x0
10065505:	6a 01                	push   0x1
10065507:	6a 05                	push   0x5
10065509:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
10065510:	00 00 00 
10065513:	eb 52                	jmp    0x10065567
10065515:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065518:	6a 00                	push   0x0
1006551a:	6a 01                	push   0x1
1006551c:	6a 06                	push   0x6
1006551e:	c7 80 14 01 00 00 02 	mov    DWORD PTR [eax+0x114],0x2
10065525:	00 00 00 
10065528:	eb 3d                	jmp    0x10065567
1006552a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006552d:	6a 00                	push   0x0
1006552f:	6a 01                	push   0x1
10065531:	6a 07                	push   0x7
10065533:	c7 80 14 01 00 00 03 	mov    DWORD PTR [eax+0x114],0x3
1006553a:	00 00 00 
1006553d:	eb 28                	jmp    0x10065567
1006553f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065542:	6a 00                	push   0x0
10065544:	6a 01                	push   0x1
10065546:	6a 08                	push   0x8
10065548:	c7 80 14 01 00 00 04 	mov    DWORD PTR [eax+0x114],0x4
1006554f:	00 00 00 
10065552:	eb 13                	jmp    0x10065567
10065554:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065557:	6a 00                	push   0x0
10065559:	6a 01                	push   0x1
1006555b:	6a 09                	push   0x9
1006555d:	c7 80 14 01 00 00 05 	mov    DWORD PTR [eax+0x114],0x5
10065564:	00 00 00 
10065567:	8b 06                	mov    eax,DWORD PTR [esi]
10065569:	8b ce                	mov    ecx,esi
1006556b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10065571:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065577:	6a 00                	push   0x0
10065579:	68 10 73 1b 10       	push   0x101b7310
1006557e:	e8 bd 4c 08 00       	call   0x100ea240
10065583:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065588:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006558c:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10065593:	10 
10065594:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006559a:	f3 0f 11 80 f4 04 00 	movss  DWORD PTR [eax+0x4f4],xmm0
100655a1:	00 
100655a2:	83 be e4 01 00 00 05 	cmp    DWORD PTR [esi+0x1e4],0x5
100655a9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100655ae:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100655b2:	8b 06                	mov    eax,DWORD PTR [esi]
100655b4:	0f 5a c0             	cvtps2pd xmm0,xmm0
100655b7:	f2 0f 58 05 b0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b0
100655be:	10 
100655bf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100655c3:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
100655c7:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
100655ce:	7c 5f                	jl     0x1006562f
100655d0:	6a 00                	push   0x0
100655d2:	6a 01                	push   0x1
100655d4:	6a 0a                	push   0xa
100655d6:	8b ce                	mov    ecx,esi
100655d8:	66 c7 86 fc 01 00 00 	mov    WORD PTR [esi+0x1fc],0x0
100655df:	00 00 
100655e1:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100655e8:	00 00 00 
100655eb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100655f1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100655f7:	6a 00                	push   0x0
100655f9:	68 fc 72 1b 10       	push   0x101b72fc
100655fe:	e8 3d 4c 08 00       	call   0x100ea240
10065603:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1006560a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006560f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10065613:	0f 5a c0             	cvtps2pd xmm0,xmm0
10065616:	f2 0f 58 05 b0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b0
1006561d:	10 
1006561e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10065622:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
10065626:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
1006562d:	5e                   	pop    esi
1006562e:	c3                   	ret
1006562f:	51                   	push   ecx
10065630:	8b ce                	mov    ecx,esi
10065632:	c7 04 24 e1 7a 54 3f 	mov    DWORD PTR [esp],0x3f547ae1
10065639:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006563c:	5e                   	pop    esi
1006563d:	c3                   	ret
