
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f8630 <.text+0xf7630>:
100f8630:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f8635:	56                   	push   esi
100f8636:	8b f1                	mov    esi,ecx
100f8638:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100f863c:	f3 0f 10 86 a4 24 00 	movss  xmm0,DWORD PTR [esi+0x24a4]
100f8643:	00 
100f8644:	0f 2f c1             	comiss xmm0,xmm1
100f8647:	0f 87 82 00 00 00    	ja     0x100f86cf
100f864d:	0f 5a c1             	cvtps2pd xmm0,xmm1
100f8650:	57                   	push   edi
100f8651:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100f8658:	10 
100f8659:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100f865d:	f3 0f 11 86 a4 24 00 	movss  DWORD PTR [esi+0x24a4],xmm0
100f8664:	00 
100f8665:	f3 0f 10 86 a0 24 00 	movss  xmm0,DWORD PTR [esi+0x24a0]
100f866c:	00 
100f866d:	f3 0f 59 05 74 e0 1a 	mulss  xmm0,DWORD PTR ds:0x101ae074
100f8674:	10 
100f8675:	f3 0f 2c c0          	cvttss2si eax,xmm0
100f8679:	0f b6 f8             	movzx  edi,al
100f867c:	3b be a8 24 00 00    	cmp    edi,DWORD PTR [esi+0x24a8]
100f8682:	74 2f                	je     0x100f86b3
100f8684:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f8687:	89 be a8 24 00 00    	mov    DWORD PTR [esi+0x24a8],edi
100f868d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f8693:	6a 00                	push   0x0
100f8695:	ff 35 28 65 22 10    	push   DWORD PTR ds:0x10226528
100f869b:	6a 01                	push   0x1
100f869d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f86a3:	57                   	push   edi
100f86a4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f86aa:	83 c4 14             	add    esp,0x14
100f86ad:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f86b3:	6a 03                	push   0x3
100f86b5:	6a 00                	push   0x0
100f86b7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100f86bd:	83 c4 08             	add    esp,0x8
100f86c0:	5f                   	pop    edi
100f86c1:	85 c0                	test   eax,eax
100f86c3:	75 0a                	jne    0x100f86cf
100f86c5:	c7 86 a0 24 00 00 00 	mov    DWORD PTR [esi+0x24a0],0x447a0000
100f86cc:	00 7a 44 
100f86cf:	5e                   	pop    esi
100f86d0:	c3                   	ret
