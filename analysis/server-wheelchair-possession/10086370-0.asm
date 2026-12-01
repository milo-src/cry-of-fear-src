
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086370 <.text+0x85370>:
10086370:	55                   	push   ebp
10086371:	8b ec                	mov    ebp,esp
10086373:	83 ec 0c             	sub    esp,0xc
10086376:	56                   	push   esi
10086377:	8b f1                	mov    esi,ecx
10086379:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
1008637f:	85 c9                	test   ecx,ecx
10086381:	0f 84 31 02 00 00    	je     0x100865b8
10086387:	57                   	push   edi
10086388:	6a 01                	push   0x1
1008638a:	6a 01                	push   0x1
1008638c:	e8 ff 75 05 00       	call   0x100dd990
10086391:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086397:	6a 00                	push   0x0
10086399:	e8 02 a8 06 00       	call   0x100f0ba0
1008639e:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
100863a4:	6a 00                	push   0x0
100863a6:	e8 65 ca 06 00       	call   0x100f2e10
100863ab:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100863b1:	68 6c e9 1b 10       	push   0x101be96c
100863b6:	c7 80 dc 05 00 00 fe 	mov    DWORD PTR [eax+0x5dc],0xfffffffe
100863bd:	ff ff ff 
100863c0:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100863c6:	c7 80 e0 05 00 00 fe 	mov    DWORD PTR [eax+0x5e0],0xfffffffe
100863cd:	ff ff ff 
100863d0:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100863d6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100863d9:	68 84 e9 1b 10       	push   0x101be984
100863de:	d9 98 58 02 00 00    	fstp   DWORD PTR [eax+0x258]
100863e4:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100863ea:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100863ed:	68 a0 e9 1b 10       	push   0x101be9a0
100863f2:	d9 98 5c 02 00 00    	fstp   DWORD PTR [eax+0x25c]
100863f8:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100863fe:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086401:	68 c0 e9 1b 10       	push   0x101be9c0
10086406:	d9 98 60 02 00 00    	fstp   DWORD PTR [eax+0x260]
1008640c:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10086412:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086415:	68 dc e9 1b 10       	push   0x101be9dc
1008641a:	6a 00                	push   0x0
1008641c:	d9 98 64 02 00 00    	fstp   DWORD PTR [eax+0x264]
10086422:	c7 86 80 00 00 00 40 	mov    DWORD PTR [esi+0x80],0x10087640
10086429:	76 08 10 
1008642c:	e8 2f 20 09 00       	call   0x10118460
10086431:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086437:	8b f8                	mov    edi,eax
10086439:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1008643c:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10086442:	6a 00                	push   0x0
10086444:	ff 35 70 66 22 10    	push   DWORD PTR ds:0x10226670
1008644a:	6a 01                	push   0x1
1008644c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10086452:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086455:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008645b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10086461:	50                   	push   eax
10086462:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10086468:	6a 00                	push   0x0
1008646a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10086470:	83 c4 34             	add    esp,0x34
10086473:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10086479:	85 ff                	test   edi,edi
1008647b:	74 15                	je     0x10086492
1008647d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10086480:	83 c0 08             	add    eax,0x8
10086483:	50                   	push   eax
10086484:	ff b6 84 03 00 00    	push   DWORD PTR [esi+0x384]
1008648a:	e8 51 3b 09 00       	call   0x10119fe0
1008648f:	83 c4 08             	add    esp,0x8
10086492:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086498:	56                   	push   esi
10086499:	81 c1 90 03 00 00    	add    ecx,0x390
1008649f:	e8 9c 12 f9 ff       	call   0x10017740
100864a4:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100864aa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100864ad:	68 f4 e9 1b 10       	push   0x101be9f4
100864b2:	68 94 1d 1a 10       	push   0x101a1d94
100864b7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100864ba:	8b 80 64 01 00 00    	mov    eax,DWORD PTR [eax+0x164]
100864c0:	89 81 64 01 00 00    	mov    DWORD PTR [ecx+0x164],eax
100864c6:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100864cc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100864cf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100864d5:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
100864db:	83 c4 0c             	add    esp,0xc
100864de:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100864e5:	8d 45 f4             	lea    eax,[ebp-0xc]
100864e8:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100864ef:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100864f6:	6a 00                	push   0x0
100864f8:	68 ff 00 00 00       	push   0xff
100864fd:	83 ec 08             	sub    esp,0x8
10086500:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10086507:	00 
10086508:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008650f:	50                   	push   eax
10086510:	ff b6 84 03 00 00    	push   DWORD PTR [esi+0x384]
10086516:	e8 e5 36 09 00       	call   0x10119c00
1008651b:	83 c4 18             	add    esp,0x18
1008651e:	c7 05 80 64 22 10 01 	mov    DWORD PTR ds:0x10226480,0x1
10086525:	00 00 00 
10086528:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
1008652e:	6a 00                	push   0x0
10086530:	6a 00                	push   0x0
10086532:	c6 80 f8 1e 00 00 01 	mov    BYTE PTR [eax+0x1ef8],0x1
10086539:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
1008653f:	68 a0 b4 1a 10       	push   0x101ab4a0
10086544:	e8 37 a5 05 00       	call   0x100e0a80
10086549:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
1008654f:	6a 00                	push   0x0
10086551:	6a 00                	push   0x0
10086553:	68 a0 b4 1a 10       	push   0x101ab4a0
10086558:	e8 23 a5 05 00       	call   0x100e0a80
1008655d:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086563:	6a 00                	push   0x0
10086565:	6a 00                	push   0x0
10086567:	68 a0 b4 1a 10       	push   0x101ab4a0
1008656c:	e8 0f a5 05 00       	call   0x100e0a80
10086571:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086577:	6a 00                	push   0x0
10086579:	6a 00                	push   0x0
1008657b:	68 a0 b4 1a 10       	push   0x101ab4a0
10086580:	e8 fb a4 05 00       	call   0x100e0a80
10086585:	c7 05 80 64 22 10 00 	mov    DWORD PTR ds:0x10226480,0x0
1008658c:	00 00 00 
1008658f:	f3 0f 10 46 58       	movss  xmm0,DWORD PTR [esi+0x58]
10086594:	8b 06                	mov    eax,DWORD PTR [esi]
10086596:	0f 5a c0             	cvtps2pd xmm0,xmm0
10086599:	51                   	push   ecx
1008659a:	8b ce                	mov    ecx,esi
1008659c:	c7 46 78 60 11 00 10 	mov    DWORD PTR [esi+0x78],0x10001160
100865a3:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100865aa:	10 
100865ab:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100865af:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100865b4:	ff 50 10             	call   DWORD PTR [eax+0x10]
100865b7:	5f                   	pop    edi
100865b8:	5e                   	pop    esi
100865b9:	8b e5                	mov    esp,ebp
100865bb:	5d                   	pop    ebp
100865bc:	c3                   	ret
