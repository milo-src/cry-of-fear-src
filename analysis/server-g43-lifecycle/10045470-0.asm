
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10045470 <.text+0x44470>:
10045470:	55                   	push   ebp
10045471:	8b ec                	mov    ebp,esp
10045473:	83 ec 0c             	sub    esp,0xc
10045476:	8d 45 f4             	lea    eax,[ebp-0xc]
10045479:	56                   	push   esi
1004547a:	8b f1                	mov    esi,ecx
1004547c:	51                   	push   ecx
1004547d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10045484:	50                   	push   eax
10045485:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1004548b:	e8 10 aa 09 00       	call   0x100dfea0
10045490:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10045495:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1004549c:	00 
1004549d:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100454a1:	0f 2f c1             	comiss xmm0,xmm1
100454a4:	0f 87 9c 00 00 00    	ja     0x10045546
100454aa:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100454b1:	00 
100454b2:	0f 2f c1             	comiss xmm0,xmm1
100454b5:	0f 87 8b 00 00 00    	ja     0x10045546
100454bb:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100454c2:	00 
100454c3:	0f 2f c1             	comiss xmm0,xmm1
100454c6:	77 7e                	ja     0x10045546
100454c8:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100454cf:	75 75                	jne    0x10045546
100454d1:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100454d8:	75 6c                	jne    0x10045546
100454da:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100454e1:	8b 8e e4 01 00 00    	mov    ecx,DWORD PTR [esi+0x1e4]
100454e7:	8b 06                	mov    eax,DWORD PTR [esi]
100454e9:	6a 00                	push   0x0
100454eb:	6a 01                	push   0x1
100454ed:	74 0e                	je     0x100454fd
100454ef:	85 c9                	test   ecx,ecx
100454f1:	8b ce                	mov    ecx,esi
100454f3:	74 04                	je     0x100454f9
100454f5:	6a 12                	push   0x12
100454f7:	eb 10                	jmp    0x10045509
100454f9:	6a 13                	push   0x13
100454fb:	eb 0c                	jmp    0x10045509
100454fd:	85 c9                	test   ecx,ecx
100454ff:	8b ce                	mov    ecx,esi
10045501:	74 04                	je     0x10045507
10045503:	6a 09                	push   0x9
10045505:	eb 02                	jmp    0x10045509
10045507:	6a 0a                	push   0xa
10045509:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1004550f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10045515:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10045518:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1004551e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10045521:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10045527:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1004552d:	83 c4 04             	add    esp,0x4
10045530:	50                   	push   eax
10045531:	e8 5a 9e fc ff       	call   0x1000f390
10045536:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004553b:	83 c4 08             	add    esp,0x8
1004553e:	d8 00                	fadd   DWORD PTR [eax]
10045540:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10045546:	5e                   	pop    esi
10045547:	8b e5                	mov    esp,ebp
10045549:	5d                   	pop    ebp
1004554a:	c3                   	ret
