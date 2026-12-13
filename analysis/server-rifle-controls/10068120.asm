
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10068120 <.text+0x67120>:
10068120:	55                   	push   ebp
10068121:	8b ec                	mov    ebp,esp
10068123:	83 ec 0c             	sub    esp,0xc
10068126:	56                   	push   esi
10068127:	6a 00                	push   0x0
10068129:	68 ff 00 00 00       	push   0xff
1006812e:	83 ec 08             	sub    esp,0x8
10068131:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10068138:	8b f1                	mov    esi,ecx
1006813a:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10068141:	8d 45 f4             	lea    eax,[ebp-0xc]
10068144:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1006814b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10068152:	00 
10068153:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1006815a:	50                   	push   eax
1006815b:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10068161:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10068168:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1006816f:	00 00 00 
10068172:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10068179:	00 00 00 
1006817c:	e8 7f 1a 0b 00       	call   0x10119c00
10068181:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068187:	83 c4 18             	add    esp,0x18
1006818a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1006818d:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
10068194:	00 
10068195:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1006819c:	9f                   	lahf
1006819d:	f6 c4 44             	test   ah,0x44
100681a0:	7a 0a                	jp     0x100681ac
100681a2:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100681a9:	00 00 00 
100681ac:	8b 06                	mov    eax,DWORD PTR [esi]
100681ae:	8b ce                	mov    ecx,esi
100681b0:	6a 00                	push   0x0
100681b2:	6a 01                	push   0x1
100681b4:	6a 01                	push   0x1
100681b6:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100681bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100681c1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100681c5:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100681cc:	10 
100681cd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100681d3:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100681da:	00 
100681db:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100681e0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100681e4:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100681eb:	10 
100681ec:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100681f3:	00 
100681f4:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
100681fb:	00 
100681fc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10068203:	00 
10068204:	5e                   	pop    esi
10068205:	8b e5                	mov    esp,ebp
10068207:	5d                   	pop    ebp
10068208:	c3                   	ret
