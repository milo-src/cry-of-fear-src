
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100866d0 <.text+0x856d0>:
100866d0:	55                   	push   ebp
100866d1:	8b ec                	mov    ebp,esp
100866d3:	83 ec 0c             	sub    esp,0xc
100866d6:	56                   	push   esi
100866d7:	8b f1                	mov    esi,ecx
100866d9:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
100866e0:	0f 85 5f 01 00 00    	jne    0x10086845
100866e6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100866e9:	8b 00                	mov    eax,DWORD PTR [eax]
100866eb:	2d 82 06 00 00       	sub    eax,0x682
100866f0:	0f 84 ce 00 00 00    	je     0x100867c4
100866f6:	83 e8 01             	sub    eax,0x1
100866f9:	0f 85 46 01 00 00    	jne    0x10086845
100866ff:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086702:	83 c0 50             	add    eax,0x50
10086705:	50                   	push   eax
10086706:	e8 15 2c 09 00       	call   0x10119320
1008670b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086710:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086713:	f3 0f 10 1d 38 ec 1b 	movss  xmm3,DWORD PTR ds:0x101bec38
1008671a:	10 
1008671b:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10086720:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
10086725:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1008672a:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1008672f:	f3 0f 59 c3          	mulss  xmm0,xmm3
10086733:	f3 0f 59 cb          	mulss  xmm1,xmm3
10086737:	f3 0f 5c e0          	subss  xmm4,xmm0
1008673b:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
10086740:	f3 0f 59 c3          	mulss  xmm0,xmm3
10086744:	f3 0f 5c d0          	subss  xmm2,xmm0
10086748:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008674d:	f3 0f 5c c1          	subss  xmm0,xmm1
10086751:	0f 14 e2             	unpcklps xmm4,xmm2
10086754:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
10086759:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008675e:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10086761:	6a 02                	push   0x2
10086763:	6a 00                	push   0x0
10086765:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10086768:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1008676e:	83 c4 0c             	add    esp,0xc
10086771:	83 e8 00             	sub    eax,0x0
10086774:	0f 84 9d 00 00 00    	je     0x10086817
1008677a:	83 e8 01             	sub    eax,0x1
1008677d:	74 28                	je     0x100867a7
1008677f:	83 e8 01             	sub    eax,0x1
10086782:	0f 85 bd 00 00 00    	jne    0x10086845
10086788:	6a 64                	push   0x64
1008678a:	50                   	push   eax
1008678b:	83 ec 08             	sub    esp,0x8
1008678e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10086795:	3f 
10086796:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008679d:	68 28 e9 1b 10       	push   0x101be928
100867a2:	e9 8b 00 00 00       	jmp    0x10086832
100867a7:	6a 64                	push   0x64
100867a9:	6a 00                	push   0x0
100867ab:	83 ec 08             	sub    esp,0x8
100867ae:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100867b5:	3f 
100867b6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100867bd:	68 00 e9 1b 10       	push   0x101be900
100867c2:	eb 6e                	jmp    0x10086832
100867c4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100867c7:	83 c0 50             	add    eax,0x50
100867ca:	50                   	push   eax
100867cb:	e8 50 2b 09 00       	call   0x10119320
100867d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100867d5:	f3 0f 10 0d 3c ec 1b 	movss  xmm1,DWORD PTR ds:0x101bec3c
100867dc:	10 
100867dd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100867e0:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
100867e5:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100867ea:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
100867ef:	f3 0f 59 d9          	mulss  xmm3,xmm1
100867f3:	f3 0f 59 d1          	mulss  xmm2,xmm1
100867f7:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
100867fc:	f3 0f 59 c1          	mulss  xmm0,xmm1
10086800:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
10086805:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
1008680a:	0f 14 da             	unpcklps xmm3,xmm2
1008680d:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
10086812:	e9 42 ff ff ff       	jmp    0x10086759
10086817:	6a 64                	push   0x64
10086819:	6a 00                	push   0x0
1008681b:	83 ec 08             	sub    esp,0x8
1008681e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10086825:	3f 
10086826:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008682d:	68 d8 e8 1b 10       	push   0x101be8d8
10086832:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086835:	6a 04                	push   0x4
10086837:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008683d:	e8 ae 61 07 00       	call   0x100fc9f0
10086842:	83 c4 1c             	add    esp,0x1c
10086845:	5e                   	pop    esi
10086846:	8b e5                	mov    esp,ebp
10086848:	5d                   	pop    ebp
10086849:	c2 04 00             	ret    0x4
