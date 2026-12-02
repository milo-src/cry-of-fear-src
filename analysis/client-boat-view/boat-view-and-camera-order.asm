
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100afd93 <.text+0xaed93>:
100afd93:	83 3d bc 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bbc,0x0
100afd9a:	0f 84 82 00 00 00    	je     0x100afe22
100afda0:	f3 0f 10 15 d0 58 54 	movss  xmm2,DWORD PTR ds:0x105458d0
100afda7:	10 
100afda8:	0f 57 c9             	xorps  xmm1,xmm1
100afdab:	0f 2e d1             	ucomiss xmm2,xmm1
100afdae:	9f                   	lahf
100afdaf:	f6 c4 44             	test   ah,0x44
100afdb2:	7a 22                	jp     0x100afdd6
100afdb4:	f3 0f 10 05 d4 58 54 	movss  xmm0,DWORD PTR ds:0x105458d4
100afdbb:	10 
100afdbc:	0f 2e c1             	ucomiss xmm0,xmm1
100afdbf:	9f                   	lahf
100afdc0:	f6 c4 44             	test   ah,0x44
100afdc3:	7a 11                	jp     0x100afdd6
100afdc5:	f3 0f 10 05 d8 58 54 	movss  xmm0,DWORD PTR ds:0x105458d8
100afdcc:	10 
100afdcd:	0f 2e c1             	ucomiss xmm0,xmm1
100afdd0:	9f                   	lahf
100afdd1:	f6 c4 44             	test   ah,0x44
100afdd4:	7b 4c                	jnp    0x100afe22
100afdd6:	f3 0f 11 16          	movss  DWORD PTR [esi],xmm2
100afdda:	8d 4e 0c             	lea    ecx,[esi+0xc]
100afddd:	f3 0f 10 05 d4 58 54 	movss  xmm0,DWORD PTR ds:0x105458d4
100afde4:	10 
100afde5:	f3 0f 11 46 04       	movss  DWORD PTR [esi+0x4],xmm0
100afdea:	f3 0f 10 05 d8 58 54 	movss  xmm0,DWORD PTR ds:0x105458d8
100afdf1:	10 
100afdf2:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
100afdf7:	a1 bc 2b 54 10       	mov    eax,ds:0x10542bbc
100afdfc:	8b 80 cc 02 00 00    	mov    eax,DWORD PTR [eax+0x2cc]
100afe02:	89 01                	mov    DWORD PTR [ecx],eax
100afe04:	a1 bc 2b 54 10       	mov    eax,ds:0x10542bbc
100afe09:	8b 80 d0 02 00 00    	mov    eax,DWORD PTR [eax+0x2d0]
100afe0f:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
100afe12:	a1 bc 2b 54 10       	mov    eax,ds:0x10542bbc
100afe17:	8b 80 d4 02 00 00    	mov    eax,DWORD PTR [eax+0x2d4]
100afe1d:	89 46 14             	mov    DWORD PTR [esi+0x14],eax
100afe20:	eb 03                	jmp    0x100afe25
100afe22:	8d 4e 0c             	lea    ecx,[esi+0xc]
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
