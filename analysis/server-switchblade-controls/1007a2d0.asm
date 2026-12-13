
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007a2d0 <.text+0x792d0>:
1007a2d0:	56                   	push   esi
1007a2d1:	8b f1                	mov    esi,ecx
1007a2d3:	6a 00                	push   0x0
1007a2d5:	6a 01                	push   0x1
1007a2d7:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007a2de:	8b 06                	mov    eax,DWORD PTR [esi]
1007a2e0:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1007a2e6:	74 0b                	je     0x1007a2f3
1007a2e8:	c6 86 04 02 00 00 00 	mov    BYTE PTR [esi+0x204],0x0
1007a2ef:	6a 09                	push   0x9
1007a2f1:	eb 09                	jmp    0x1007a2fc
1007a2f3:	c6 86 04 02 00 00 01 	mov    BYTE PTR [esi+0x204],0x1
1007a2fa:	6a 04                	push   0x4
1007a2fc:	ff d0                	call   eax
1007a2fe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a303:	f2 0f 10 0d 88 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e88
1007a30a:	10 
1007a30b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a30f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a312:	f2 0f 58 c1          	addsd  xmm0,xmm1
1007a316:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a31a:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1007a321:	00 
1007a322:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007a329:	00 
1007a32a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a32f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a333:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a336:	f2 0f 58 c1          	addsd  xmm0,xmm1
1007a33a:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a33e:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1007a345:	00 
1007a346:	5e                   	pop    esi
1007a347:	c3                   	ret
