
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083fc0 <.text+0x82fc0>:
10083fc0:	55                   	push   ebp
10083fc1:	8b ec                	mov    ebp,esp
10083fc3:	83 e4 f8             	and    esp,0xfffffff8
10083fc6:	83 ec 18             	sub    esp,0x18
10083fc9:	56                   	push   esi
10083fca:	8b f1                	mov    esi,ecx
10083fcc:	57                   	push   edi
10083fcd:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10083fd3:	83 f8 02             	cmp    eax,0x2
10083fd6:	75 19                	jne    0x10083ff1
10083fd8:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10083fdf:	0f 85 a3 00 00 00    	jne    0x10084088
10083fe5:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10083fec:	00 00 00 
10083fef:	eb 08                	jmp    0x10083ff9
10083ff1:	85 c0                	test   eax,eax
10083ff3:	0f 85 8f 00 00 00    	jne    0x10084088
10083ff9:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10084000:	0f 85 82 00 00 00    	jne    0x10084088
10084006:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008400b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008400f:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10084016:	76 70                	jbe    0x10084088
10084018:	0f 2f 86 d0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d0]
1008401f:	76 67                	jbe    0x10084088
10084021:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
10084028:	76 5e                	jbe    0x10084088
1008402a:	68 8c ec 1a 10       	push   0x101aec8c
1008402f:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10084035:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10084039:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
1008403f:	83 c4 04             	add    esp,0x4
10084042:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10084049:	9f                   	lahf
1008404a:	f6 c4 44             	test   ah,0x44
1008404d:	7a 39                	jp     0x10084088
1008404f:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10084056:	74 30                	je     0x10084088
10084058:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1008405e:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10084061:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
10084067:	0b 81 b4 22 00 00    	or     eax,DWORD PTR [ecx+0x22b4]
1008406d:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
10084073:	a8 40                	test   al,0x40
10084075:	75 11                	jne    0x10084088
10084077:	8b 06                	mov    eax,DWORD PTR [esi]
10084079:	8b ce                	mov    ecx,esi
1008407b:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10084082:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10084088:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
1008408f:	0f 84 87 00 00 00    	je     0x1008411c
10084095:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1008409b:	80 b9 e8 1e 00 00 00 	cmp    BYTE PTR [ecx+0x1ee8],0x0
100840a2:	75 78                	jne    0x1008411c
100840a4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100840a9:	f3 0f 10 81 e4 1e 00 	movss  xmm0,DWORD PTR [ecx+0x1ee4]
100840b0:	00 
100840b1:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100840b5:	0f 2f c1             	comiss xmm0,xmm1
100840b8:	77 62                	ja     0x1008411c
100840ba:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100840c1:	00 
100840c2:	0f 2f c1             	comiss xmm0,xmm1
100840c5:	77 55                	ja     0x1008411c
100840c7:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100840ce:	00 
100840cf:	0f 2f c1             	comiss xmm0,xmm1
100840d2:	77 48                	ja     0x1008411c
100840d4:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
100840db:	00 
100840dc:	0f 2f c1             	comiss xmm0,xmm1
100840df:	77 3b                	ja     0x1008411c
100840e1:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100840e8:	75 32                	jne    0x1008411c
100840ea:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100840f1:	75 29                	jne    0x1008411c
100840f3:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100840fa:	8b ce                	mov    ecx,esi
100840fc:	8b 06                	mov    eax,DWORD PTR [esi]
100840fe:	74 0f                	je     0x1008410f
10084100:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10084107:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1008410d:	eb 0d                	jmp    0x1008411c
1008410f:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
10084116:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1008411c:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
10084123:	0f 85 23 01 00 00    	jne    0x1008424c
10084129:	6a 00                	push   0x0
1008412b:	68 80 00 00 00       	push   0x80
10084130:	83 ec 08             	sub    esp,0x8
10084133:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
1008413a:	00 
1008413b:	8d 44 24 24          	lea    eax,[esp+0x24]
1008413f:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
10084146:	00 
10084147:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
1008414e:	00 
1008414f:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
10084156:	3f 
10084157:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1008415e:	50                   	push   eax
1008415f:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10084165:	e8 96 5a 09 00       	call   0x10119c00
1008416a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084170:	83 c4 18             	add    esp,0x18
10084173:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
1008417a:	08 00 00 
1008417d:	0f 84 b1 00 00 00    	je     0x10084234
10084183:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
10084189:	83 ec 08             	sub    esp,0x8
1008418c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
10084193:	40 
10084194:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1008419b:	6a 09                	push   0x9
1008419d:	6a 05                	push   0x5
1008419f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100841a5:	83 c4 04             	add    esp,0x4
100841a8:	66 0f 6e c0          	movd   xmm0,eax
100841ac:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100841af:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100841b4:	6a 09                	push   0x9
100841b6:	6a 05                	push   0x5
100841b8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100841be:	83 c4 04             	add    esp,0x4
100841c1:	66 0f 6e c0          	movd   xmm0,eax
100841c5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100841cb:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100841ce:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100841d1:	83 c0 08             	add    eax,0x8
100841d4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100841d9:	50                   	push   eax
100841da:	e8 01 5c 09 00       	call   0x10119de0
100841df:	6a 02                	push   0x2
100841e1:	6a 00                	push   0x0
100841e3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100841e9:	83 c4 1c             	add    esp,0x1c
100841ec:	83 f8 02             	cmp    eax,0x2
100841ef:	75 43                	jne    0x10084234
100841f1:	6a 0f                	push   0xf
100841f3:	6a 00                	push   0x0
100841f5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100841fb:	83 c4 08             	add    esp,0x8
100841fe:	83 c0 5a             	add    eax,0x5a
10084201:	50                   	push   eax
10084202:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084208:	6a 00                	push   0x0
1008420a:	83 ec 08             	sub    esp,0x8
1008420d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084210:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10084217:	3f 
10084218:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008421f:	68 30 8b 1a 10       	push   0x101a8b30
10084224:	6a 00                	push   0x0
10084226:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008422c:	e8 bf 87 07 00       	call   0x100fc9f0
10084231:	83 c4 1c             	add    esp,0x1c
10084234:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
1008423a:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
10084240:	7c 0a                	jl     0x1008424c
10084242:	8b 06                	mov    eax,DWORD PTR [esi]
10084244:	8b ce                	mov    ecx,esi
10084246:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
1008424c:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
10084253:	0f 85 bd 00 00 00    	jne    0x10084316
10084259:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1008425f:	85 c9                	test   ecx,ecx
10084261:	0f 84 85 00 00 00    	je     0x100842ec
10084267:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008426c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084270:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10084277:	76 73                	jbe    0x100842ec
10084279:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008427c:	6a 00                	push   0x0
1008427e:	6a 01                	push   0x1
10084280:	6a 0f                	push   0xf
10084282:	8b ce                	mov    ecx,esi
10084284:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1008428b:	10 
1008428c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084290:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10084297:	00 
10084298:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008429d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100842a1:	0f 5a c0             	cvtps2pd xmm0,xmm0
100842a4:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
100842ab:	10 
100842ac:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100842b0:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100842b7:	00 
100842b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100842bd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100842c1:	8b 06                	mov    eax,DWORD PTR [esi]
100842c3:	0f 5a c0             	cvtps2pd xmm0,xmm0
100842c6:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100842cd:	00 00 00 
100842d0:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100842d7:	10 
100842d8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100842dc:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100842e3:	00 
100842e4:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100842ea:	eb 2a                	jmp    0x10084316
100842ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100842f1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100842f5:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100842fc:	76 18                	jbe    0x10084316
100842fe:	85 c9                	test   ecx,ecx
10084300:	75 14                	jne    0x10084316
10084302:	8b 06                	mov    eax,DWORD PTR [esi]
10084304:	8b ce                	mov    ecx,esi
10084306:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
1008430d:	00 00 00 
10084310:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
10084316:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1008431c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008431f:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10084324:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10084329:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008432d:	f3 0f 59 c9          	mulss  xmm1,xmm1
10084331:	f3 0f 58 c1          	addss  xmm0,xmm1
10084335:	0f 57 c9             	xorps  xmm1,xmm1
10084338:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008433b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1008433f:	77 06                	ja     0x10084347
10084341:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10084345:	eb 05                	jmp    0x1008434c
10084347:	e8 44 7b 0e 00       	call   0x1016be90
1008434c:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10084353:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10084357:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1008435d:	0f 85 12 04 00 00    	jne    0x10084775
10084363:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1008436a:	0f 85 05 04 00 00    	jne    0x10084775
10084370:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10084377:	0f 84 f8 03 00 00    	je     0x10084775
1008437d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084382:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084386:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1008438d:	0f 86 e2 03 00 00    	jbe    0x10084775
10084393:	8b cf                	mov    ecx,edi
10084395:	e8 06 1a 07 00       	call   0x100f5da0
1008439a:	85 c0                	test   eax,eax
1008439c:	0f 84 b5 00 00 00    	je     0x10084457
100843a2:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100843a9:	0f 85 a8 00 00 00    	jne    0x10084457
100843af:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100843b4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100843b8:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
100843bf:	0f 86 92 00 00 00    	jbe    0x10084457
100843c5:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100843cc:	0f 85 01 01 00 00    	jne    0x100844d3
100843d2:	8b 06                	mov    eax,DWORD PTR [esi]
100843d4:	8b ce                	mov    ecx,esi
100843d6:	6a 00                	push   0x0
100843d8:	6a 01                	push   0x1
100843da:	6a 10                	push   0x10
100843dc:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
100843e3:	00 00 00 
100843e6:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100843ec:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100843f2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100843f5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100843fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100843fe:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084404:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1008440a:	83 c4 04             	add    esp,0x4
1008440d:	50                   	push   eax
1008440e:	e8 7d af f8 ff       	call   0x1000f390
10084413:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084418:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1008441c:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10084422:	0f 5a ca             	cvtps2pd xmm1,xmm2
10084425:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084429:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10084430:	10 
10084431:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084434:	f2 0f 58 c8          	addsd  xmm1,xmm0
10084438:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008443c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10084443:	00 
10084444:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084449:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1008444d:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10084454:	00 
10084455:	eb 79                	jmp    0x100844d0
10084457:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
1008445e:	75 73                	jne    0x100844d3
10084460:	8b 06                	mov    eax,DWORD PTR [esi]
10084462:	8b ce                	mov    ecx,esi
10084464:	6a 00                	push   0x0
10084466:	6a 01                	push   0x1
10084468:	6a 11                	push   0x11
1008446a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10084470:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084476:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084479:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1008447f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084482:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084488:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1008448e:	83 c4 04             	add    esp,0x4
10084491:	50                   	push   eax
10084492:	e8 f9 ae f8 ff       	call   0x1000f390
10084497:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008449c:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100844a0:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100844a6:	0f 28 c1             	movaps xmm0,xmm1
100844a9:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100844ad:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100844b4:	00 
100844b5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100844ba:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100844be:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100844c5:	00 00 00 
100844c8:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
100844cf:	00 
100844d0:	83 c4 08             	add    esp,0x8
100844d3:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100844d9:	0f 57 c0             	xorps  xmm0,xmm0
100844dc:	0f 2f c8             	comiss xmm1,xmm0
100844df:	0f 86 e4 00 00 00    	jbe    0x100845c9
100844e5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100844eb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100844ee:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100844f5:	00 04 00 
100844f8:	0f 84 cb 00 00 00    	je     0x100845c9
100844fe:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10084504:	83 f8 05             	cmp    eax,0x5
10084507:	0f 84 bc 00 00 00    	je     0x100845c9
1008450d:	83 f8 01             	cmp    eax,0x1
10084510:	0f 84 b3 00 00 00    	je     0x100845c9
10084516:	8b 06                	mov    eax,DWORD PTR [esi]
10084518:	8b ce                	mov    ecx,esi
1008451a:	6a 00                	push   0x0
1008451c:	6a 01                	push   0x1
1008451e:	6a 0d                	push   0xd
10084520:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10084527:	00 00 00 
1008452a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10084530:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084536:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084539:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1008453f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084542:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084548:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1008454e:	83 c4 04             	add    esp,0x4
10084551:	50                   	push   eax
10084552:	e8 39 ae f8 ff       	call   0x1000f390
10084557:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008455c:	83 c4 08             	add    esp,0x8
1008455f:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10084563:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
10084569:	0f 5a ca             	cvtps2pd xmm1,xmm2
1008456c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084570:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10084577:	10 
10084578:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008457b:	f2 0f 58 c8          	addsd  xmm1,xmm0
1008457f:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10084583:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10084589:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10084590:	00 
10084591:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10084598:	00 
10084599:	0f 28 c2             	movaps xmm0,xmm2
1008459c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100845a1:	f3 0f 59 15 d8 1d 1a 	mulss  xmm2,DWORD PTR ds:0x101a1dd8
100845a8:	10 
100845a9:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100845ad:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100845b4:	00 
100845b5:	0f 57 c0             	xorps  xmm0,xmm0
100845b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100845bd:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
100845c1:	f3 0f 11 96 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm2
100845c8:	00 
100845c9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100845cf:	8b f9                	mov    edi,ecx
100845d1:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100845d4:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
100845db:	00 04 00 
100845de:	0f 84 cf 00 00 00    	je     0x100846b3
100845e4:	0f 2f c8             	comiss xmm1,xmm0
100845e7:	0f 86 c6 00 00 00    	jbe    0x100846b3
100845ed:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100845f3:	83 f8 05             	cmp    eax,0x5
100845f6:	0f 84 b7 00 00 00    	je     0x100846b3
100845fc:	83 f8 01             	cmp    eax,0x1
100845ff:	0f 85 ae 00 00 00    	jne    0x100846b3
10084605:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008460a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008460e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10084615:	0f 86 98 00 00 00    	jbe    0x100846b3
1008461b:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10084620:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10084625:	f3 0f 59 c0          	mulss  xmm0,xmm0
10084629:	f3 0f 59 c9          	mulss  xmm1,xmm1
1008462d:	f3 0f 58 c1          	addss  xmm0,xmm1
10084631:	0f 57 c9             	xorps  xmm1,xmm1
10084634:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084637:	66 0f 2e c8          	ucomisd xmm1,xmm0
1008463b:	77 06                	ja     0x10084643
1008463d:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10084641:	eb 05                	jmp    0x10084648
10084643:	e8 48 78 0e 00       	call   0x1016be90
10084648:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1008464c:	0f 57 c9             	xorps  xmm1,xmm1
1008464f:	0f 2e c1             	ucomiss xmm0,xmm1
10084652:	9f                   	lahf
10084653:	f6 c4 44             	test   ah,0x44
10084656:	7b 5e                	jnp    0x100846b6
10084658:	8b 06                	mov    eax,DWORD PTR [esi]
1008465a:	8b ce                	mov    ecx,esi
1008465c:	6a 00                	push   0x0
1008465e:	6a 01                	push   0x1
10084660:	6a 0e                	push   0xe
10084662:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10084668:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1008466e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084671:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10084677:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008467a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084680:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10084686:	83 c4 04             	add    esp,0x4
10084689:	50                   	push   eax
1008468a:	e8 01 ad f8 ff       	call   0x1000f390
1008468f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084694:	83 c4 08             	add    esp,0x8
10084697:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1008469d:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100846a1:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100846a7:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100846ab:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100846b2:	00 
100846b3:	0f 57 c9             	xorps  xmm1,xmm1
100846b6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100846b9:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100846c0:	00 04 00 
100846c3:	74 0b                	je     0x100846d0
100846c5:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
100846ca:	0f 82 a5 00 00 00    	jb     0x10084775
100846d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100846d5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100846d9:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
100846e0:	0f 86 8f 00 00 00    	jbe    0x10084775
100846e6:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100846ec:	83 f8 05             	cmp    eax,0x5
100846ef:	0f 84 80 00 00 00    	je     0x10084775
100846f5:	83 f8 01             	cmp    eax,0x1
100846f8:	75 7b                	jne    0x10084775
100846fa:	8b 06                	mov    eax,DWORD PTR [esi]
100846fc:	8b ce                	mov    ecx,esi
100846fe:	6a 00                	push   0x0
10084700:	6a 01                	push   0x1
10084702:	6a 0f                	push   0xf
10084704:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1008470a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084710:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084713:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10084719:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008471c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084722:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10084728:	83 c4 04             	add    esp,0x4
1008472b:	50                   	push   eax
1008472c:	e8 5f ac f8 ff       	call   0x1000f390
10084731:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084736:	83 c4 08             	add    esp,0x8
10084739:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1008473d:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10084743:	0f 28 c1             	movaps xmm0,xmm1
10084746:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1008474a:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10084751:	00 
10084752:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10084759:	00 
1008475a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1008475f:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10084763:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1008476a:	00 00 00 
1008476d:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10084774:	00 
10084775:	8b ce                	mov    ecx,esi
10084777:	e8 e4 8d 09 00       	call   0x1011d560
1008477c:	5f                   	pop    edi
1008477d:	5e                   	pop    esi
1008477e:	8b e5                	mov    esp,ebp
10084780:	5d                   	pop    ebp
10084781:	c3                   	ret
