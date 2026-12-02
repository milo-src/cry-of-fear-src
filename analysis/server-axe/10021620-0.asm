
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021620 <.text+0x20620>:
10021620:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021625:	56                   	push   esi
10021626:	8b f1                	mov    esi,ecx
10021628:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1002162f:	00 
10021630:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10021633:	0f 87 ea 00 00 00    	ja     0x10021723
10021639:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10021640:	0f 85 dd 00 00 00    	jne    0x10021723
10021646:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1002164d:	0f 85 d0 00 00 00    	jne    0x10021723
10021653:	8b 06                	mov    eax,DWORD PTR [esi]
10021655:	6a 00                	push   0x0
10021657:	6a 01                	push   0x1
10021659:	6a 02                	push   0x2
1002165b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10021661:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10021667:	51                   	push   ecx
10021668:	c7 04 24 b8 1e 85 3e 	mov    DWORD PTR [esp],0x3e851eb8
1002166f:	8b 01                	mov    eax,DWORD PTR [ecx]
10021671:	ff 50 08             	call   DWORD PTR [eax+0x8]
10021674:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002167a:	c7 40 78 c0 6b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e6bc0
10021681:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10021687:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002168a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10021690:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10021693:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10021699:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002169f:	83 c4 04             	add    esp,0x4
100216a2:	50                   	push   eax
100216a3:	e8 e8 dc fe ff       	call   0x1000f390
100216a8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100216ad:	83 c4 08             	add    esp,0x8
100216b0:	d8 00                	fadd   DWORD PTR [eax]
100216b2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100216b8:	6a 64                	push   0x64
100216ba:	6a 00                	push   0x0
100216bc:	83 ec 08             	sub    esp,0x8
100216bf:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
100216c5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100216c8:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100216cf:	3f 
100216d0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100216d7:	68 88 a3 1a 10       	push   0x101aa388
100216dc:	6a 01                	push   0x1
100216de:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100216e4:	e8 07 b3 0d 00       	call   0x100fc9f0
100216e9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100216ef:	83 c4 1c             	add    esp,0x1c
100216f2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100216f5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100216fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100216fe:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10021704:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002170a:	83 c4 04             	add    esp,0x4
1002170d:	50                   	push   eax
1002170e:	e8 7d dc fe ff       	call   0x1000f390
10021713:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021718:	83 c4 08             	add    esp,0x8
1002171b:	d8 00                	fadd   DWORD PTR [eax]
1002171d:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10021723:	5e                   	pop    esi
10021724:	c3                   	ret
