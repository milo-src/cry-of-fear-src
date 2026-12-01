
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10042390 <.text+0x41390>:
10042390:	55                   	push   ebp
10042391:	8b ec                	mov    ebp,esp
10042393:	83 ec 48             	sub    esp,0x48
10042396:	56                   	push   esi
10042397:	83 ec 08             	sub    esp,0x8
1004239a:	8b f1                	mov    esi,ecx
1004239c:	c7 44 24 04 00 00 dc 	mov    DWORD PTR [esp+0x4],0x42dc0000
100423a3:	42 
100423a4:	c7 04 24 00 00 b4 42 	mov    DWORD PTR [esp],0x42b40000
100423ab:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100423b1:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100423b4:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
100423b9:	83 c4 08             	add    esp,0x8
100423bc:	50                   	push   eax
100423bd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100423c0:	6a 00                	push   0x0
100423c2:	83 ec 08             	sub    esp,0x8
100423c5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100423cc:	3f 
100423cd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100423d4:	68 58 fb 1a 10       	push   0x101afb58
100423d9:	6a 01                	push   0x1
100423db:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100423e1:	e8 0a a6 0b 00       	call   0x100fc9f0
100423e6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100423e9:	83 c4 1c             	add    esp,0x1c
100423ec:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100423ef:	f3 0f 10 80 70 01 00 	movss  xmm0,DWORD PTR [eax+0x170]
100423f6:	00 
100423f7:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100423fe:	9f                   	lahf
100423ff:	f6 c4 44             	test   ah,0x44
10042402:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10042405:	7a 75                	jp     0x1004247c
10042407:	f3 0f 10 58 24       	movss  xmm3,DWORD PTR [eax+0x24]
1004240c:	8d 48 08             	lea    ecx,[eax+0x8]
1004240f:	f3 0f 10 50 28       	movss  xmm2,DWORD PTR [eax+0x28]
10042414:	8d 55 b8             	lea    edx,[ebp-0x48]
10042417:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1004241c:	f3 0f 10 0d e0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee0
10042423:	10 
10042424:	f3 0f 59 d9          	mulss  xmm3,xmm1
10042428:	52                   	push   edx
10042429:	f3 0f 59 d1          	mulss  xmm2,xmm1
1004242d:	f3 0f 58 59 04       	addss  xmm3,DWORD PTR [ecx+0x4]
10042432:	f3 0f 59 c1          	mulss  xmm0,xmm1
10042436:	f3 0f 58 51 08       	addss  xmm2,DWORD PTR [ecx+0x8]
1004243b:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
1004243f:	f3 0f 11 5d f4       	movss  DWORD PTR [ebp-0xc],xmm3
10042444:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
10042449:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1004244e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10042454:	8d 45 f0             	lea    eax,[ebp-0x10]
10042457:	6a 00                	push   0x0
10042459:	50                   	push   eax
1004245a:	51                   	push   ecx
1004245b:	e8 a0 83 0d 00       	call   0x1011a800
10042460:	6a 05                	push   0x5
10042462:	6a 00                	push   0x0
10042464:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1004246a:	83 c0 0d             	add    eax,0xd
1004246d:	50                   	push   eax
1004246e:	8d 45 b8             	lea    eax,[ebp-0x48]
10042471:	50                   	push   eax
10042472:	e8 39 5c 0d 00       	call   0x101180b0
10042477:	83 c4 24             	add    esp,0x24
1004247a:	eb 17                	jmp    0x10042493
1004247c:	f3 0f 10 05 c4 67 22 	movss  xmm0,DWORD PTR ds:0x102267c4
10042483:	10 
10042484:	8b 11                	mov    edx,DWORD PTR [ecx]
10042486:	6a 00                	push   0x0
10042488:	51                   	push   ecx
10042489:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004248e:	50                   	push   eax
1004248f:	50                   	push   eax
10042490:	ff 52 64             	call   DWORD PTR [edx+0x64]
10042493:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10042496:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1004249d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100424a2:	5e                   	pop    esi
100424a3:	8b 00                	mov    eax,DWORD PTR [eax]
100424a5:	89 81 04 01 00 00    	mov    DWORD PTR [ecx+0x104],eax
100424ab:	8b e5                	mov    esp,ebp
100424ad:	5d                   	pop    ebp
100424ae:	c2 04 00             	ret    0x4
