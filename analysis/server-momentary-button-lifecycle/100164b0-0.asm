
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100164b0 <.text+0x154b0>:
100164b0:	55                   	push   ebp
100164b1:	8b ec                	mov    ebp,esp
100164b3:	83 ec 10             	sub    esp,0x10
100164b6:	57                   	push   edi
100164b7:	8b f9                	mov    edi,ecx
100164b9:	e8 62 be 0e 00       	call   0x10102320
100164be:	85 c0                	test   eax,eax
100164c0:	0f 85 cb 00 00 00    	jne    0x10016591
100164c6:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100164c9:	56                   	push   esi
100164ca:	8d b7 8c 01 00 00    	lea    esi,[edi+0x18c]
100164d0:	56                   	push   esi
100164d1:	8d 42 50             	lea    eax,[edx+0x50]
100164d4:	50                   	push   eax
100164d5:	ff b2 a4 01 00 00    	push   DWORD PTR [edx+0x1a4]
100164db:	e8 e0 b8 0e 00       	call   0x10101dc0
100164e0:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100164e3:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100164e8:	83 c4 0c             	add    esp,0xc
100164eb:	f3 0f 5e 87 08 01 00 	divss  xmm0,DWORD PTR [edi+0x108]
100164f2:	00 
100164f3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100164f6:	6a 01                	push   0x1
100164f8:	51                   	push   ecx
100164f9:	8b cf                	mov    ecx,edi
100164fb:	f3 0f 11 80 ac 00 00 	movss  DWORD PTR [eax+0xac],xmm0
10016502:	00 
10016503:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10016506:	f3 0f 10 80 ac 00 00 	movss  xmm0,DWORD PTR [eax+0xac]
1001650d:	00 
1001650e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10016513:	e8 e8 f6 ff ff       	call   0x10015c00
10016518:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001651b:	8d 4d f0             	lea    ecx,[ebp-0x10]
1001651e:	f3 0f 10 5f 58       	movss  xmm3,DWORD PTR [edi+0x58]
10016523:	56                   	push   esi
10016524:	51                   	push   ecx
10016525:	f3 0f 5c 98 00 01 00 	subss  xmm3,DWORD PTR [eax+0x100]
1001652c:	00 
1001652d:	f3 0f 10 50 60       	movss  xmm2,DWORD PTR [eax+0x60]
10016532:	f3 0f 10 48 64       	movss  xmm1,DWORD PTR [eax+0x64]
10016537:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
1001653c:	f3 0f 59 d3          	mulss  xmm2,xmm3
10016540:	f3 0f 59 cb          	mulss  xmm1,xmm3
10016544:	f3 0f 58 50 54       	addss  xmm2,DWORD PTR [eax+0x54]
10016549:	f3 0f 59 c3          	mulss  xmm0,xmm3
1001654d:	f3 0f 58 48 58       	addss  xmm1,DWORD PTR [eax+0x58]
10016552:	f3 0f 58 40 50       	addss  xmm0,DWORD PTR [eax+0x50]
10016557:	f3 0f 11 55 f4       	movss  DWORD PTR [ebp-0xc],xmm2
1001655c:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10016561:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10016566:	ff b0 a4 01 00 00    	push   DWORD PTR [eax+0x1a4]
1001656c:	e8 4f b8 0e 00       	call   0x10101dc0
10016571:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10016574:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10016579:	83 c4 08             	add    esp,0x8
1001657c:	f3 0f 5e 87 08 01 00 	divss  xmm0,DWORD PTR [edi+0x108]
10016583:	00 
10016584:	8b cf                	mov    ecx,edi
10016586:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1001658b:	e8 50 f9 ff ff       	call   0x10015ee0
10016590:	5e                   	pop    esi
10016591:	5f                   	pop    edi
10016592:	8b e5                	mov    esp,ebp
10016594:	5d                   	pop    ebp
10016595:	c2 10 00             	ret    0x10
