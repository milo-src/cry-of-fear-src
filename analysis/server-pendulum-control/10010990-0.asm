
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010990 <.text+0xf990>:
10010990:	55                   	push   ebp
10010991:	8b ec                	mov    ebp,esp
10010993:	56                   	push   esi
10010994:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10010997:	8b f1                	mov    esi,ecx
10010999:	e8 b2 79 00 00       	call   0x10018350
1001099e:	85 c0                	test   eax,eax
100109a0:	0f 84 17 01 00 00    	je     0x10010abd
100109a6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100109a9:	0f 57 c0             	xorps  xmm0,xmm0
100109ac:	f3 0f 10 89 fc 01 00 	movss  xmm1,DWORD PTR [ecx+0x1fc]
100109b3:	00 
100109b4:	0f 2e c8             	ucomiss xmm1,xmm0
100109b7:	9f                   	lahf
100109b8:	f6 c4 44             	test   ah,0x44
100109bb:	0f 8b cd 00 00 00    	jnp    0x10010a8e
100109c1:	8b 91 a4 01 00 00    	mov    edx,DWORD PTR [ecx+0x1a4]
100109c7:	f6 c2 10             	test   dl,0x10
100109ca:	74 78                	je     0x10010a44
100109cc:	8d 86 00 01 00 00    	lea    eax,[esi+0x100]
100109d2:	50                   	push   eax
100109d3:	8d 41 50             	lea    eax,[ecx+0x50]
100109d6:	50                   	push   eax
100109d7:	52                   	push   edx
100109d8:	e8 e3 13 0f 00       	call   0x10101dc0
100109dd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100109e0:	8b c4                	mov    eax,esp
100109e2:	f3 0f 10 9e ec 00 00 	movss  xmm3,DWORD PTR [esi+0xec]
100109e9:	00 
100109ea:	56                   	push   esi
100109eb:	d9 5d 10             	fstp   DWORD PTR [ebp+0x10]
100109ee:	f3 0f 10 51 48       	movss  xmm2,DWORD PTR [ecx+0x48]
100109f3:	f3 0f 10 49 4c       	movss  xmm1,DWORD PTR [ecx+0x4c]
100109f8:	f3 0f 10 41 44       	movss  xmm0,DWORD PTR [ecx+0x44]
100109fd:	f3 0f 59 d3          	mulss  xmm2,xmm3
10010a01:	f3 0f 59 cb          	mulss  xmm1,xmm3
10010a05:	f3 0f 59 c3          	mulss  xmm0,xmm3
10010a09:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
10010a0e:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10010a13:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10010a17:	e8 74 41 0b 00       	call   0x100c4b90
10010a1c:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10010a21:	83 c4 0c             	add    esp,0xc
10010a24:	f3 0f 5e 86 ec 00 00 	divss  xmm0,DWORD PTR [esi+0xec]
10010a2b:	00 
10010a2c:	8b 06                	mov    eax,DWORD PTR [esi]
10010a2e:	8b ce                	mov    ecx,esi
10010a30:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10010a35:	ff 50 08             	call   DWORD PTR [eax+0x8]
10010a38:	c7 46 78 00 1d 01 10 	mov    DWORD PTR [esi+0x78],0x10011d00
10010a3f:	5e                   	pop    esi
10010a40:	5d                   	pop    ebp
10010a41:	c2 10 00             	ret    0x10
10010a44:	c7 81 fc 01 00 00 00 	mov    DWORD PTR [ecx+0x1fc],0x0
10010a4b:	00 00 00 
10010a4e:	8b ce                	mov    ecx,esi
10010a50:	e8 7b 70 00 00       	call   0x10017ad0
10010a55:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
10010a5c:	10 
10010a5d:	83 ec 0c             	sub    esp,0xc
10010a60:	8b c4                	mov    eax,esp
10010a62:	56                   	push   esi
10010a63:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10010a67:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
10010a6e:	10 
10010a6f:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10010a74:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
10010a7b:	10 
10010a7c:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10010a81:	e8 0a 41 0b 00       	call   0x100c4b90
10010a86:	83 c4 10             	add    esp,0x10
10010a89:	5e                   	pop    esi
10010a8a:	5d                   	pop    ebp
10010a8b:	c2 10 00             	ret    0x10
10010a8e:	8b 06                	mov    eax,DWORD PTR [esi]
10010a90:	51                   	push   ecx
10010a91:	8b ce                	mov    ecx,esi
10010a93:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10010a9a:	ff 50 08             	call   DWORD PTR [eax+0x8]
10010a9d:	c7 46 78 80 1d 01 10 	mov    DWORD PTR [esi+0x78],0x10011d80
10010aa4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10010aa9:	8b 00                	mov    eax,DWORD PTR [eax]
10010aab:	89 86 e4 00 00 00    	mov    DWORD PTR [esi+0xe4],eax
10010ab1:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
10010ab7:	89 86 f0 00 00 00    	mov    DWORD PTR [esi+0xf0],eax
10010abd:	5e                   	pop    esi
10010abe:	5d                   	pop    ebp
10010abf:	c2 10 00             	ret    0x10
