
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075530 <.text+0x74530>:
10075530:	55                   	push   ebp
10075531:	8b ec                	mov    ebp,esp
10075533:	83 ec 18             	sub    esp,0x18
10075536:	56                   	push   esi
10075537:	8b f1                	mov    esi,ecx
10075539:	8b 06                	mov    eax,DWORD PTR [esi]
1007553b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007553e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075541:	68 c0 a9 1b 10       	push   0x101ba9c0
10075546:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007554c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10075552:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075555:	83 c0 08             	add    eax,0x8
10075558:	50                   	push   eax
10075559:	56                   	push   esi
1007555a:	e8 81 4a 0a 00       	call   0x10119fe0
1007555f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075562:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
10075569:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
10075570:	c7 45 fc 00 00 30 42 	mov    DWORD PTR [ebp-0x4],0x42300000
10075577:	c7 80 08 01 00 00 0d 	mov    DWORD PTR [eax+0x108],0xd
1007557e:	00 00 00 
10075581:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075584:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1007558b:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
10075592:	c7 45 f0 00 00 30 c2 	mov    DWORD PTR [ebp-0x10],0xc2300000
10075599:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
100755a0:	00 00 00 
100755a3:	8d 45 f4             	lea    eax,[ebp-0xc]
100755a6:	50                   	push   eax
100755a7:	8d 45 e8             	lea    eax,[ebp-0x18]
100755aa:	50                   	push   eax
100755ab:	ff 76 04             	push   DWORD PTR [esi+0x4]
100755ae:	e8 7d 4a 0a 00       	call   0x1011a030
100755b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100755b6:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100755bb:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100755c2:	10 
100755c3:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100755c8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100755cb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100755d1:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
100755d7:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
100755dd:	83 c4 20             	add    esp,0x20
100755e0:	83 f8 04             	cmp    eax,0x4
100755e3:	77 5d                	ja     0x10075642
100755e5:	ff 24 85 48 56 07 10 	jmp    DWORD PTR [eax*4+0x10075648]
100755ec:	68 08 a9 1b 10       	push   0x101ba908
100755f1:	eb 1a                	jmp    0x1007560d
100755f3:	68 30 a9 1b 10       	push   0x101ba930
100755f8:	eb 13                	jmp    0x1007560d
100755fa:	68 40 a9 1b 10       	push   0x101ba940
100755ff:	eb 0c                	jmp    0x1007560d
10075601:	68 50 a9 1b 10       	push   0x101ba950
10075606:	eb 05                	jmp    0x1007560d
10075608:	68 60 a9 1b 10       	push   0x101ba960
1007560d:	8b ce                	mov    ecx,esi
1007560f:	e8 1c fd ff ff       	call   0x10075330
10075614:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075617:	6a 64                	push   0x64
10075619:	6a 00                	push   0x0
1007561b:	83 ec 08             	sub    esp,0x8
1007561e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10075625:	3f 
10075626:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007562d:	68 10 a9 1b 10       	push   0x101ba910
10075632:	6a 04                	push   0x4
10075634:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007563a:	e8 b1 73 08 00       	call   0x100fc9f0
1007563f:	83 c4 1c             	add    esp,0x1c
10075642:	5e                   	pop    esi
10075643:	8b e5                	mov    esp,ebp
10075645:	5d                   	pop    ebp
10075646:	c3                   	ret
