
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100662e0 <.text+0x652e0>:
100662e0:	55                   	push   ebp
100662e1:	8b ec                	mov    ebp,esp
100662e3:	83 ec 0c             	sub    esp,0xc
100662e6:	56                   	push   esi
100662e7:	8b f1                	mov    esi,ecx
100662e9:	6a 00                	push   0x0
100662eb:	6a 01                	push   0x1
100662ed:	6a 02                	push   0x2
100662ef:	8b 06                	mov    eax,DWORD PTR [esi]
100662f1:	c6 86 08 02 00 00 00 	mov    BYTE PTR [esi+0x208],0x0
100662f8:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100662fe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066303:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066307:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006630d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066310:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10066317:	10 
10066318:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006631c:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10066323:	00 
10066324:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006632b:	0f 84 83 00 00 00    	je     0x100663b4
10066331:	6a 00                	push   0x0
10066333:	68 ff 00 00 00       	push   0xff
10066338:	83 ec 08             	sub    esp,0x8
1006633b:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10066342:	8d 45 f4             	lea    eax,[ebp-0xc]
10066345:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1006634c:	00 00 00 
1006634f:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10066356:	00 00 00 
10066359:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10066360:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10066367:	00 
10066368:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1006636f:	50                   	push   eax
10066370:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10066376:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
1006637d:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
10066384:	e8 77 38 0b 00       	call   0x10119c00
10066389:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006638f:	83 c4 18             	add    esp,0x18
10066392:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10066395:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
1006639c:	00 
1006639d:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100663a4:	9f                   	lahf
100663a5:	f6 c4 44             	test   ah,0x44
100663a8:	7a 0a                	jp     0x100663b4
100663aa:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100663b1:	00 00 00 
100663b4:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
100663bb:	0f 84 e3 00 00 00    	je     0x100664a4
100663c1:	8b ce                	mov    ecx,esi
100663c3:	c6 86 06 01 00 00 00 	mov    BYTE PTR [esi+0x106],0x0
100663ca:	e8 91 0b 00 00       	call   0x10066f60
100663cf:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100663d5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100663d8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100663de:	6a 00                	push   0x0
100663e0:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
100663e6:	6a 01                	push   0x1
100663e8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100663ee:	83 c4 0c             	add    esp,0xc
100663f1:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
100663f8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100663fe:	6a 00                	push   0x0
10066400:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066406:	6a 00                	push   0x0
10066408:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006640e:	83 c4 0c             	add    esp,0xc
10066411:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10066417:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006641d:	80 b8 bc 03 00 00 00 	cmp    BYTE PTR [eax+0x3bc],0x0
10066424:	74 71                	je     0x10066497
10066426:	c6 80 bc 03 00 00 00 	mov    BYTE PTR [eax+0x3bc],0x0
1006642d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10066433:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066436:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006643c:	6a 00                	push   0x0
1006643e:	ff 35 c4 66 22 10    	push   DWORD PTR ds:0x102266c4
10066444:	6a 08                	push   0x8
10066446:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1006644c:	6a 00                	push   0x0
1006644e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066454:	83 c4 14             	add    esp,0x14
10066457:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1006645d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10066463:	6a 64                	push   0x64
10066465:	6a 00                	push   0x0
10066467:	83 ec 08             	sub    esp,0x8
1006646a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006646d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10066474:	3f 
10066475:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006647c:	68 14 77 1b 10       	push   0x101b7714
10066481:	6a 02                	push   0x2
10066483:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066489:	e8 62 65 09 00       	call   0x100fc9f0
1006648e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10066494:	83 c4 1c             	add    esp,0x1c
10066497:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006649a:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
100664a1:	00 b4 42 
100664a4:	5e                   	pop    esi
100664a5:	8b e5                	mov    esp,ebp
100664a7:	5d                   	pop    ebp
100664a8:	c3                   	ret
