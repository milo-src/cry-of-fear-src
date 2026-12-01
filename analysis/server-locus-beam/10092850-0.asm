
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092850 <.text+0x91850>:
10092850:	55                   	push   ebp
10092851:	8b ec                	mov    ebp,esp
10092853:	56                   	push   esi
10092854:	8b f1                	mov    esi,ecx
10092856:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
10092859:	8b ca                	mov    ecx,edx
1009285b:	52                   	push   edx
1009285c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009285f:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x20000000
10092866:	00 00 20 
10092869:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009286c:	c7 80 54 01 00 00 00 	mov    DWORD PTR [eax+0x154],0x437f0000
10092873:	00 7f 43 
10092876:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092879:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x437f0000
10092880:	00 7f 43 
10092883:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092886:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x437f0000
1009288d:	00 7f 43 
10092890:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092893:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x437f0000
1009289a:	00 7f 43 
1009289d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928a0:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
100928a7:	00 00 00 
100928aa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928ad:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100928b4:	00 00 00 
100928b7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928ba:	c7 80 38 01 00 00 00 	mov    DWORD PTR [eax+0x138],0x0
100928c1:	00 00 00 
100928c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100928c9:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100928cf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928d2:	89 88 b8 00 00 00    	mov    DWORD PTR [eax+0xb8],ecx
100928d8:	e8 b3 40 08 00       	call   0x10116990
100928dd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100928e0:	83 c4 04             	add    esp,0x4
100928e3:	66 0f 6e 45 0c       	movd   xmm0,DWORD PTR [ebp+0xc]
100928e8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100928eb:	89 81 b4 00 00 00    	mov    DWORD PTR [ecx+0xb4],eax
100928f1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928f4:	f3 0f 11 80 48 01 00 	movss  DWORD PTR [eax+0x148],xmm0
100928fb:	00 
100928fc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100928ff:	c7 80 10 01 00 00 00 	mov    DWORD PTR [eax+0x110],0x0
10092906:	00 00 00 
10092909:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009290c:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10092913:	00 00 00 
10092916:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092919:	5e                   	pop    esi
1009291a:	c7 80 4c 01 00 00 00 	mov    DWORD PTR [eax+0x14c],0x0
10092921:	00 00 00 
10092924:	5d                   	pop    ebp
10092925:	c2 08 00             	ret    0x8
