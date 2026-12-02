
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100afc08 <.text+0xaec08>:
100afc08:	a1 d8 36 54 10       	mov    eax,ds:0x105436d8
100afc0d:	83 c4 0c             	add    esp,0xc
100afc10:	85 c0                	test   eax,eax
100afc12:	0f 84 7b 01 00 00    	je     0x100afd93
100afc18:	8b 80 48 0b 00 00    	mov    eax,DWORD PTR [eax+0xb48]
100afc1e:	89 06                	mov    DWORD PTR [esi],eax
100afc20:	a1 d8 36 54 10       	mov    eax,ds:0x105436d8
100afc25:	8b 80 4c 0b 00 00    	mov    eax,DWORD PTR [eax+0xb4c]
100afc2b:	89 46 04             	mov    DWORD PTR [esi+0x4],eax
100afc2e:	a1 d8 36 54 10       	mov    eax,ds:0x105436d8
100afc33:	8b 80 50 0b 00 00    	mov    eax,DWORD PTR [eax+0xb50]
100afc39:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100afc3c:	83 3d f8 36 54 10 00 	cmp    DWORD PTR ds:0x105436f8,0x0
100afc43:	0f 85 4a 01 00 00    	jne    0x100afd93
100afc49:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
100afc4e:	8d 44 24 2c          	lea    eax,[esp+0x2c]
100afc52:	6a 00                	push   0x0
100afc54:	50                   	push   eax
100afc55:	f3 0f 11 44 24 48    	movss  DWORD PTR [esp+0x48],xmm0
100afc5b:	8d 44 24 6c          	lea    eax,[esp+0x6c]
100afc5f:	f3 0f 10 46 10       	movss  xmm0,DWORD PTR [esi+0x10]
100afc64:	50                   	push   eax
100afc65:	f3 0f 11 44 24 50    	movss  DWORD PTR [esp+0x50],xmm0
100afc6b:	8d 44 24 4c          	lea    eax,[esp+0x4c]
100afc6f:	f3 0f 10 46 14       	movss  xmm0,DWORD PTR [esi+0x14]
100afc74:	50                   	push   eax
100afc75:	f3 0f 11 44 24 58    	movss  DWORD PTR [esp+0x58],xmm0
100afc7b:	ff 15 68 26 1b 10    	call   DWORD PTR ds:0x101b2668
100afc81:	a1 d8 36 54 10       	mov    eax,ds:0x105436d8
100afc86:	f3 0f 10 74 24 74    	movss  xmm6,DWORD PTR [esp+0x74]
100afc8c:	f3 0f 10 15 a0 de 14 	movss  xmm2,DWORD PTR ds:0x1014dea0
100afc93:	10 
100afc94:	0f 28 ce             	movaps xmm1,xmm6
100afc97:	f3 0f 10 6c 24 78    	movss  xmm5,DWORD PTR [esp+0x78]
100afc9d:	f3 0f 10 64 24 7c    	movss  xmm4,DWORD PTR [esp+0x7c]
100afca3:	0f 28 c5             	movaps xmm0,xmm5
100afca6:	f3 0f 59 ca          	mulss  xmm1,xmm2
100afcaa:	0f 28 dc             	movaps xmm3,xmm4
100afcad:	6a ff                	push   0xffffffff
100afcaf:	f3 0f 59 c2          	mulss  xmm0,xmm2
100afcb3:	6a 01                	push   0x1
100afcb5:	f3 0f 59 da          	mulss  xmm3,xmm2
100afcb9:	6a 00                	push   0x0
100afcbb:	f3 0f 10 90 48 0b 00 	movss  xmm2,DWORD PTR [eax+0xb48]
100afcc2:	00 
100afcc3:	f3 0f 58 d1          	addss  xmm2,xmm1
100afcc7:	f3 0f 10 88 4c 0b 00 	movss  xmm1,DWORD PTR [eax+0xb4c]
100afcce:	00 
100afccf:	f3 0f 58 c8          	addss  xmm1,xmm0
100afcd3:	f3 0f 10 80 50 0b 00 	movss  xmm0,DWORD PTR [eax+0xb50]
100afcda:	00 
100afcdb:	f3 0f 58 c3          	addss  xmm0,xmm3
100afcdf:	f3 0f 11 54 24 74    	movss  DWORD PTR [esp+0x74],xmm2
100afce5:	f3 0f 11 4c 24 78    	movss  DWORD PTR [esp+0x78],xmm1
100afceb:	f3 0f 11 44 24 7c    	movss  DWORD PTR [esp+0x7c],xmm0
100afcf1:	f3 0f 10 05 10 a3 14 	movss  xmm0,DWORD PTR ds:0x1014a310
100afcf8:	10 
100afcf9:	f3 0f 10 88 4c 0b 00 	movss  xmm1,DWORD PTR [eax+0xb4c]
100afd00:	00 
100afd01:	f3 0f 59 f0          	mulss  xmm6,xmm0
100afd05:	f3 0f 59 e8          	mulss  xmm5,xmm0
100afd09:	f3 0f 58 b0 48 0b 00 	addss  xmm6,DWORD PTR [eax+0xb48]
100afd10:	00 
100afd11:	f3 0f 59 e0          	mulss  xmm4,xmm0
100afd15:	f3 0f 10 80 50 0b 00 	movss  xmm0,DWORD PTR [eax+0xb50]
100afd1c:	00 
100afd1d:	f3 0f 58 cd          	addss  xmm1,xmm5
100afd21:	8d 44 24 74          	lea    eax,[esp+0x74]
100afd25:	f3 0f 58 c4          	addss  xmm0,xmm4
100afd29:	f3 0f 11 74 24 34    	movss  DWORD PTR [esp+0x34],xmm6
100afd2f:	50                   	push   eax
100afd30:	8d 44 24 38          	lea    eax,[esp+0x38]
100afd34:	50                   	push   eax
100afd35:	f3 0f 11 4c 24 40    	movss  DWORD PTR [esp+0x40],xmm1
100afd3b:	f3 0f 11 44 24 44    	movss  DWORD PTR [esp+0x44],xmm0
100afd41:	ff 15 f4 26 1b 10    	call   DWORD PTR ds:0x101b26f4
100afd47:	83 c4 24             	add    esp,0x24
100afd4a:	8b 40 30             	mov    eax,DWORD PTR [eax+0x30]
100afd4d:	85 c0                	test   eax,eax
100afd4f:	74 42                	je     0x100afd93
100afd51:	50                   	push   eax
100afd52:	e8 d9 2f f6 ff       	call   0x10012d30
100afd57:	50                   	push   eax
100afd58:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
100afd5e:	83 c4 08             	add    esp,0x8
100afd61:	85 c0                	test   eax,eax
100afd63:	74 2e                	je     0x100afd93
100afd65:	66 83 b8 ea 02 00 00 	cmp    WORD PTR [eax+0x2ea],0x4
100afd6c:	04 
100afd6d:	75 24                	jne    0x100afd93
100afd6f:	81 b8 04 03 00 00 a2 	cmp    DWORD PTR [eax+0x304],0xa2
100afd76:	00 00 00 
100afd79:	75 18                	jne    0x100afd93
100afd7b:	68 c0 a4 15 10       	push   0x1015a4c0
100afd80:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
100afd86:	83 c4 04             	add    esp,0x4
100afd89:	c7 05 f8 36 54 10 01 	mov    DWORD PTR ds:0x105436f8,0x1
100afd90:	00 00 00 
