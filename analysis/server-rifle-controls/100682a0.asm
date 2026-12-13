
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100682a0 <.text+0x672a0>:
100682a0:	55                   	push   ebp
100682a1:	8b ec                	mov    ebp,esp
100682a3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100682a8:	83 ec 0c             	sub    esp,0xc
100682ab:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100682af:	56                   	push   esi
100682b0:	8b f1                	mov    esi,ecx
100682b2:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100682b9:	00 
100682ba:	0f 2f c1             	comiss xmm0,xmm1
100682bd:	0f 87 c3 01 00 00    	ja     0x10068486
100682c3:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100682ca:	00 
100682cb:	0f 2f c1             	comiss xmm0,xmm1
100682ce:	0f 87 b2 01 00 00    	ja     0x10068486
100682d4:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
100682db:	00 
100682dc:	0f 2f c1             	comiss xmm0,xmm1
100682df:	0f 87 a1 01 00 00    	ja     0x10068486
100682e5:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100682ec:	0f 85 94 01 00 00    	jne    0x10068486
100682f2:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100682f9:	0f 85 87 01 00 00    	jne    0x10068486
100682ff:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
10068306:	8b 06                	mov    eax,DWORD PTR [esi]
10068308:	6a 00                	push   0x0
1006830a:	6a 01                	push   0x1
1006830c:	75 6a                	jne    0x10068378
1006830e:	6a 07                	push   0x7
10068310:	c6 86 06 01 00 00 01 	mov    BYTE PTR [esi+0x106],0x1
10068317:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006831d:	8b 06                	mov    eax,DWORD PTR [esi]
1006831f:	51                   	push   ecx
10068320:	8b ce                	mov    ecx,esi
10068322:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10068329:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006832c:	6a 05                	push   0x5
1006832e:	68 ff 00 00 00       	push   0xff
10068333:	83 ec 08             	sub    esp,0x8
10068336:	c7 46 78 20 85 06 10 	mov    DWORD PTR [esi+0x78],0x10068520
1006833d:	8d 45 f4             	lea    eax,[ebp-0xc]
10068340:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10068347:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1006834e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10068355:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1006835c:	3f 
1006835d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10068364:	50                   	push   eax
10068365:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006836b:	e8 90 18 0b 00       	call   0x10119c00
10068370:	83 c4 18             	add    esp,0x18
10068373:	e9 eb 00 00 00       	jmp    0x10068463
10068378:	6a 08                	push   0x8
1006837a:	c6 86 06 01 00 00 00 	mov    BYTE PTR [esi+0x106],0x0
10068381:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10068387:	8b ce                	mov    ecx,esi
10068389:	e8 d2 eb ff ff       	call   0x10066f60
1006838e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068394:	80 b8 bc 03 00 00 00 	cmp    BYTE PTR [eax+0x3bc],0x0
1006839b:	74 71                	je     0x1006840e
1006839d:	c6 80 bc 03 00 00 00 	mov    BYTE PTR [eax+0x3bc],0x0
100683a4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100683aa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100683ad:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100683b3:	6a 00                	push   0x0
100683b5:	ff 35 c4 66 22 10    	push   DWORD PTR ds:0x102266c4
100683bb:	6a 08                	push   0x8
100683bd:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100683c3:	6a 00                	push   0x0
100683c5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100683cb:	83 c4 14             	add    esp,0x14
100683ce:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100683d4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100683da:	6a 64                	push   0x64
100683dc:	6a 00                	push   0x0
100683de:	83 ec 08             	sub    esp,0x8
100683e1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100683e4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100683eb:	3f 
100683ec:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100683f3:	68 14 77 1b 10       	push   0x101b7714
100683f8:	6a 02                	push   0x2
100683fa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10068400:	e8 eb 45 09 00       	call   0x100fc9f0
10068405:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006840b:	83 c4 1c             	add    esp,0x1c
1006840e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068411:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10068417:	6a 00                	push   0x0
10068419:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1006841f:	6a 01                	push   0x1
10068421:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10068427:	83 c4 0c             	add    esp,0xc
1006842a:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
10068431:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10068437:	6a 00                	push   0x0
10068439:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006843f:	6a 00                	push   0x0
10068441:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10068447:	83 c4 0c             	add    esp,0xc
1006844a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10068450:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068456:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068459:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
10068460:	00 b4 42 
10068463:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10068468:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006846c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006846f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10068476:	10 
10068477:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006847b:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
1006847f:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
10068486:	5e                   	pop    esi
10068487:	8b e5                	mov    esp,ebp
10068489:	5d                   	pop    ebp
1006848a:	c3                   	ret
