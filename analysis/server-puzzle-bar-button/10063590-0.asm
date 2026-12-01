
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063590 <.text+0x62590>:
10063590:	55                   	push   ebp
10063591:	8b ec                	mov    ebp,esp
10063593:	56                   	push   esi
10063594:	57                   	push   edi
10063595:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10063598:	8b f1                	mov    esi,ecx
1006359a:	85 ff                	test   edi,edi
1006359c:	0f 84 0e 01 00 00    	je     0x100636b0
100635a2:	8b 07                	mov    eax,DWORD PTR [edi]
100635a4:	8b cf                	mov    ecx,edi
100635a6:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100635ac:	85 c0                	test   eax,eax
100635ae:	0f 84 fc 00 00 00    	je     0x100636b0
100635b4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100635b9:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
100635c0:	00 
100635c1:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100635c4:	0f 87 e6 00 00 00    	ja     0x100636b0
100635ca:	ff 77 04             	push   DWORD PTR [edi+0x4]
100635cd:	e8 0e f0 fa ff       	call   0x100125e0
100635d2:	8b f8                	mov    edi,eax
100635d4:	83 c4 04             	add    esp,0x4
100635d7:	85 ff                	test   edi,edi
100635d9:	0f 84 d1 00 00 00    	je     0x100636b0
100635df:	56                   	push   esi
100635e0:	8d 8f 78 03 00 00    	lea    ecx,[edi+0x378]
100635e6:	e8 55 41 fb ff       	call   0x10017740
100635eb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100635ee:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100635f5:	74 17                	je     0x1006360e
100635f7:	6a 00                	push   0x0
100635f9:	6a 05                	push   0x5
100635fb:	68 a4 6d 1b 10       	push   0x101b6da4
10063600:	57                   	push   edi
10063601:	e8 0a 62 0b 00       	call   0x10119810
10063606:	83 c4 10             	add    esp,0x10
10063609:	e9 89 00 00 00       	jmp    0x10063697
1006360e:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10063614:	85 c9                	test   ecx,ecx
10063616:	74 7f                	je     0x10063697
10063618:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006361d:	53                   	push   ebx
1006361e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10063624:	03 c1                	add    eax,ecx
10063626:	50                   	push   eax
10063627:	6a 00                	push   0x0
10063629:	e8 62 4f 0b 00       	call   0x10118590
1006362e:	8b d8                	mov    ebx,eax
10063630:	83 c4 08             	add    esp,0x8
10063633:	85 db                	test   ebx,ebx
10063635:	74 35                	je     0x1006366c
10063637:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1006363a:	8b 81 0c 02 00 00    	mov    eax,DWORD PTR [ecx+0x20c]
10063640:	85 c0                	test   eax,eax
10063642:	74 28                	je     0x1006366c
10063644:	50                   	push   eax
10063645:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
1006364b:	83 c4 04             	add    esp,0x4
1006364e:	85 c0                	test   eax,eax
10063650:	74 1a                	je     0x1006366c
10063652:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10063655:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006365b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006365e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10063664:	e8 17 3b 0b 00       	call   0x10117180
10063669:	83 c4 08             	add    esp,0x8
1006366c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1006366f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10063675:	6a 00                	push   0x0
10063677:	ff 35 94 65 22 10    	push   DWORD PTR ds:0x10226594
1006367d:	6a 01                	push   0x1
1006367f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10063685:	6a 01                	push   0x1
10063687:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006368d:	83 c4 14             	add    esp,0x14
10063690:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10063696:	5b                   	pop    ebx
10063697:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006369c:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
100636a3:	00 
100636a4:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100636a8:	f3 0f 11 86 80 01 00 	movss  DWORD PTR [esi+0x180],xmm0
100636af:	00 
100636b0:	5f                   	pop    edi
100636b1:	5e                   	pop    esi
100636b2:	5d                   	pop    ebp
100636b3:	c2 10 00             	ret    0x10
