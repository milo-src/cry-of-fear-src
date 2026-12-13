
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10068490 <.text+0x67490>:
10068490:	55                   	push   ebp
10068491:	8b ec                	mov    ebp,esp
10068493:	83 ec 0c             	sub    esp,0xc
10068496:	8d 45 f4             	lea    eax,[ebp-0xc]
10068499:	56                   	push   esi
1006849a:	8b f1                	mov    esi,ecx
1006849c:	51                   	push   ecx
1006849d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
100684a4:	50                   	push   eax
100684a5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100684ab:	e8 f0 79 07 00       	call   0x100dfea0
100684b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100684b5:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
100684bc:	00 
100684bd:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100684c0:	77 59                	ja     0x1006851b
100684c2:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100684c9:	75 50                	jne    0x1006851b
100684cb:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100684d2:	75 47                	jne    0x1006851b
100684d4:	8b 06                	mov    eax,DWORD PTR [esi]
100684d6:	8b ce                	mov    ecx,esi
100684d8:	6a 00                	push   0x0
100684da:	6a 01                	push   0x1
100684dc:	6a 00                	push   0x0
100684de:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100684e4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100684ea:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100684ed:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100684f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100684f6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100684fc:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10068502:	83 c4 04             	add    esp,0x4
10068505:	50                   	push   eax
10068506:	e8 85 6e fa ff       	call   0x1000f390
1006850b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10068510:	83 c4 08             	add    esp,0x8
10068513:	d8 00                	fadd   DWORD PTR [eax]
10068515:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1006851b:	5e                   	pop    esi
1006851c:	8b e5                	mov    esp,ebp
1006851e:	5d                   	pop    ebp
1006851f:	c3                   	ret
