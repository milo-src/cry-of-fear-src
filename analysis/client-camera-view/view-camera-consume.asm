
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100afe25 <.text+0xaee25>:
100afe25:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
100afe2c:	74 65                	je     0x100afe93
100afe2e:	80 3d b3 2b 54 10 00 	cmp    BYTE PTR ds:0x10542bb3,0x0
100afe35:	74 5c                	je     0x100afe93
100afe37:	80 3d a3 e4 4c 10 00 	cmp    BYTE PTR ds:0x104ce4a3,0x0
100afe3e:	75 5c                	jne    0x100afe9c
100afe40:	f3 0f 10 05 24 03 55 	movss  xmm0,DWORD PTR ds:0x10550324
100afe47:	10 
100afe48:	c7 05 c8 2b 54 10 00 	mov    DWORD PTR ds:0x10542bc8,0x0
100afe4f:	00 00 00 
100afe52:	f3 0f 11 06          	movss  DWORD PTR [esi],xmm0
100afe56:	f3 0f 10 05 28 03 55 	movss  xmm0,DWORD PTR ds:0x10550328
100afe5d:	10 
100afe5e:	f3 0f 11 46 04       	movss  DWORD PTR [esi+0x4],xmm0
100afe63:	f3 0f 10 05 2c 03 55 	movss  xmm0,DWORD PTR ds:0x1055032c
100afe6a:	10 
100afe6b:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
100afe70:	f3 0f 10 05 3c 03 55 	movss  xmm0,DWORD PTR ds:0x1055033c
100afe77:	10 
100afe78:	f3 0f 11 01          	movss  DWORD PTR [ecx],xmm0
100afe7c:	f3 0f 10 05 40 03 55 	movss  xmm0,DWORD PTR ds:0x10550340
100afe83:	10 
100afe84:	f3 0f 11 46 10       	movss  DWORD PTR [esi+0x10],xmm0
100afe89:	f3 0f 10 05 44 03 55 	movss  xmm0,DWORD PTR ds:0x10550344
100afe90:	10 
100afe91:	eb 38                	jmp    0x100afecb
100afe93:	80 3d a3 e4 4c 10 00 	cmp    BYTE PTR ds:0x104ce4a3,0x0
100afe9a:	74 4e                	je     0x100afeea
100afe9c:	f3 0f 10 05 3c 03 55 	movss  xmm0,DWORD PTR ds:0x1055033c
100afea3:	10 
100afea4:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100afea8:	f3 0f 11 01          	movss  DWORD PTR [ecx],xmm0
100afeac:	f3 0f 10 05 40 03 55 	movss  xmm0,DWORD PTR ds:0x10550340
100afeb3:	10 
100afeb4:	f3 0f 58 46 10       	addss  xmm0,DWORD PTR [esi+0x10]
100afeb9:	f3 0f 11 46 10       	movss  DWORD PTR [esi+0x10],xmm0
100afebe:	f3 0f 10 05 44 03 55 	movss  xmm0,DWORD PTR ds:0x10550344
100afec5:	10 
100afec6:	f3 0f 58 46 14       	addss  xmm0,DWORD PTR [esi+0x14]
100afecb:	f3 0f 11 46 14       	movss  DWORD PTR [esi+0x14],xmm0
100afed0:	80 3d 14 95 55 10 00 	cmp    BYTE PTR ds:0x10559514,0x0
100afed7:	75 11                	jne    0x100afeea
100afed9:	51                   	push   ecx
100afeda:	c6 05 14 95 55 10 01 	mov    BYTE PTR ds:0x10559514,0x1
100afee1:	ff 15 94 26 1b 10    	call   DWORD PTR ds:0x101b2694
100afee7:	83 c4 04             	add    esp,0x4
100afeea:	f2 0f 10 0d 30 a6 15 	movsd  xmm1,QWORD PTR ds:0x1015a630
100afef1:	10 
100afef2:	c7 05 c8 2b 54 10 00 	mov    DWORD PTR ds:0x10542bc8,0x0
100afef9:	00 00 00 
