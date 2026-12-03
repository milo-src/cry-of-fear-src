
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10058d20 <.text+0x57d20>:
10058d20:	55                   	push   ebp
10058d21:	8b ec                	mov    ebp,esp
10058d23:	83 ec 0c             	sub    esp,0xc
10058d26:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
10058d29:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10058d2c:	f3 0f 10 20          	movss  xmm4,DWORD PTR [eax]
10058d30:	f3 0f 10 58 04       	movss  xmm3,DWORD PTR [eax+0x4]
10058d35:	f3 0f 10 68 08       	movss  xmm5,DWORD PTR [eax+0x8]
10058d3a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10058d3d:	f3 0f 5c 21          	subss  xmm4,DWORD PTR [ecx]
10058d41:	f3 0f 5c 59 04       	subss  xmm3,DWORD PTR [ecx+0x4]
10058d46:	f3 0f 5c 69 08       	subss  xmm5,DWORD PTR [ecx+0x8]
10058d4b:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
10058d50:	f3 0f 10 30          	movss  xmm6,DWORD PTR [eax]
10058d54:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10058d59:	f3 0f 5c 31          	subss  xmm6,DWORD PTR [ecx]
10058d5d:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10058d60:	f3 0f 5c 51 04       	subss  xmm2,DWORD PTR [ecx+0x4]
10058d65:	f3 0f 5c 41 08       	subss  xmm0,DWORD PTR [ecx+0x8]
10058d6a:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10058d6f:	f3 0f 10 38          	movss  xmm7,DWORD PTR [eax]
10058d73:	f3 0f 11 75 f4       	movss  DWORD PTR [ebp-0xc],xmm6
10058d78:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
10058d7d:	f3 0f 59 f7          	mulss  xmm6,xmm7
10058d81:	f3 0f 59 d1          	mulss  xmm2,xmm1
10058d85:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10058d8a:	f3 0f 58 f2          	addss  xmm6,xmm2
10058d8e:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
10058d93:	f3 0f 59 c2          	mulss  xmm0,xmm2
10058d97:	f3 0f 58 f0          	addss  xmm6,xmm0
10058d9b:	0f 57 c0             	xorps  xmm0,xmm0
10058d9e:	0f 2e f0             	ucomiss xmm6,xmm0
10058da1:	9f                   	lahf
10058da2:	f6 c4 44             	test   ah,0x44
10058da5:	7b 32                	jnp    0x10058dd9
10058da7:	f3 0f 59 d9          	mulss  xmm3,xmm1
10058dab:	8d 45 f4             	lea    eax,[ebp-0xc]
10058dae:	f3 0f 59 e7          	mulss  xmm4,xmm7
10058db2:	f3 0f 59 ea          	mulss  xmm5,xmm2
10058db6:	f3 0f 58 dc          	addss  xmm3,xmm4
10058dba:	ff 75 18             	push   DWORD PTR [ebp+0x18]
10058dbd:	50                   	push   eax
10058dbe:	51                   	push   ecx
10058dbf:	f3 0f 58 dd          	addss  xmm3,xmm5
10058dc3:	f3 0f 5e de          	divss  xmm3,xmm6
10058dc7:	f3 0f 11 1c 24       	movss  DWORD PTR [esp],xmm3
10058dcc:	51                   	push   ecx
10058dcd:	e8 9e b9 03 00       	call   0x10094770
10058dd2:	83 c4 10             	add    esp,0x10
10058dd5:	8b e5                	mov    esp,ebp
10058dd7:	5d                   	pop    ebp
10058dd8:	c3                   	ret
10058dd9:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
10058ddc:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
10058de2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10058de9:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10058df0:	8b e5                	mov    esp,ebp
10058df2:	5d                   	pop    ebp
10058df3:	c3                   	ret
