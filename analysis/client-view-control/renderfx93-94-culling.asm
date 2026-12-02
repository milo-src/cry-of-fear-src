
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100661eb <.text+0x651eb>:
100661eb:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
100661ee:	83 b8 04 03 00 00 5d 	cmp    DWORD PTR [eax+0x304],0x5d
100661f5:	75 7f                	jne    0x10066276
100661f7:	e8 14 c5 00 00       	call   0x10072710
100661fc:	84 c0                	test   al,al
100661fe:	75 76                	jne    0x10066276
10066200:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
10066207:	75 6d                	jne    0x10066276
10066209:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1006620f:	85 c0                	test   eax,eax
10066211:	74 63                	je     0x10066276
10066213:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
10066216:	f3 0f 10 80 48 0b 00 	movss  xmm0,DWORD PTR [eax+0xb48]
1006621d:	00 
1006621e:	f3 0f 5c 81 48 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb48]
10066225:	00 
10066226:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
1006622b:	f3 0f 10 80 4c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb4c]
10066232:	00 
10066233:	f3 0f 5c 81 4c 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb4c]
1006623a:	00 
1006623b:	f3 0f 11 45 c0       	movss  DWORD PTR [ebp-0x40],xmm0
10066240:	f3 0f 10 80 50 0b 00 	movss  xmm0,DWORD PTR [eax+0xb50]
10066247:	00 
10066248:	8d 45 bc             	lea    eax,[ebp-0x44]
1006624b:	f3 0f 5c 81 50 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb50]
10066252:	00 
10066253:	50                   	push   eax
10066254:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
10066259:	e8 b2 e2 02 00       	call   0x10094510
1006625e:	d9 5d cc             	fstp   DWORD PTR [ebp-0x34]
10066261:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
10066266:	83 c4 04             	add    esp,0x4
10066269:	0f 2f 05 9c de 14 10 	comiss xmm0,DWORD PTR ds:0x1014de9c
10066270:	0f 87 c4 15 00 00    	ja     0x1006783a
10066276:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
10066279:	83 b8 04 03 00 00 5e 	cmp    DWORD PTR [eax+0x304],0x5e
10066280:	75 7f                	jne    0x10066301
10066282:	e8 89 c4 00 00       	call   0x10072710
10066287:	84 c0                	test   al,al
10066289:	75 76                	jne    0x10066301
1006628b:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
10066292:	75 6d                	jne    0x10066301
10066294:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1006629a:	85 c0                	test   eax,eax
1006629c:	74 63                	je     0x10066301
1006629e:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
100662a1:	f3 0f 10 80 48 0b 00 	movss  xmm0,DWORD PTR [eax+0xb48]
100662a8:	00 
100662a9:	f3 0f 5c 81 48 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb48]
100662b0:	00 
100662b1:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
100662b6:	f3 0f 10 80 4c 0b 00 	movss  xmm0,DWORD PTR [eax+0xb4c]
100662bd:	00 
100662be:	f3 0f 5c 81 4c 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb4c]
100662c5:	00 
100662c6:	f3 0f 11 45 c0       	movss  DWORD PTR [ebp-0x40],xmm0
100662cb:	f3 0f 10 80 50 0b 00 	movss  xmm0,DWORD PTR [eax+0xb50]
100662d2:	00 
100662d3:	8d 45 bc             	lea    eax,[ebp-0x44]
100662d6:	f3 0f 5c 81 50 0b 00 	subss  xmm0,DWORD PTR [ecx+0xb50]
100662dd:	00 
100662de:	50                   	push   eax
100662df:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
100662e4:	e8 27 e2 02 00       	call   0x10094510
100662e9:	d9 5d cc             	fstp   DWORD PTR [ebp-0x34]
100662ec:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
100662f1:	83 c4 04             	add    esp,0x4
100662f4:	0f 2f 05 94 de 14 10 	comiss xmm0,DWORD PTR ds:0x1014de94
100662fb:	0f 87 39 15 00 00    	ja     0x1006783a
