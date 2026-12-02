
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d210 <.text+0x5c210>:
1005d210:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d215:	56                   	push   esi
1005d216:	8b f1                	mov    esi,ecx
1005d218:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005d21f:	00 
1005d220:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1005d223:	0f 87 98 00 00 00    	ja     0x1005d2c1
1005d229:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005d22f:	6a 00                	push   0x0
1005d231:	68 cc 4e 1b 10       	push   0x101b4ecc
1005d236:	e8 05 d0 08 00       	call   0x100ea240
1005d23b:	6a 02                	push   0x2
1005d23d:	6a 00                	push   0x0
1005d23f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005d245:	83 c4 08             	add    esp,0x8
1005d248:	83 e8 00             	sub    eax,0x0
1005d24b:	0f 84 c1 00 00 00    	je     0x1005d312
1005d251:	83 e8 01             	sub    eax,0x1
1005d254:	74 6d                	je     0x1005d2c3
1005d256:	83 e8 01             	sub    eax,0x1
1005d259:	75 49                	jne    0x1005d2a4
1005d25b:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005d261:	51                   	push   ecx
1005d262:	c7 04 24 52 b8 9e 3e 	mov    DWORD PTR [esp],0x3e9eb852
1005d269:	8b 01                	mov    eax,DWORD PTR [ecx]
1005d26b:	ff 50 08             	call   DWORD PTR [eax+0x8]
1005d26e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005d274:	8b ce                	mov    ecx,esi
1005d276:	6a 00                	push   0x0
1005d278:	6a 01                	push   0x1
1005d27a:	6a 05                	push   0x5
1005d27c:	c7 40 78 40 71 0e 10 	mov    DWORD PTR [eax+0x78],0x100e7140
1005d283:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d288:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005d28c:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1005d293:	10 
1005d294:	8b 06                	mov    eax,DWORD PTR [esi]
1005d296:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005d29d:	00 
1005d29e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005d2a4:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1005d2ab:	10 
1005d2ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d2b1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005d2b5:	f3 0f 58 c1          	addss  xmm0,xmm1
1005d2b9:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1005d2c0:	00 
1005d2c1:	5e                   	pop    esi
1005d2c2:	c3                   	ret
1005d2c3:	6a 00                	push   0x0
1005d2c5:	6a 01                	push   0x1
1005d2c7:	6a 04                	push   0x4
1005d2c9:	8b 06                	mov    eax,DWORD PTR [esi]
1005d2cb:	8b ce                	mov    ecx,esi
1005d2cd:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005d2d3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005d2d9:	51                   	push   ecx
1005d2da:	c7 04 24 52 b8 9e 3e 	mov    DWORD PTR [esp],0x3e9eb852
1005d2e1:	8b 01                	mov    eax,DWORD PTR [ecx]
1005d2e3:	ff 50 08             	call   DWORD PTR [eax+0x8]
1005d2e6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005d2ec:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1005d2f3:	10 
1005d2f4:	c7 40 78 40 71 0e 10 	mov    DWORD PTR [eax+0x78],0x100e7140
1005d2fb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d300:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005d304:	f3 0f 58 c1          	addss  xmm0,xmm1
1005d308:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005d30f:	00 
1005d310:	eb 9a                	jmp    0x1005d2ac
1005d312:	6a 00                	push   0x0
1005d314:	6a 01                	push   0x1
1005d316:	6a 03                	push   0x3
1005d318:	eb af                	jmp    0x1005d2c9
