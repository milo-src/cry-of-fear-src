
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100434d0 <.text+0x424d0>:
100434d0:	56                   	push   esi
100434d1:	8b f1                	mov    esi,ecx
100434d3:	33 c0                	xor    eax,eax
100434d5:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
100434dc:	02 00 00 
100434df:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100434e6:	00 00 00 
100434e9:	0f 94 c0             	sete   al
100434ec:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
100434f2:	8b 86 e4 01 00 00    	mov    eax,DWORD PTR [esi+0x1e4]
100434f8:	3d 66 fd ff ff       	cmp    eax,0xfffffd66
100434fd:	75 3b                	jne    0x1004353a
100434ff:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10043506:	00 00 00 
10043509:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1004350f:	85 c9                	test   ecx,ecx
10043511:	74 7a                	je     0x1004358d
10043513:	8b 01                	mov    eax,DWORD PTR [ecx]
10043515:	ff 50 20             	call   DWORD PTR [eax+0x20]
10043518:	85 c0                	test   eax,eax
1004351a:	74 71                	je     0x1004358d
1004351c:	6a 00                	push   0x0
1004351e:	6a 00                	push   0x0
10043520:	68 d8 b5 1a 10       	push   0x101ab5d8
10043525:	6a 01                	push   0x1
10043527:	68 54 03 1b 10       	push   0x101b0354
1004352c:	68 34 03 1b 10       	push   0x101b0334
10043531:	8b ce                	mov    ecx,esi
10043533:	e8 68 8c 0d 00       	call   0x1011c1a0
10043538:	5e                   	pop    esi
10043539:	c3                   	ret
1004353a:	85 c0                	test   eax,eax
1004353c:	74 cb                	je     0x10043509
1004353e:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10043544:	85 c9                	test   ecx,ecx
10043546:	74 27                	je     0x1004356f
10043548:	8b 01                	mov    eax,DWORD PTR [ecx]
1004354a:	ff 50 20             	call   DWORD PTR [eax+0x20]
1004354d:	85 c0                	test   eax,eax
1004354f:	74 1e                	je     0x1004356f
10043551:	6a 00                	push   0x0
10043553:	6a 00                	push   0x0
10043555:	68 d8 b5 1a 10       	push   0x101ab5d8
1004355a:	6a 00                	push   0x0
1004355c:	68 54 03 1b 10       	push   0x101b0354
10043561:	68 34 03 1b 10       	push   0x101b0334
10043566:	8b ce                	mov    ecx,esi
10043568:	e8 33 8c 0d 00       	call   0x1011c1a0
1004356d:	5e                   	pop    esi
1004356e:	c3                   	ret
1004356f:	6a 00                	push   0x0
10043571:	6a 00                	push   0x0
10043573:	68 d8 b5 1a 10       	push   0x101ab5d8
10043578:	6a 00                	push   0x0
1004357a:	68 f4 9a 1a 10       	push   0x101a9af4
1004357f:	68 34 03 1b 10       	push   0x101b0334
10043584:	8b ce                	mov    ecx,esi
10043586:	e8 15 8c 0d 00       	call   0x1011c1a0
1004358b:	5e                   	pop    esi
1004358c:	c3                   	ret
1004358d:	6a 00                	push   0x0
1004358f:	6a 00                	push   0x0
10043591:	68 d8 b5 1a 10       	push   0x101ab5d8
10043596:	6a 01                	push   0x1
10043598:	68 f4 9a 1a 10       	push   0x101a9af4
1004359d:	68 34 03 1b 10       	push   0x101b0334
100435a2:	8b ce                	mov    ecx,esi
100435a4:	e8 f7 8b 0d 00       	call   0x1011c1a0
100435a9:	5e                   	pop    esi
100435aa:	c3                   	ret
