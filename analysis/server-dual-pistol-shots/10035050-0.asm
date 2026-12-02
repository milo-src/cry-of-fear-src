
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10035050 <.text+0x34050>:
10035050:	55                   	push   ebp
10035051:	8b ec                	mov    ebp,esp
10035053:	83 ec 34             	sub    esp,0x34
10035056:	53                   	push   ebx
10035057:	56                   	push   esi
10035058:	8b f1                	mov    esi,ecx
1003505a:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10035061:	0f 85 89 07 00 00    	jne    0x100357f0
10035067:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
1003506e:	0f 85 7c 07 00 00    	jne    0x100357f0
10035074:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003507a:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1003507d:	8b 82 a8 01 00 00    	mov    eax,DWORD PTR [edx+0x1a8]
10035083:	a9 00 00 04 00       	test   eax,0x40000
10035088:	0f 85 62 07 00 00    	jne    0x100357f0
1003508e:	a9 00 02 00 00       	test   eax,0x200
10035093:	0f 84 57 07 00 00    	je     0x100357f0
10035099:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
1003509c:	8b 81 b0 22 00 00    	mov    eax,DWORD PTR [ecx+0x22b0]
100350a2:	84 db                	test   bl,bl
100350a4:	74 6e                	je     0x10035114
100350a6:	a8 01                	test   al,0x1
100350a8:	0f 84 42 07 00 00    	je     0x100357f0
100350ae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100350b3:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100350ba:	00 
100350bb:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100350bf:	0f 2f c1             	comiss xmm0,xmm1
100350c2:	0f 87 28 07 00 00    	ja     0x100357f0
100350c8:	83 b9 dc 05 00 00 00 	cmp    DWORD PTR [ecx+0x5dc],0x0
100350cf:	0f 8f ac 00 00 00    	jg     0x10035181
100350d5:	0f 2f 0d ac 19 21 10 	comiss xmm1,DWORD PTR ds:0x102119ac
100350dc:	0f 86 0e 07 00 00    	jbe    0x100357f0
100350e2:	8b 06                	mov    eax,DWORD PTR [esi]
100350e4:	8b ce                	mov    ecx,esi
100350e6:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
100350ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100350f1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100350f5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100350f8:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100350ff:	10 
10035100:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10035104:	f3 0f 11 05 ac 19 21 	movss  DWORD PTR ds:0x102119ac,xmm0
1003510b:	10 
1003510c:	5e                   	pop    esi
1003510d:	5b                   	pop    ebx
1003510e:	8b e5                	mov    esp,ebp
10035110:	5d                   	pop    ebp
10035111:	c2 04 00             	ret    0x4
10035114:	a9 00 08 00 00       	test   eax,0x800
10035119:	0f 84 d1 06 00 00    	je     0x100357f0
1003511f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035124:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003512b:	00 
1003512c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10035130:	0f 2f c1             	comiss xmm0,xmm1
10035133:	0f 87 b7 06 00 00    	ja     0x100357f0
10035139:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
10035140:	7f 3f                	jg     0x10035181
10035142:	0f 2f 8e b0 01 00 00 	comiss xmm1,DWORD PTR [esi+0x1b0]
10035149:	0f 86 a1 06 00 00    	jbe    0x100357f0
1003514f:	8b 06                	mov    eax,DWORD PTR [esi]
10035151:	8b ce                	mov    ecx,esi
10035153:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10035159:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003515e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035162:	0f 5a c0             	cvtps2pd xmm0,xmm0
10035165:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
1003516c:	10 
1003516d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10035171:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10035178:	00 
10035179:	5e                   	pop    esi
1003517a:	5b                   	pop    ebx
1003517b:	8b e5                	mov    esp,ebp
1003517d:	5d                   	pop    ebp
1003517e:	c2 04 00             	ret    0x4
10035181:	83 ba c4 01 00 00 03 	cmp    DWORD PTR [edx+0x1c4],0x3
10035188:	74 b8                	je     0x10035142
1003518a:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
10035191:	10 
10035192:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10035197:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
1003519c:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
100351a1:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
100351a6:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
100351ab:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
100351b0:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
100351b5:	f3 0f 59 c8          	mulss  xmm1,xmm0
100351b9:	f3 0f 59 f8          	mulss  xmm7,xmm0
100351bd:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
100351c2:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
100351c7:	f3 0f 59 c8          	mulss  xmm1,xmm0
100351cb:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
100351d2:	10 
100351d3:	f3 0f 59 d8          	mulss  xmm3,xmm0
100351d7:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
100351dc:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
100351e1:	f3 0f 59 d0          	mulss  xmm2,xmm0
100351e5:	f3 0f 59 c8          	mulss  xmm1,xmm0
100351e9:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
100351f0:	10 
100351f1:	f3 0f 59 f0          	mulss  xmm6,xmm0
100351f5:	f3 0f 59 e8          	mulss  xmm5,xmm0
100351f9:	f3 0f 59 e0          	mulss  xmm4,xmm0
100351fd:	f3 0f 58 f3          	addss  xmm6,xmm3
10035201:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
10035208:	10 
10035209:	f3 0f 58 e9          	addss  xmm5,xmm1
1003520d:	f3 0f 58 e2          	addss  xmm4,xmm2
10035211:	f3 0f 58 75 08       	addss  xmm6,DWORD PTR [ebp+0x8]
10035216:	f3 0f 58 ef          	addss  xmm5,xmm7
1003521a:	f3 0f 58 65 fc       	addss  xmm4,DWORD PTR [ebp-0x4]
1003521f:	84 db                	test   bl,bl
10035221:	0f 84 d4 00 00 00    	je     0x100352fb
10035227:	f3 0f 11 6d dc       	movss  DWORD PTR [ebp-0x24],xmm5
1003522c:	f3 0f 11 65 e0       	movss  DWORD PTR [ebp-0x20],xmm4
10035231:	f3 0f 11 75 d8       	movss  DWORD PTR [ebp-0x28],xmm6
10035236:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1003523b:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10035240:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10035245:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
1003524a:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
1003524f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10035253:	6a 01                	push   0x1
10035255:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
1003525b:	f3 0f 59 f0          	mulss  xmm6,xmm0
1003525f:	51                   	push   ecx
10035260:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10035265:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1003526a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003526d:	f3 0f 59 f8          	mulss  xmm7,xmm0
10035271:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10035278:	10 
10035279:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10035280:	00 
10035281:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10035288:	00 
10035289:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1003528e:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10035293:	f3 0f 59 d8          	mulss  xmm3,xmm0
10035297:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003529b:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003529f:	f3 0f 58 eb          	addss  xmm5,xmm3
100352a3:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
100352aa:	00 
100352ab:	f3 0f 58 e1          	addss  xmm4,xmm1
100352af:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
100352b4:	f3 0f 5c 6d 08       	subss  xmm5,DWORD PTR [ebp+0x8]
100352b9:	f3 0f 5c e6          	subss  xmm4,xmm6
100352bd:	f3 0f 58 c2          	addss  xmm0,xmm2
100352c1:	f3 0f 11 6d cc       	movss  DWORD PTR [ebp-0x34],xmm5
100352c6:	f3 0f 11 65 d0       	movss  DWORD PTR [ebp-0x30],xmm4
100352cb:	f3 0f 5c c7          	subss  xmm0,xmm7
100352cf:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
100352d4:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100352d9:	8d 45 d8             	lea    eax,[ebp-0x28]
100352dc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100352e1:	50                   	push   eax
100352e2:	8d 45 cc             	lea    eax,[ebp-0x34]
100352e5:	50                   	push   eax
100352e6:	e8 85 7c 0e 00       	call   0x1011cf70
100352eb:	f3 0f 10 0d e0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee0
100352f2:	10 
100352f3:	83 c4 14             	add    esp,0x14
100352f6:	e9 3e 01 00 00       	jmp    0x10035439
100352fb:	f3 0f 11 6d d0       	movss  DWORD PTR [ebp-0x30],xmm5
10035300:	f3 0f 11 65 d4       	movss  DWORD PTR [ebp-0x2c],xmm4
10035305:	f3 0f 11 75 cc       	movss  DWORD PTR [ebp-0x34],xmm6
1003530a:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1003530f:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10035314:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10035319:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
1003531e:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10035323:	f3 0f 59 c8          	mulss  xmm1,xmm0
10035327:	6a 01                	push   0x1
10035329:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
1003532f:	f3 0f 59 f0          	mulss  xmm6,xmm0
10035333:	51                   	push   ecx
10035334:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10035339:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1003533e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10035341:	f3 0f 59 f8          	mulss  xmm7,xmm0
10035345:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
1003534c:	10 
1003534d:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10035354:	00 
10035355:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
1003535c:	00 
1003535d:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10035362:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10035367:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003536b:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003536f:	f3 0f 59 d0          	mulss  xmm2,xmm0
10035373:	f3 0f 58 eb          	addss  xmm5,xmm3
10035377:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
1003537e:	00 
1003537f:	f3 0f 58 e1          	addss  xmm4,xmm1
10035383:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10035388:	f3 0f 58 6d 08       	addss  xmm5,DWORD PTR [ebp+0x8]
1003538d:	f3 0f 58 e6          	addss  xmm4,xmm6
10035391:	f3 0f 58 c2          	addss  xmm0,xmm2
10035395:	f3 0f 11 6d d8       	movss  DWORD PTR [ebp-0x28],xmm5
1003539a:	f3 0f 11 65 dc       	movss  DWORD PTR [ebp-0x24],xmm4
1003539f:	f3 0f 58 c7          	addss  xmm0,xmm7
100353a3:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
100353a8:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
100353ad:	8d 45 cc             	lea    eax,[ebp-0x34]
100353b0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100353b5:	50                   	push   eax
100353b6:	8d 45 d8             	lea    eax,[ebp-0x28]
100353b9:	50                   	push   eax
100353ba:	e8 b1 7b 0e 00       	call   0x1011cf70
100353bf:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100353c5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100353c8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100353ce:	6a 00                	push   0x0
100353d0:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100353d6:	6a 01                	push   0x1
100353d8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100353de:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100353e1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100353e7:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100353ed:	50                   	push   eax
100353ee:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100353f4:	68 e4 b5 1a 10       	push   0x101ab5e4
100353f9:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100353ff:	6a 01                	push   0x1
10035401:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10035407:	83 c4 34             	add    esp,0x34
1003540a:	8b ce                	mov    ecx,esi
1003540c:	6a 00                	push   0x0
1003540e:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10035414:	e8 e7 ca ff ff       	call   0x10031f00
10035419:	50                   	push   eax
1003541a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10035420:	6a 00                	push   0x0
10035422:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10035428:	83 c4 08             	add    esp,0x8
1003542b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10035431:	f3 0f 10 0d 70 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f70
10035438:	10 
10035439:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003543f:	83 ec 0c             	sub    esp,0xc
10035442:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x40800000
10035449:	40 
1003544a:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x40800000
10035451:	40 
10035452:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10035457:	e8 54 3d 0c 00       	call   0x100f91b0
1003545c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035462:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10035465:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
1003546c:	40 00 00 
1003546f:	74 12                	je     0x10035483
10035471:	f3 0f 10 05 24 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9724
10035478:	10 
10035479:	f3 0f 10 0d 70 e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae070
10035480:	10 
10035481:	eb 10                	jmp    0x10035493
10035483:	f3 0f 10 05 1c 5e 1a 	movss  xmm0,DWORD PTR ds:0x101a5e1c
1003548a:	10 
1003548b:	f3 0f 10 0d d4 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd4
10035492:	10 
10035493:	83 ec 10             	sub    esp,0x10
10035496:	83 c0 08             	add    eax,0x8
10035499:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100354a0:	40 
100354a1:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100354a8:	3e 
100354a9:	f3 0f 11 4c 24 04    	movss  DWORD PTR [esp+0x4],xmm1
100354af:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100354b4:	50                   	push   eax
100354b5:	e8 26 49 0e 00       	call   0x10119de0
100354ba:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100354c0:	83 c4 14             	add    esp,0x14
100354c3:	6a 05                	push   0x5
100354c5:	e8 86 d5 0b 00       	call   0x100f2a50
100354ca:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100354d0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100354d3:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
100354da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100354e0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100354e3:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
100354e8:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
100354ed:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
100354f2:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
100354f7:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
100354fc:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
10035501:	8d 45 cc             	lea    eax,[ebp-0x34]
10035504:	50                   	push   eax
10035505:	f3 0f 11 55 cc       	movss  DWORD PTR [ebp-0x34],xmm2
1003550a:	f3 0f 11 4d d0       	movss  DWORD PTR [ebp-0x30],xmm1
1003550f:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10035514:	e8 07 3e 0e 00       	call   0x10119320
10035519:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003551f:	8d 55 e4             	lea    edx,[ebp-0x1c]
10035522:	83 c4 04             	add    esp,0x4
10035525:	8b 01                	mov    eax,DWORD PTR [ecx]
10035527:	52                   	push   edx
10035528:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003552e:	51                   	push   ecx
1003552f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035535:	8d 45 f0             	lea    eax,[ebp-0x10]
10035538:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1003553f:	50                   	push   eax
10035540:	e8 5b a9 0a 00       	call   0x100dfea0
10035545:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003554b:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x41000000
10035552:	00 00 41 
10035555:	8b 88 88 22 00 00    	mov    ecx,DWORD PTR [eax+0x2288]
1003555b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003555e:	51                   	push   ecx
1003555f:	50                   	push   eax
10035560:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
10035566:	84 db                	test   bl,bl
10035568:	0f 84 9e 00 00 00    	je     0x1003560c
1003556e:	ff b6 10 02 00 00    	push   DWORD PTR [esi+0x210]
10035574:	6a 02                	push   0x2
10035576:	6a 03                	push   0x3
10035578:	83 ec 10             	sub    esp,0x10
1003557b:	8b cc                	mov    ecx,esp
1003557d:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10035584:	46 
10035585:	83 ec 0c             	sub    esp,0xc
10035588:	89 01                	mov    DWORD PTR [ecx],eax
1003558a:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
10035590:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10035593:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10035599:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1003559c:	8b c4                	mov    eax,esp
1003559e:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
100355a3:	83 ec 0c             	sub    esp,0xc
100355a6:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100355aa:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100355af:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100355b4:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100355b9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100355be:	8b c4                	mov    eax,esp
100355c0:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100355c5:	6a 01                	push   0x1
100355c7:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100355cb:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100355d0:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100355d5:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
100355da:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100355df:	8d 45 cc             	lea    eax,[ebp-0x34]
100355e2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100355e8:	50                   	push   eax
100355e9:	e8 b2 36 05 00       	call   0x10088ca0
100355ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100355f3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100355f7:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100355fe:	10 
100355ff:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10035606:	10 
10035607:	e9 99 00 00 00       	jmp    0x100356a5
1003560c:	ff b6 18 02 00 00    	push   DWORD PTR [esi+0x218]
10035612:	6a 02                	push   0x2
10035614:	6a 03                	push   0x3
10035616:	83 ec 10             	sub    esp,0x10
10035619:	8b cc                	mov    ecx,esp
1003561b:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10035622:	46 
10035623:	83 ec 0c             	sub    esp,0xc
10035626:	89 01                	mov    DWORD PTR [ecx],eax
10035628:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
1003562e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10035631:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10035637:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1003563a:	8b c4                	mov    eax,esp
1003563c:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10035641:	83 ec 0c             	sub    esp,0xc
10035644:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10035648:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1003564d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10035652:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10035657:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003565c:	8b c4                	mov    eax,esp
1003565e:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
10035663:	6a 01                	push   0x1
10035665:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10035669:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
1003566e:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10035673:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
10035678:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003567d:	8d 45 cc             	lea    eax,[ebp-0x34]
10035680:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035686:	50                   	push   eax
10035687:	e8 14 36 05 00       	call   0x10088ca0
1003568c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035691:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035695:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003569c:	10 
1003569d:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100356a4:	00 
100356a5:	51                   	push   ecx
100356a6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100356ac:	c7 04 24 00 00 00 41 	mov    DWORD PTR [esp],0x41000000
100356b3:	e8 48 3a 0c 00       	call   0x100f9100
100356b8:	6a 0a                	push   0xa
100356ba:	6a 00                	push   0x0
100356bc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100356c2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100356c8:	83 c4 08             	add    esp,0x8
100356cb:	8b 01                	mov    eax,DWORD PTR [ecx]
100356cd:	6a 01                	push   0x1
100356cf:	51                   	push   ecx
100356d0:	83 ec 0c             	sub    esp,0xc
100356d3:	54                   	push   esp
100356d4:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
100356da:	6a 01                	push   0x1
100356dc:	6a 00                	push   0x0
100356de:	68 ac de 1a 10       	push   0x101adeac
100356e3:	e8 58 13 0e 00       	call   0x10116a40
100356e8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100356ee:	83 c4 20             	add    esp,0x20
100356f1:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
100356f8:	00 00 00 
100356fb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035700:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035704:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003570a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003570d:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10035714:	10 
10035715:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10035719:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10035720:	00 
10035721:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035727:	8a 88 ea 21 00 00    	mov    cl,BYTE PTR [eax+0x21ea]
1003572d:	84 db                	test   bl,bl
1003572f:	74 75                	je     0x100357a6
10035731:	84 c9                	test   cl,cl
10035733:	75 06                	jne    0x1003573b
10035735:	ff 88 dc 05 00 00    	dec    DWORD PTR [eax+0x5dc]
1003573b:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10035741:	8b ce                	mov    ecx,esi
10035743:	e8 88 c6 ff ff       	call   0x10031dd0
10035748:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003574d:	8b ce                	mov    ecx,esi
1003574f:	d8 00                	fadd   DWORD PTR [eax]
10035751:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10035757:	e8 e4 0d 00 00       	call   0x10036540
1003575c:	6a 03                	push   0x3
1003575e:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10035764:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10035769:	e8 a2 37 00 00       	call   0x10038f10
1003576e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035774:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10035777:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003577d:	6a 00                	push   0x0
1003577f:	ff 35 14 66 22 10    	push   DWORD PTR ds:0x10226614
10035785:	6a 01                	push   0x1
10035787:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003578d:	6a 00                	push   0x0
1003578f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10035795:	83 c4 14             	add    esp,0x14
10035798:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003579e:	5e                   	pop    esi
1003579f:	5b                   	pop    ebx
100357a0:	8b e5                	mov    esp,ebp
100357a2:	5d                   	pop    ebp
100357a3:	c2 04 00             	ret    0x4
100357a6:	84 c9                	test   cl,cl
100357a8:	75 06                	jne    0x100357b0
100357aa:	ff 88 e0 05 00 00    	dec    DWORD PTR [eax+0x5e0]
100357b0:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
100357b6:	8b ce                	mov    ecx,esi
100357b8:	e8 13 c6 ff ff       	call   0x10031dd0
100357bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100357c2:	8b ce                	mov    ecx,esi
100357c4:	d8 00                	fadd   DWORD PTR [eax]
100357c6:	d9 9e d0 01 00 00    	fstp   DWORD PTR [esi+0x1d0]
100357cc:	e8 6f 0d 00 00       	call   0x10036540
100357d1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100357d7:	8b 06                	mov    eax,DWORD PTR [esi]
100357d9:	6a 00                	push   0x0
100357db:	6a 01                	push   0x1
100357dd:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
100357e4:	8b ce                	mov    ecx,esi
100357e6:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
100357ec:	6a 03                	push   0x3
100357ee:	ff d0                	call   eax
100357f0:	5e                   	pop    esi
100357f1:	5b                   	pop    ebx
100357f2:	8b e5                	mov    esp,ebp
100357f4:	5d                   	pop    ebp
100357f5:	c2 04 00             	ret    0x4
