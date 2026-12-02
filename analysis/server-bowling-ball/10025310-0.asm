
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025310 <.text+0x24310>:
10025310:	55                   	push   ebp
10025311:	8b ec                	mov    ebp,esp
10025313:	83 ec 18             	sub    esp,0x18
10025316:	56                   	push   esi
10025317:	8b f1                	mov    esi,ecx
10025319:	8b 06                	mov    eax,DWORD PTR [esi]
1002531b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002531e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10025321:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
10025327:	85 d2                	test   edx,edx
10025329:	74 10                	je     0x1002533b
1002532b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025330:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10025336:	03 c2                	add    eax,edx
10025338:	50                   	push   eax
10025339:	eb 05                	jmp    0x10025340
1002533b:	68 48 b1 1a 10       	push   0x101ab148
10025340:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10025346:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002534c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002534f:	83 c4 08             	add    esp,0x8
10025352:	83 c0 08             	add    eax,0x8
10025355:	50                   	push   eax
10025356:	56                   	push   esi
10025357:	e8 84 4c 0f 00       	call   0x10119fe0
1002535c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002535f:	c7 45 f4 00 00 00 40 	mov    DWORD PTR [ebp-0xc],0x40000000
10025366:	c7 45 f8 00 00 00 40 	mov    DWORD PTR [ebp-0x8],0x40000000
1002536d:	c7 45 fc 00 00 80 40 	mov    DWORD PTR [ebp-0x4],0x40800000
10025374:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
1002537b:	00 00 00 
1002537e:	8d 45 f4             	lea    eax,[ebp-0xc]
10025381:	50                   	push   eax
10025382:	8d 45 e8             	lea    eax,[ebp-0x18]
10025385:	c7 45 e8 00 00 00 c0 	mov    DWORD PTR [ebp-0x18],0xc0000000
1002538c:	50                   	push   eax
1002538d:	ff 76 04             	push   DWORD PTR [esi+0x4]
10025390:	c7 45 ec 00 00 00 c0 	mov    DWORD PTR [ebp-0x14],0xc0000000
10025397:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1002539e:	e8 8d 4c 0f 00       	call   0x1011a030
100253a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100253a6:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100253ab:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100253b2:	10 
100253b3:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100253b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100253bb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100253c1:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
100253c7:	83 c4 18             	add    esp,0x18
100253ca:	c7 86 80 00 00 00 a0 	mov    DWORD PTR [esi+0x80],0x100252a0
100253d1:	52 02 10 
100253d4:	5e                   	pop    esi
100253d5:	8b e5                	mov    esp,ebp
100253d7:	5d                   	pop    ebp
100253d8:	c3                   	ret
