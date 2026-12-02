
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090c30 <.text+0x8fc30>:
10090c30:	55                   	push   ebp
10090c31:	8b ec                	mov    ebp,esp
10090c33:	83 ec 1c             	sub    esp,0x1c
10090c36:	56                   	push   esi
10090c37:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090c3a:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
10090c3f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090c42:	f2 0f 59 05 f0 e3 13 	mulsd  xmm0,QWORD PTR ds:0x1013e3f0
10090c49:	10 
10090c4a:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090c4e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090c51:	f2 0f 11 45 ec       	movsd  QWORD PTR [ebp-0x14],xmm0
10090c56:	e8 c5 76 06 00       	call   0x100f8320
10090c5b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090c5f:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
10090c64:	f2 0f 10 45 ec       	movsd  xmm0,QWORD PTR [ebp-0x14]
10090c69:	e8 f2 74 06 00       	call   0x100f8160
10090c6e:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090c72:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10090c77:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10090c7b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090c7e:	f2 0f 59 05 f0 e3 13 	mulsd  xmm0,QWORD PTR ds:0x1013e3f0
10090c85:	10 
10090c86:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090c8a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090c8d:	f2 0f 11 45 ec       	movsd  QWORD PTR [ebp-0x14],xmm0
10090c92:	e8 89 76 06 00       	call   0x100f8320
10090c97:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090c9b:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10090ca0:	f2 0f 10 45 ec       	movsd  xmm0,QWORD PTR [ebp-0x14]
10090ca5:	e8 b6 74 06 00       	call   0x100f8160
10090caa:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090cae:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10090cb3:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10090cb8:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090cbb:	f2 0f 59 05 f0 e3 13 	mulsd  xmm0,QWORD PTR ds:0x1013e3f0
10090cc2:	10 
10090cc3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090cc7:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090cca:	f2 0f 11 45 e4       	movsd  QWORD PTR [ebp-0x1c],xmm0
10090ccf:	e8 4c 76 06 00       	call   0x100f8320
10090cd4:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090cd8:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10090cdd:	f2 0f 10 45 e4       	movsd  xmm0,QWORD PTR [ebp-0x1c]
10090ce2:	e8 79 74 06 00       	call   0x100f8160
10090ce7:	f3 0f 10 7d f8       	movss  xmm7,DWORD PTR [ebp-0x8]
10090cec:	0f 57 e4             	xorps  xmm4,xmm4
10090cef:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10090cf2:	f3 0f 10 6d f0       	movss  xmm5,DWORD PTR [ebp-0x10]
10090cf7:	f3 0f 10 75 f4       	movss  xmm6,DWORD PTR [ebp-0xc]
10090cfc:	0f 28 d5             	movaps xmm2,xmm5
10090cff:	f2 0f 5a e0          	cvtsd2ss xmm4,xmm0
10090d03:	0f 28 c7             	movaps xmm0,xmm7
10090d06:	f3 0f 59 d6          	mulss  xmm2,xmm6
10090d0a:	f3 0f 59 45 fc       	mulss  xmm0,DWORD PTR [ebp-0x4]
10090d0f:	0f 28 ca             	movaps xmm1,xmm2
10090d12:	f3 0f 59 55 08       	mulss  xmm2,DWORD PTR [ebp+0x8]
10090d17:	f3 0f 59 4d fc       	mulss  xmm1,DWORD PTR [ebp-0x4]
10090d1c:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10090d20:	0f 28 c7             	movaps xmm0,xmm7
10090d23:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
10090d28:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
10090d2d:	0f 28 c6             	movaps xmm0,xmm6
10090d30:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
10090d37:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
10090d3c:	0f 28 c4             	movaps xmm0,xmm4
10090d3f:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
10090d44:	f3 0f 5c c8          	subss  xmm1,xmm0
10090d48:	0f 28 c4             	movaps xmm0,xmm4
10090d4b:	f3 0f 59 45 fc       	mulss  xmm0,DWORD PTR [ebp-0x4]
10090d50:	f3 0f 58 d0          	addss  xmm2,xmm0
10090d54:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10090d59:	0f 28 c5             	movaps xmm0,xmm5
10090d5c:	f3 0f 59 c7          	mulss  xmm0,xmm7
10090d60:	f3 0f 11 50 14       	movss  DWORD PTR [eax+0x14],xmm2
10090d65:	0f 28 d4             	movaps xmm2,xmm4
10090d68:	f3 0f 59 d6          	mulss  xmm2,xmm6
10090d6c:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
10090d71:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10090d76:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
10090d7d:	0f 28 ca             	movaps xmm1,xmm2
10090d80:	f3 0f 59 4d fc       	mulss  xmm1,DWORD PTR [ebp-0x4]
10090d85:	f3 0f 59 55 08       	mulss  xmm2,DWORD PTR [ebp+0x8]
10090d8a:	f3 0f 59 c5          	mulss  xmm0,xmm5
10090d8e:	f3 0f 59 6d fc       	mulss  xmm5,DWORD PTR [ebp-0x4]
10090d93:	f3 0f 5c c8          	subss  xmm1,xmm0
10090d97:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10090d9c:	f3 0f 5c d5          	subss  xmm2,xmm5
10090da0:	f3 0f 59 e7          	mulss  xmm4,xmm7
10090da4:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
10090dab:	c7 40 1c 00 00 00 00 	mov    DWORD PTR [eax+0x1c],0x0
10090db2:	c7 40 2c 00 00 00 00 	mov    DWORD PTR [eax+0x2c],0x0
10090db9:	f3 0f 11 60 28       	movss  DWORD PTR [eax+0x28],xmm4
10090dbe:	f3 0f 11 50 18       	movss  DWORD PTR [eax+0x18],xmm2
10090dc3:	5e                   	pop    esi
10090dc4:	8b e5                	mov    esp,ebp
10090dc6:	5d                   	pop    ebp
10090dc7:	c3                   	ret
