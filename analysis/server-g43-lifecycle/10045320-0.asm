
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10045320 <.text+0x44320>:
10045320:	56                   	push   esi
10045321:	8b f1                	mov    esi,ecx
10045323:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1004532a:	74 4b                	je     0x10045377
1004532c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10045332:	6a 01                	push   0x1
10045334:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10045337:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1004533e:	00 00 00 
10045341:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10045347:	8b 01                	mov    eax,DWORD PTR [ecx]
10045349:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1004534c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1004534f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10045355:	6a 01                	push   0x1
10045357:	51                   	push   ecx
10045358:	83 ec 0c             	sub    esp,0xc
1004535b:	8b 01                	mov    eax,DWORD PTR [ecx]
1004535d:	54                   	push   esp
1004535e:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10045364:	6a 01                	push   0x1
10045366:	6a 00                	push   0x0
10045368:	68 c0 02 1b 10       	push   0x101b02c0
1004536d:	e8 ce 16 0d 00       	call   0x10116a40
10045372:	83 c4 20             	add    esp,0x20
10045375:	5e                   	pop    esi
10045376:	c3                   	ret
10045377:	8b 06                	mov    eax,DWORD PTR [esi]
10045379:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1004537f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10045384:	8b ce                	mov    ecx,esi
10045386:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004538a:	8b 06                	mov    eax,DWORD PTR [esi]
1004538c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1004538f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10045396:	10 
10045397:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1004539b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
100453a2:	00 
100453a3:	5e                   	pop    esi
100453a4:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
