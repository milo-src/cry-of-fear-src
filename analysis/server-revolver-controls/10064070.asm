
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10064070 <.text+0x63070>:
10064070:	55                   	push   ebp
10064071:	8b ec                	mov    ebp,esp
10064073:	51                   	push   ecx
10064074:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064079:	56                   	push   esi
1006407a:	8b f1                	mov    esi,ecx
1006407c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10064082:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10064088:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006408e:	50                   	push   eax
1006408f:	68 48 ec 1a 10       	push   0x101aec48
10064094:	e8 d7 be 07 00       	call   0x100dff70
10064099:	8d 50 01             	lea    edx,[eax+0x1]
1006409c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100640a0:	8a 08                	mov    cl,BYTE PTR [eax]
100640a2:	40                   	inc    eax
100640a3:	84 c9                	test   cl,cl
100640a5:	75 f9                	jne    0x100640a0
100640a7:	2b c2                	sub    eax,edx
100640a9:	74 31                	je     0x100640dc
100640ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100640b0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100640b6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100640bc:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100640c2:	50                   	push   eax
100640c3:	68 48 ec 1a 10       	push   0x101aec48
100640c8:	e8 a3 be 07 00       	call   0x100dff70
100640cd:	50                   	push   eax
100640ce:	e8 19 b5 10 00       	call   0x1016f5ec
100640d3:	d9 9e 7c 01 00 00    	fstp   DWORD PTR [esi+0x17c]
100640d9:	83 c4 04             	add    esp,0x4
100640dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100640e1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100640e7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100640ed:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100640f3:	50                   	push   eax
100640f4:	68 5c ec 1a 10       	push   0x101aec5c
100640f9:	e8 72 be 07 00       	call   0x100dff70
100640fe:	8d 50 01             	lea    edx,[eax+0x1]
10064101:	8a 08                	mov    cl,BYTE PTR [eax]
10064103:	40                   	inc    eax
10064104:	84 c9                	test   cl,cl
10064106:	75 f9                	jne    0x10064101
10064108:	2b c2                	sub    eax,edx
1006410a:	74 31                	je     0x1006413d
1006410c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064111:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10064117:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1006411d:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10064123:	50                   	push   eax
10064124:	68 5c ec 1a 10       	push   0x101aec5c
10064129:	e8 42 be 07 00       	call   0x100dff70
1006412e:	50                   	push   eax
1006412f:	e8 b8 b4 10 00       	call   0x1016f5ec
10064134:	d9 9e 80 01 00 00    	fstp   DWORD PTR [esi+0x180]
1006413a:	83 c4 04             	add    esp,0x4
1006413d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064142:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10064148:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1006414e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10064154:	50                   	push   eax
10064155:	68 6c ec 1a 10       	push   0x101aec6c
1006415a:	e8 11 be 07 00       	call   0x100dff70
1006415f:	8d 50 01             	lea    edx,[eax+0x1]
10064162:	8a 08                	mov    cl,BYTE PTR [eax]
10064164:	40                   	inc    eax
10064165:	84 c9                	test   cl,cl
10064167:	75 f9                	jne    0x10064162
10064169:	2b c2                	sub    eax,edx
1006416b:	74 31                	je     0x1006419e
1006416d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10064172:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10064178:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1006417e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10064184:	50                   	push   eax
10064185:	68 6c ec 1a 10       	push   0x101aec6c
1006418a:	e8 e1 bd 07 00       	call   0x100dff70
1006418f:	50                   	push   eax
10064190:	e8 57 b4 10 00       	call   0x1016f5ec
10064195:	d9 9e 84 01 00 00    	fstp   DWORD PTR [esi+0x184]
1006419b:	83 c4 04             	add    esp,0x4
1006419e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100641a3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100641a9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100641af:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100641b5:	50                   	push   eax
100641b6:	68 7c ec 1a 10       	push   0x101aec7c
100641bb:	e8 b0 bd 07 00       	call   0x100dff70
100641c0:	8d 50 01             	lea    edx,[eax+0x1]
100641c3:	8a 08                	mov    cl,BYTE PTR [eax]
100641c5:	40                   	inc    eax
100641c6:	84 c9                	test   cl,cl
100641c8:	75 f9                	jne    0x100641c3
100641ca:	2b c2                	sub    eax,edx
100641cc:	74 31                	je     0x100641ff
100641ce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100641d3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100641d9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100641df:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100641e5:	50                   	push   eax
100641e6:	68 7c ec 1a 10       	push   0x101aec7c
100641eb:	e8 80 bd 07 00       	call   0x100dff70
100641f0:	50                   	push   eax
100641f1:	e8 68 73 10 00       	call   0x1016b55e
100641f6:	83 c4 04             	add    esp,0x4
100641f9:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
100641ff:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10064205:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10064208:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006420e:	6a 00                	push   0x0
10064210:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
10064216:	6a 01                	push   0x1
10064218:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1006421e:	f3 0f 10 86 7c 01 00 	movss  xmm0,DWORD PTR [esi+0x17c]
10064225:	00 
10064226:	83 c4 0c             	add    esp,0xc
10064229:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006422e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10064234:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
1006423b:	00 
1006423c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10064241:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10064247:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
1006424e:	00 
1006424f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10064254:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1006425a:	ff b6 88 01 00 00    	push   DWORD PTR [esi+0x188]
10064260:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10064266:	6a 01                	push   0x1
10064268:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006426e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10064274:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006427a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006427d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10064283:	6a 00                	push   0x0
10064285:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1006428b:	6a 01                	push   0x1
1006428d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10064293:	83 c4 18             	add    esp,0x18
10064296:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1006429d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100642a3:	6a 00                	push   0x0
100642a5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100642ab:	6a 00                	push   0x0
100642ad:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100642b3:	83 c4 0c             	add    esp,0xc
100642b6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100642bc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100642c2:	8b ce                	mov    ecx,esi
100642c4:	66 0f 6e 86 88 01 00 	movd   xmm0,DWORD PTR [esi+0x188]
100642cb:	00 
100642cc:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100642cf:	6a 00                	push   0x0
100642d1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100642d4:	6a 01                	push   0x1
100642d6:	6a 0f                	push   0xf
100642d8:	f3 0f 11 80 74 02 00 	movss  DWORD PTR [eax+0x274],xmm0
100642df:	00 
100642e0:	8b 06                	mov    eax,DWORD PTR [esi]
100642e2:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100642e8:	c6 86 78 01 00 00 01 	mov    BYTE PTR [esi+0x178],0x1
100642ef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100642f4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100642f8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100642fb:	f2 0f 58 05 78 13 1a 	addsd  xmm0,QWORD PTR ds:0x101a1378
10064302:	10 
10064303:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10064307:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
1006430b:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
10064312:	5e                   	pop    esi
10064313:	8b e5                	mov    esp,ebp
10064315:	5d                   	pop    ebp
10064316:	c3                   	ret
