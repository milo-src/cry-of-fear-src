
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c0c0 <.text+0x5b0c0>:
1005c0c0:	55                   	push   ebp
1005c0c1:	8b ec                	mov    ebp,esp
1005c0c3:	83 ec 0c             	sub    esp,0xc
1005c0c6:	56                   	push   esi
1005c0c7:	6a 00                	push   0x0
1005c0c9:	68 ff 00 00 00       	push   0xff
1005c0ce:	83 ec 08             	sub    esp,0x8
1005c0d1:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
1005c0d8:	8b f1                	mov    esi,ecx
1005c0da:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
1005c0e1:	8d 45 f4             	lea    eax,[ebp-0xc]
1005c0e4:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1005c0eb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1005c0f2:	00 
1005c0f3:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1005c0fa:	50                   	push   eax
1005c0fb:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1005c101:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1005c108:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1005c10f:	00 00 00 
1005c112:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
1005c119:	00 00 00 
1005c11c:	e8 df da 0b 00       	call   0x10119c00
1005c121:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c127:	83 c4 18             	add    esp,0x18
1005c12a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1005c12d:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
1005c134:	00 
1005c135:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1005c13c:	9f                   	lahf
1005c13d:	f6 c4 44             	test   ah,0x44
1005c140:	7a 0a                	jp     0x1005c14c
1005c142:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
1005c149:	00 00 00 
1005c14c:	8b 06                	mov    eax,DWORD PTR [esi]
1005c14e:	8b ce                	mov    ecx,esi
1005c150:	6a 00                	push   0x0
1005c152:	6a 01                	push   0x1
1005c154:	6a 00                	push   0x0
1005c156:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005c15c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c161:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005c165:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1005c16c:	10 
1005c16d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c173:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1005c17a:	00 
1005c17b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c180:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005c184:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1005c18b:	10 
1005c18c:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1005c193:	00 
1005c194:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1005c19b:	00 
1005c19c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005c1a3:	00 
1005c1a4:	5e                   	pop    esi
1005c1a5:	8b e5                	mov    esp,ebp
1005c1a7:	5d                   	pop    ebp
1005c1a8:	c3                   	ret
