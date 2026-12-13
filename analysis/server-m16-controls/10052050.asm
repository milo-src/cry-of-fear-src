
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052050 <.text+0x51050>:
10052050:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052055:	56                   	push   esi
10052056:	8b f1                	mov    esi,ecx
10052058:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005205c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10052063:	00 
10052064:	0f 2f c1             	comiss xmm0,xmm1
10052067:	0f 87 ab 00 00 00    	ja     0x10052118
1005206d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10052074:	00 
10052075:	0f 2f c1             	comiss xmm0,xmm1
10052078:	0f 87 9a 00 00 00    	ja     0x10052118
1005207e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10052085:	0f 85 8d 00 00 00    	jne    0x10052118
1005208b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10052092:	0f 85 80 00 00 00    	jne    0x10052118
10052098:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005209f:	75 77                	jne    0x10052118
100520a1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100520a7:	0f 57 c0             	xorps  xmm0,xmm0
100520aa:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
100520b1:	73 65                	jae    0x10052118
100520b3:	8b 01                	mov    eax,DWORD PTR [ecx]
100520b5:	51                   	push   ecx
100520b6:	c7 04 24 1f 85 6b 3e 	mov    DWORD PTR [esp],0x3e6b851f
100520bd:	ff 50 08             	call   DWORD PTR [eax+0x8]
100520c0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100520c6:	8b ce                	mov    ecx,esi
100520c8:	6a 00                	push   0x0
100520ca:	6a 01                	push   0x1
100520cc:	6a 16                	push   0x16
100520ce:	c7 40 78 40 8b 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8b40
100520d5:	8b 06                	mov    eax,DWORD PTR [esi]
100520d7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100520dd:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100520e3:	6a 00                	push   0x0
100520e5:	68 98 03 1b 10       	push   0x101b0398
100520ea:	e8 51 81 09 00       	call   0x100ea240
100520ef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100520f4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100520f8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100520ff:	10 
10052100:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10052107:	00 
10052108:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1005210f:	00 
10052110:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10052117:	00 
10052118:	5e                   	pop    esi
10052119:	c3                   	ret
