
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031020 <.text+0x30020>:
10031020:	56                   	push   esi
10031021:	8b f1                	mov    esi,ecx
10031023:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
1003102a:	fd ff ff 
1003102d:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10031034:	00 00 00 
10031037:	75 0a                	jne    0x10031043
10031039:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10031040:	00 00 00 
10031043:	33 c0                	xor    eax,eax
10031045:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
1003104c:	02 00 00 
1003104f:	6a 01                	push   0x1
10031051:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10031057:	0f 94 c0             	sete   al
1003105a:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
10031060:	f3 0f 2c 05 50 68 22 	cvttss2si eax,DWORD PTR ds:0x10226850
10031067:	10 
10031068:	89 86 10 02 00 00    	mov    DWORD PTR [esi+0x210],eax
1003106e:	f3 0f 2c 05 50 68 22 	cvttss2si eax,DWORD PTR ds:0x10226850
10031075:	10 
10031076:	89 86 18 02 00 00    	mov    DWORD PTR [esi+0x218],eax
1003107c:	e8 7f 0e 00 00       	call   0x10031f00
10031081:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10031087:	2b 81 98 00 00 00    	sub    eax,DWORD PTR [ecx+0x98]
1003108d:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10031092:	50                   	push   eax
10031093:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10031099:	e8 a2 7e 00 00       	call   0x10038f40
1003109e:	8b ce                	mov    ecx,esi
100310a0:	e8 1b 48 00 00       	call   0x100358c0
100310a5:	c7 05 d0 19 21 10 00 	mov    DWORD PTR ds:0x102119d0,0x0
100310ac:	00 00 00 
100310af:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
100310b5:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100310bc:	00 00 00 
100310bf:	a3 a4 19 21 10       	mov    ds:0x102119a4,eax
100310c4:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
100310ca:	48                   	dec    eax
100310cb:	83 f8 14             	cmp    eax,0x14
100310ce:	0f 87 c1 02 00 00    	ja     0x10031395
100310d4:	0f b6 80 74 17 03 10 	movzx  eax,BYTE PTR [eax+0x10031774]
100310db:	ff 24 85 4c 17 03 10 	jmp    DWORD PTR [eax*4+0x1003174c]
100310e2:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x3f800000
100310e9:	00 80 3f 
100310ec:	c7 05 ec 19 21 10 00 	mov    DWORD PTR ds:0x102119ec,0x0
100310f3:	00 00 00 
100310f6:	6a 01                	push   0x1
100310f8:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100310fe:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10031103:	e8 08 7e 00 00       	call   0x10038f10
10031108:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003110d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031111:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031114:	f2 0f 58 05 78 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e78
1003111b:	10 
1003111c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031120:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
10031127:	10 
10031128:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003112c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003112f:	f2 0f 58 05 78 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e78
10031136:	10 
10031137:	e9 4d 02 00 00       	jmp    0x10031389
1003113c:	c7 05 ec 19 21 10 0f 	mov    DWORD PTR ds:0x102119ec,0xf
10031143:	00 00 00 
10031146:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x41700000
1003114d:	00 70 41 
10031150:	6a 10                	push   0x10
10031152:	eb a4                	jmp    0x100310f8
10031154:	c7 05 ec 19 21 10 00 	mov    DWORD PTR ds:0x102119ec,0x0
1003115b:	00 00 00 
1003115e:	c7 05 f0 19 21 10 01 	mov    DWORD PTR ds:0x102119f0,0x1
10031165:	00 00 00 
10031168:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x40a00000
1003116f:	00 a0 40 
10031172:	c7 05 e4 19 21 10 00 	mov    DWORD PTR ds:0x102119e4,0x40a00000
10031179:	00 a0 40 
1003117c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031182:	8b 81 dc 05 00 00    	mov    eax,DWORD PTR [ecx+0x5dc]
10031188:	f7 d8                	neg    eax
1003118a:	1b c0                	sbb    eax,eax
1003118c:	83 c0 07             	add    eax,0x7
1003118f:	50                   	push   eax
10031190:	51                   	push   ecx
10031191:	e9 68 ff ff ff       	jmp    0x100310fe
10031196:	c7 05 f0 19 21 10 00 	mov    DWORD PTR ds:0x102119f0,0x0
1003119d:	00 00 00 
100311a0:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x40a00000
100311a7:	00 a0 40 
100311aa:	c7 05 e4 19 21 10 00 	mov    DWORD PTR ds:0x102119e4,0x40a00000
100311b1:	00 a0 40 
100311b4:	e9 33 ff ff ff       	jmp    0x100310ec
100311b9:	c7 05 ec 19 21 10 05 	mov    DWORD PTR ds:0x102119ec,0x5
100311c0:	00 00 00 
100311c3:	c7 05 e0 19 21 10 33 	mov    DWORD PTR ds:0x102119e0,0x40a33333
100311ca:	33 a3 40 
100311cd:	6a 06                	push   0x6
100311cf:	e9 24 ff ff ff       	jmp    0x100310f8
100311d4:	6a 00                	push   0x0
100311d6:	c7 05 ec 19 21 10 02 	mov    DWORD PTR ds:0x102119ec,0x2
100311dd:	00 00 00 
100311e0:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100311e5:	c7 05 f0 19 21 10 05 	mov    DWORD PTR ds:0x102119f0,0x5
100311ec:	00 00 00 
100311ef:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x40400000
100311f6:	00 40 40 
100311f9:	c7 05 e4 19 21 10 00 	mov    DWORD PTR ds:0x102119e4,0x40400000
10031200:	00 40 40 
10031203:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10031209:	e8 02 7d 00 00       	call   0x10038f10
1003120e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031213:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031217:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003121a:	f2 0f 58 05 b0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b0
10031221:	10 
10031222:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031226:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
1003122d:	10 
1003122e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031232:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031235:	f2 0f 58 05 b0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0b0
1003123c:	10 
1003123d:	e9 47 01 00 00       	jmp    0x10031389
10031242:	c7 05 ec 19 21 10 02 	mov    DWORD PTR ds:0x102119ec,0x2
10031249:	00 00 00 
1003124c:	c7 05 e0 19 21 10 00 	mov    DWORD PTR ds:0x102119e0,0x40a00000
10031253:	00 a0 40 
10031256:	6a 00                	push   0x0
10031258:	e9 9b fe ff ff       	jmp    0x100310f8
1003125d:	a1 d4 19 21 10       	mov    eax,ds:0x102119d4
10031262:	33 c9                	xor    ecx,ecx
10031264:	83 f8 01             	cmp    eax,0x1
10031267:	c7 05 ec 19 21 10 00 	mov    DWORD PTR ds:0x102119ec,0x0
1003126e:	00 00 00 
10031271:	c7 05 f0 19 21 10 05 	mov    DWORD PTR ds:0x102119f0,0x5
10031278:	00 00 00 
1003127b:	0f 4f c1             	cmovg  eax,ecx
1003127e:	c7 05 e0 19 21 10 b8 	mov    DWORD PTR ds:0x102119e0,0x40d51eb8
10031285:	1e d5 40 
10031288:	a3 d4 19 21 10       	mov    ds:0x102119d4,eax
1003128d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031293:	39 88 98 1e 00 00    	cmp    DWORD PTR [eax+0x1e98],ecx
10031299:	75 4e                	jne    0x100312e9
1003129b:	6a 02                	push   0x2
1003129d:	50                   	push   eax
1003129e:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100312a3:	e8 68 7c 00 00       	call   0x10038f10
100312a8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100312ad:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100312b1:	0f 5a c0             	cvtps2pd xmm0,xmm0
100312b4:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
100312bb:	10 
100312bc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100312c0:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
100312c7:	10 
100312c8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100312cc:	0f 5a c0             	cvtps2pd xmm0,xmm0
100312cf:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
100312d6:	10 
100312d7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100312db:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
100312e2:	10 
100312e3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100312e9:	83 b8 98 1e 00 00 01 	cmp    DWORD PTR [eax+0x1e98],0x1
100312f0:	0f 85 9f 00 00 00    	jne    0x10031395
100312f6:	6a 07                	push   0x7
100312f8:	50                   	push   eax
100312f9:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100312fe:	e8 0d 7c 00 00       	call   0x10038f10
10031303:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031308:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003130c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003130f:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10031316:	10 
10031317:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003131b:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
10031322:	10 
10031323:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031327:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003132a:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10031331:	10 
10031332:	eb 55                	jmp    0x10031389
10031334:	6a 01                	push   0x1
10031336:	c7 05 ec 19 21 10 00 	mov    DWORD PTR ds:0x102119ec,0x0
1003133d:	00 00 00 
10031340:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10031345:	c7 05 e0 19 21 10 9a 	mov    DWORD PTR ds:0x102119e0,0x3f99999a
1003134c:	99 99 3f 
1003134f:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10031355:	e8 b6 7b 00 00       	call   0x10038f10
1003135a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003135f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031363:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031366:	f2 0f 58 05 58 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e58
1003136d:	10 
1003136e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031372:	f3 0f 11 05 bc 19 21 	movss  DWORD PTR ds:0x102119bc,xmm0
10031379:	10 
1003137a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003137e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031381:	f2 0f 58 05 58 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e58
10031388:	10 
10031389:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003138d:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10031394:	10 
10031395:	6a 01                	push   0x1
10031397:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
1003139d:	8b ce                	mov    ecx,esi
1003139f:	e8 5c 0b 00 00       	call   0x10031f00
100313a4:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100313aa:	2b 81 98 00 00 00    	sub    eax,DWORD PTR [ecx+0x98]
100313b0:	8b 8e 00 02 00 00    	mov    ecx,DWORD PTR [esi+0x200]
100313b6:	89 86 08 02 00 00    	mov    DWORD PTR [esi+0x208],eax
100313bc:	8d 41 fe             	lea    eax,[ecx-0x2]
100313bf:	83 f8 13             	cmp    eax,0x13
100313c2:	0f 87 36 03 00 00    	ja     0x100316fe
100313c8:	0f b6 80 ac 17 03 10 	movzx  eax,BYTE PTR [eax+0x100317ac]
100313cf:	ff 24 85 8c 17 03 10 	jmp    DWORD PTR [eax*4+0x1003178c]
100313d6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100313dc:	57                   	push   edi
100313dd:	6a 0d                	push   0xd
100313df:	e8 2c ef 0a 00       	call   0x100e0310
100313e4:	8b f8                	mov    edi,eax
100313e6:	85 ff                	test   edi,edi
100313e8:	0f 84 b6 02 00 00    	je     0x100316a4
100313ee:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100313f1:	83 b9 48 02 00 00 01 	cmp    DWORD PTR [ecx+0x248],0x1
100313f8:	0f 85 a6 02 00 00    	jne    0x100316a4
100313fe:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031404:	85 c0                	test   eax,eax
10031406:	0f 84 6e 02 00 00    	je     0x1003167a
1003140c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003140f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031415:	6a 00                	push   0x0
10031417:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003141d:	6a 01                	push   0x1
1003141f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10031425:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10031428:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003142e:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10031434:	50                   	push   eax
10031435:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003143b:	68 98 af 1a 10       	push   0x101aaf98
10031440:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031446:	6a 01                	push   0x1
10031448:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003144e:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
10031454:	83 c4 20             	add    esp,0x20
10031457:	85 c9                	test   ecx,ecx
10031459:	74 10                	je     0x1003146b
1003145b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031460:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10031466:	03 c1                	add    eax,ecx
10031468:	50                   	push   eax
10031469:	eb 05                	jmp    0x10031470
1003146b:	68 cc dc 1a 10       	push   0x101adccc
10031470:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031476:	83 c4 04             	add    esp,0x4
10031479:	6a 00                	push   0x0
1003147b:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031481:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031487:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003148d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031490:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031496:	6a 00                	push   0x0
10031498:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003149e:	6a 01                	push   0x1
100314a0:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100314a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100314a9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100314af:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100314b5:	50                   	push   eax
100314b6:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100314bc:	68 ac af 1a 10       	push   0x101aafac
100314c1:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100314c7:	6a 01                	push   0x1
100314c9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100314cf:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
100314d5:	83 c4 24             	add    esp,0x24
100314d8:	85 c9                	test   ecx,ecx
100314da:	74 10                	je     0x100314ec
100314dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100314e1:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100314e7:	03 c1                	add    eax,ecx
100314e9:	50                   	push   eax
100314ea:	eb 05                	jmp    0x100314f1
100314ec:	68 cc dc 1a 10       	push   0x101adccc
100314f1:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100314f7:	83 c4 04             	add    esp,0x4
100314fa:	6a 00                	push   0x0
100314fc:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031502:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031508:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003150e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031511:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031517:	6a 00                	push   0x0
10031519:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003151f:	6a 01                	push   0x1
10031521:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10031527:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003152a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031530:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10031536:	50                   	push   eax
10031537:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003153d:	68 c4 af 1a 10       	push   0x101aafc4
10031542:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031548:	6a 01                	push   0x1
1003154a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10031550:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
10031556:	83 c4 24             	add    esp,0x24
10031559:	85 c9                	test   ecx,ecx
1003155b:	74 10                	je     0x1003156d
1003155d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031562:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10031568:	03 c1                	add    eax,ecx
1003156a:	50                   	push   eax
1003156b:	eb 05                	jmp    0x10031572
1003156d:	68 cc dc 1a 10       	push   0x101adccc
10031572:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031578:	83 c4 04             	add    esp,0x4
1003157b:	6a 00                	push   0x0
1003157d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031583:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031589:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003158f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031592:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031598:	6a 00                	push   0x0
1003159a:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100315a0:	6a 01                	push   0x1
100315a2:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100315a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100315ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100315b1:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100315b7:	50                   	push   eax
100315b8:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100315be:	68 dc af 1a 10       	push   0x101aafdc
100315c3:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100315c9:	6a 01                	push   0x1
100315cb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100315d1:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
100315d7:	83 c4 24             	add    esp,0x24
100315da:	85 c9                	test   ecx,ecx
100315dc:	74 10                	je     0x100315ee
100315de:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100315e3:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100315e9:	03 c1                	add    eax,ecx
100315eb:	50                   	push   eax
100315ec:	eb 05                	jmp    0x100315f3
100315ee:	68 cc dc 1a 10       	push   0x101adccc
100315f3:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100315f9:	83 c4 04             	add    esp,0x4
100315fc:	6a 02                	push   0x2
100315fe:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031604:	83 c4 04             	add    esp,0x4
10031607:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003160d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031613:	6a 64                	push   0x64
10031615:	6a 00                	push   0x0
10031617:	83 ec 08             	sub    esp,0x8
1003161a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003161d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10031624:	3f 
10031625:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003162c:	68 c8 8a 1a 10       	push   0x101a8ac8
10031631:	6a 01                	push   0x1
10031633:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031639:	e8 b2 b3 0c 00       	call   0x100fc9f0
1003163e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031643:	83 c4 1c             	add    esp,0x1c
10031646:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003164a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003164d:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
10031654:	10 
10031655:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031659:	f3 0f 11 87 fc 01 00 	movss  DWORD PTR [edi+0x1fc],xmm0
10031660:	00 
10031661:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031667:	8b 81 d0 05 00 00    	mov    eax,DWORD PTR [ecx+0x5d0]
1003166d:	a8 10                	test   al,0x10
1003166f:	75 09                	jne    0x1003167a
10031671:	83 c8 10             	or     eax,0x10
10031674:	89 81 d0 05 00 00    	mov    DWORD PTR [ecx+0x5d0],eax
1003167a:	6a 00                	push   0x0
1003167c:	6a 00                	push   0x0
1003167e:	68 d8 b5 1a 10       	push   0x101ab5d8
10031683:	6a 01                	push   0x1
10031685:	68 f4 9a 1a 10       	push   0x101a9af4
1003168a:	6a 00                	push   0x0
1003168c:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10031692:	8b ce                	mov    ecx,esi
10031694:	e8 67 08 00 00       	call   0x10031f00
10031699:	50                   	push   eax
1003169a:	8b ce                	mov    ecx,esi
1003169c:	e8 ff aa 0e 00       	call   0x1011c1a0
100316a1:	5f                   	pop    edi
100316a2:	5e                   	pop    esi
100316a3:	c3                   	ret
100316a4:	6a 00                	push   0x0
100316a6:	6a 00                	push   0x0
100316a8:	68 d8 b5 1a 10       	push   0x101ab5d8
100316ad:	6a 00                	push   0x0
100316af:	eb d4                	jmp    0x10031685
100316b1:	6a 00                	push   0x0
100316b3:	6a 00                	push   0x0
100316b5:	68 d8 b5 1a 10       	push   0x101ab5d8
100316ba:	6a 10                	push   0x10
100316bc:	68 f4 9a 1a 10       	push   0x101a9af4
100316c1:	6a 00                	push   0x0
100316c3:	51                   	push   ecx
100316c4:	8b ce                	mov    ecx,esi
100316c6:	e8 35 08 00 00       	call   0x10031f00
100316cb:	50                   	push   eax
100316cc:	8b ce                	mov    ecx,esi
100316ce:	e8 cd aa 0e 00       	call   0x1011c1a0
100316d3:	5e                   	pop    esi
100316d4:	c3                   	ret
100316d5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100316db:	6a 00                	push   0x0
100316dd:	6a 00                	push   0x0
100316df:	68 d8 b5 1a 10       	push   0x101ab5d8
100316e4:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100316eb:	74 48                	je     0x10031735
100316ed:	6a 06                	push   0x6
100316ef:	eb cb                	jmp    0x100316bc
100316f1:	6a 00                	push   0x0
100316f3:	6a 00                	push   0x0
100316f5:	68 d8 b5 1a 10       	push   0x101ab5d8
100316fa:	6a 01                	push   0x1
100316fc:	eb be                	jmp    0x100316bc
100316fe:	6a 00                	push   0x0
10031700:	6a 00                	push   0x0
10031702:	68 d8 b5 1a 10       	push   0x101ab5d8
10031707:	6a 06                	push   0x6
10031709:	eb b1                	jmp    0x100316bc
1003170b:	6a 00                	push   0x0
1003170d:	6a 00                	push   0x0
1003170f:	68 d8 b5 1a 10       	push   0x101ab5d8
10031714:	6a 00                	push   0x0
10031716:	eb a4                	jmp    0x100316bc
10031718:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003171e:	8b 80 98 1e 00 00    	mov    eax,DWORD PTR [eax+0x1e98]
10031724:	83 e8 00             	sub    eax,0x0
10031727:	74 10                	je     0x10031739
10031729:	83 e8 01             	sub    eax,0x1
1003172c:	75 d0                	jne    0x100316fe
1003172e:	50                   	push   eax
1003172f:	50                   	push   eax
10031730:	68 d8 b5 1a 10       	push   0x101ab5d8
10031735:	6a 07                	push   0x7
10031737:	eb 83                	jmp    0x100316bc
10031739:	6a 00                	push   0x0
1003173b:	6a 00                	push   0x0
1003173d:	68 d8 b5 1a 10       	push   0x101ab5d8
10031742:	6a 02                	push   0x2
10031744:	e9 73 ff ff ff       	jmp    0x100316bc
