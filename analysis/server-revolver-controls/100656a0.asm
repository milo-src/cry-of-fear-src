
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100656a0 <.text+0x646a0>:
100656a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100656a5:	56                   	push   esi
100656a6:	8b f1                	mov    esi,ecx
100656a8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100656ac:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100656b3:	00 
100656b4:	0f 2f c1             	comiss xmm0,xmm1
100656b7:	0f 87 97 00 00 00    	ja     0x10065754
100656bd:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100656c4:	00 
100656c5:	0f 2f c1             	comiss xmm0,xmm1
100656c8:	0f 87 86 00 00 00    	ja     0x10065754
100656ce:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100656d5:	75 7d                	jne    0x10065754
100656d7:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100656de:	75 74                	jne    0x10065754
100656e0:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100656e7:	75 6b                	jne    0x10065754
100656e9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100656ef:	51                   	push   ecx
100656f0:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
100656f7:	8b 01                	mov    eax,DWORD PTR [ecx]
100656f9:	ff 50 08             	call   DWORD PTR [eax+0x8]
100656fc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065702:	6a 00                	push   0x0
10065704:	68 84 f1 1a 10       	push   0x101af184
10065709:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
10065710:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065716:	e8 25 4b 08 00       	call   0x100ea240
1006571b:	8b 06                	mov    eax,DWORD PTR [esi]
1006571d:	8b ce                	mov    ecx,esi
1006571f:	6a 00                	push   0x0
10065721:	6a 01                	push   0x1
10065723:	6a 14                	push   0x14
10065725:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006572b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065730:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10065734:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006573b:	10 
1006573c:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10065743:	00 
10065744:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1006574b:	00 
1006574c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10065753:	00 
10065754:	5e                   	pop    esi
10065755:	c3                   	ret
