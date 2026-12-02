
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10085660 <.text+0x84660>:
10085660:	56                   	push   esi
10085661:	8b f1                	mov    esi,ecx
10085663:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1008566a:	74 58                	je     0x100856c4
1008566c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085672:	6a 01                	push   0x1
10085674:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10085677:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1008567e:	00 00 00 
10085681:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10085687:	8b 01                	mov    eax,DWORD PTR [ecx]
10085689:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1008568c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1008568f:	6a 0a                	push   0xa
10085691:	6a 00                	push   0x0
10085693:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10085699:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1008569f:	83 c4 08             	add    esp,0x8
100856a2:	8b 01                	mov    eax,DWORD PTR [ecx]
100856a4:	6a 01                	push   0x1
100856a6:	51                   	push   ecx
100856a7:	83 ec 0c             	sub    esp,0xc
100856aa:	54                   	push   esp
100856ab:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
100856b1:	6a 01                	push   0x1
100856b3:	6a 00                	push   0x0
100856b5:	68 7c e3 1b 10       	push   0x101be37c
100856ba:	e8 81 13 09 00       	call   0x10116a40
100856bf:	83 c4 20             	add    esp,0x20
100856c2:	5e                   	pop    esi
100856c3:	c3                   	ret
100856c4:	8b 06                	mov    eax,DWORD PTR [esi]
100856c6:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
100856cc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100856d1:	8b ce                	mov    ecx,esi
100856d3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100856d7:	8b 06                	mov    eax,DWORD PTR [esi]
100856d9:	0f 5a c0             	cvtps2pd xmm0,xmm0
100856dc:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100856e3:	10 
100856e4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100856e8:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
100856ef:	00 
100856f0:	5e                   	pop    esi
100856f1:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
