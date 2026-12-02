
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094580 <.text+0x93580>:
10094580:	55                   	push   ebp
10094581:	8b ec                	mov    ebp,esp
10094583:	81 ec 04 01 00 00    	sub    esp,0x104
10094589:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1009458e:	33 c5                	xor    eax,ebp
10094590:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10094593:	b8 80 02 00 00       	mov    eax,0x280
10094598:	b9 40 01 00 00       	mov    ecx,0x140
1009459d:	39 05 30 f4 18 10    	cmp    DWORD PTR ds:0x1018f430,eax
100945a3:	0f 4c c1             	cmovl  eax,ecx
100945a6:	50                   	push   eax
100945a7:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100945aa:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
100945b0:	50                   	push   eax
100945b1:	e8 4a 83 f7 ff       	call   0x1000c900
100945b6:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
100945bc:	50                   	push   eax
100945bd:	ff 15 08 26 1b 10    	call   DWORD PTR ds:0x101b2608
100945c3:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100945c6:	83 c4 10             	add    esp,0x10
100945c9:	33 cd                	xor    ecx,ebp
100945cb:	e8 f0 fc 01 00       	call   0x100b42c0
100945d0:	8b e5                	mov    esp,ebp
100945d2:	5d                   	pop    ebp
100945d3:	c3                   	ret
