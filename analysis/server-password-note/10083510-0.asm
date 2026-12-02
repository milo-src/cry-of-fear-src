
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083510 <.text+0x82510>:
10083510:	55                   	push   ebp
10083511:	8b ec                	mov    ebp,esp
10083513:	83 ec 18             	sub    esp,0x18
10083516:	56                   	push   esi
10083517:	8b f1                	mov    esi,ecx
10083519:	8b 06                	mov    eax,DWORD PTR [esi]
1008351b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1008351e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10083521:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
10083527:	85 d2                	test   edx,edx
10083529:	74 10                	je     0x1008353b
1008352b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10083530:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10083536:	03 c2                	add    eax,edx
10083538:	50                   	push   eax
10083539:	eb 05                	jmp    0x10083540
1008353b:	68 e0 e0 1b 10       	push   0x101be0e0
10083540:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10083546:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1008354c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008354f:	83 c4 08             	add    esp,0x8
10083552:	83 c0 08             	add    eax,0x8
10083555:	50                   	push   eax
10083556:	56                   	push   esi
10083557:	e8 84 6a 09 00       	call   0x10119fe0
1008355c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008355f:	c7 45 f4 00 00 c0 40 	mov    DWORD PTR [ebp-0xc],0x40c00000
10083566:	c7 45 f8 00 00 a0 40 	mov    DWORD PTR [ebp-0x8],0x40a00000
1008356d:	c7 45 fc 00 00 80 3f 	mov    DWORD PTR [ebp-0x4],0x3f800000
10083574:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
1008357b:	00 00 00 
1008357e:	8d 45 f4             	lea    eax,[ebp-0xc]
10083581:	50                   	push   eax
10083582:	8d 45 e8             	lea    eax,[ebp-0x18]
10083585:	c7 45 e8 00 00 c0 c0 	mov    DWORD PTR [ebp-0x18],0xc0c00000
1008358c:	50                   	push   eax
1008358d:	ff 76 04             	push   DWORD PTR [esi+0x4]
10083590:	c7 45 ec 00 00 a0 c0 	mov    DWORD PTR [ebp-0x14],0xc0a00000
10083597:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1008359e:	e8 8d 6a 09 00       	call   0x1011a030
100835a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100835a6:	c7 80 60 01 00 00 64 	mov    DWORD PTR [eax+0x160],0x64
100835ad:	00 00 00 
100835b0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100835b3:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100835b8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100835bf:	10 
100835c0:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100835c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100835c8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100835ce:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
100835d4:	83 c4 18             	add    esp,0x18
100835d7:	c7 86 80 00 00 00 20 	mov    DWORD PTR [esi+0x80],0x10083120
100835de:	31 08 10 
100835e1:	5e                   	pop    esi
100835e2:	8b e5                	mov    esp,ebp
100835e4:	5d                   	pop    ebp
100835e5:	c3                   	ret
