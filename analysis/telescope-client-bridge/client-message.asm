
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007c9f0 <.text+0x7b9f0>:
1007c9f0:	55                   	push   ebp
1007c9f1:	8b ec                	mov    ebp,esp
1007c9f3:	56                   	push   esi
1007c9f4:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1007c9f7:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1007c9fa:	e8 51 3e 00 00       	call   0x10080850
1007c9ff:	83 c4 08             	add    esp,0x8
1007ca02:	e8 09 40 00 00       	call   0x10080a10
1007ca07:	8b f0                	mov    esi,eax
1007ca09:	e8 02 40 00 00       	call   0x10080a10
1007ca0e:	66 0f 6e c0          	movd   xmm0,eax
1007ca12:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007ca15:	f3 0f 11 05 dc 36 54 	movss  DWORD PTR ds:0x105436dc,xmm0
1007ca1c:	10 
1007ca1d:	e8 ee 3f 00 00       	call   0x10080a10
1007ca22:	66 0f 6e c0          	movd   xmm0,eax
1007ca26:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007ca29:	f3 0f 11 05 e0 36 54 	movss  DWORD PTR ds:0x105436e0,xmm0
1007ca30:	10 
1007ca31:	e8 da 3f 00 00       	call   0x10080a10
1007ca36:	f3 0f 10 0d dc 36 54 	movss  xmm1,DWORD PTR ds:0x105436dc
1007ca3d:	10 
1007ca3e:	f3 0f 10 15 34 ef 13 	movss  xmm2,DWORD PTR ds:0x1013ef34
1007ca45:	10 
1007ca46:	66 0f 6e c0          	movd   xmm0,eax
1007ca4a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007ca4d:	f3 0f 11 05 e4 36 54 	movss  DWORD PTR ds:0x105436e4,xmm0
1007ca54:	10 
1007ca55:	0f 28 c1             	movaps xmm0,xmm1
1007ca58:	f3 0f 58 ca          	addss  xmm1,xmm2
1007ca5c:	f3 0f 5c c2          	subss  xmm0,xmm2
1007ca60:	f3 0f 11 0d f0 36 54 	movss  DWORD PTR ds:0x105436f0,xmm1
1007ca67:	10 
1007ca68:	f3 0f 10 0d e0 36 54 	movss  xmm1,DWORD PTR ds:0x105436e0
1007ca6f:	10 
1007ca70:	f3 0f 11 05 e8 36 54 	movss  DWORD PTR ds:0x105436e8,xmm0
1007ca77:	10 
1007ca78:	0f 28 c1             	movaps xmm0,xmm1
1007ca7b:	f3 0f 5c c2          	subss  xmm0,xmm2
1007ca7f:	f3 0f 58 ca          	addss  xmm1,xmm2
1007ca83:	f3 0f 11 05 ec 36 54 	movss  DWORD PTR ds:0x105436ec,xmm0
1007ca8a:	10 
1007ca8b:	f3 0f 11 0d f4 36 54 	movss  DWORD PTR ds:0x105436f4,xmm1
1007ca92:	10 
1007ca93:	83 fe ff             	cmp    esi,0xffffffff
1007ca96:	75 04                	jne    0x1007ca9c
1007ca98:	33 c0                	xor    eax,eax
1007ca9a:	eb 14                	jmp    0x1007cab0
1007ca9c:	56                   	push   esi
1007ca9d:	c7 05 f8 36 54 10 00 	mov    DWORD PTR ds:0x105436f8,0x0
1007caa4:	00 00 00 
1007caa7:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
1007caad:	83 c4 04             	add    esp,0x4
1007cab0:	f3 0f 10 05 b0 d1 18 	movss  xmm0,DWORD PTR ds:0x1018d1b0
1007cab7:	10 
1007cab8:	a3 d8 36 54 10       	mov    ds:0x105436d8,eax
1007cabd:	b8 01 00 00 00       	mov    eax,0x1
1007cac2:	f3 0f 11 05 10 d2 18 	movss  DWORD PTR ds:0x1018d210,xmm0
1007cac9:	10 
1007caca:	5e                   	pop    esi
1007cacb:	5d                   	pop    ebp
1007cacc:	c3                   	ret
