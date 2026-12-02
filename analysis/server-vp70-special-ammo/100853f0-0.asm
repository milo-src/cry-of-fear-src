
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100853f0 <.text+0x843f0>:
100853f0:	55                   	push   ebp
100853f1:	8b ec                	mov    ebp,esp
100853f3:	83 ec 0c             	sub    esp,0xc
100853f6:	56                   	push   esi
100853f7:	8b f1                	mov    esi,ecx
100853f9:	51                   	push   ecx
100853fa:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
10085401:	8b 06                	mov    eax,DWORD PTR [esi]
10085403:	ff 50 08             	call   DWORD PTR [eax+0x8]
10085406:	8b 06                	mov    eax,DWORD PTR [esi]
10085408:	8b ce                	mov    ecx,esi
1008540a:	6a 00                	push   0x0
1008540c:	6a 01                	push   0x1
1008540e:	6a 16                	push   0x16
10085410:	c7 46 78 60 56 08 10 	mov    DWORD PTR [esi+0x78],0x10085660
10085417:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1008541d:	6a 0f                	push   0xf
1008541f:	6a 0a                	push   0xa
10085421:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10085428:	00 00 00 
1008542b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10085431:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
10085437:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1008543d:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
10085444:	44 
10085445:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1008544c:	83 ec 08             	sub    esp,0x8
1008544f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10085452:	83 c0 08             	add    eax,0x8
10085455:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1008545c:	42 
1008545d:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
10085464:	50                   	push   eax
10085465:	e8 76 49 09 00       	call   0x10119de0
1008546a:	83 c4 14             	add    esp,0x14
1008546d:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
10085474:	8d 45 f4             	lea    eax,[ebp-0xc]
10085477:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1008547e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10085485:	6a 00                	push   0x0
10085487:	6a 7d                	push   0x7d
10085489:	83 ec 08             	sub    esp,0x8
1008548c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10085493:	00 
10085494:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1008549b:	50                   	push   eax
1008549c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100854a2:	e8 59 47 09 00       	call   0x10119c00
100854a7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100854ad:	83 c4 18             	add    esp,0x18
100854b0:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
100854b5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100854b8:	6a 00                	push   0x0
100854ba:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
100854c1:	00 20 41 
100854c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100854c9:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100854cf:	51                   	push   ecx
100854d0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100854d6:	e8 b5 e8 06 00       	call   0x100f3d90
100854db:	6a 02                	push   0x2
100854dd:	6a 00                	push   0x0
100854df:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100854e5:	83 c4 08             	add    esp,0x8
100854e8:	83 e8 00             	sub    eax,0x0
100854eb:	74 43                	je     0x10085530
100854ed:	83 e8 01             	sub    eax,0x1
100854f0:	74 21                	je     0x10085513
100854f2:	83 e8 01             	sub    eax,0x1
100854f5:	75 6d                	jne    0x10085564
100854f7:	6a 64                	push   0x64
100854f9:	50                   	push   eax
100854fa:	83 ec 08             	sub    esp,0x8
100854fd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10085504:	3f 
10085505:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008550c:	68 0c eb 1a 10       	push   0x101aeb0c
10085511:	eb 38                	jmp    0x1008554b
10085513:	6a 64                	push   0x64
10085515:	6a 00                	push   0x0
10085517:	83 ec 08             	sub    esp,0x8
1008551a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10085521:	3f 
10085522:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10085529:	68 e4 ea 1a 10       	push   0x101aeae4
1008552e:	eb 1b                	jmp    0x1008554b
10085530:	6a 64                	push   0x64
10085532:	6a 00                	push   0x0
10085534:	83 ec 08             	sub    esp,0x8
10085537:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1008553e:	3f 
1008553f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10085546:	68 bc ea 1a 10       	push   0x101aeabc
1008554b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085551:	6a 02                	push   0x2
10085553:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10085556:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008555c:	e8 8f 74 07 00       	call   0x100fc9f0
10085561:	83 c4 1c             	add    esp,0x1c
10085564:	5e                   	pop    esi
10085565:	8b e5                	mov    esp,ebp
10085567:	5d                   	pop    ebp
10085568:	c3                   	ret
