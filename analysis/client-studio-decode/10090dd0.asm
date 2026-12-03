
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090dd0 <.text+0x8fdd0>:
10090dd0:	55                   	push   ebp
10090dd1:	8b ec                	mov    ebp,esp
10090dd3:	83 ec 20             	sub    esp,0x20
10090dd6:	56                   	push   esi
10090dd7:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090dda:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10090ddf:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090de2:	f2 0f 59 05 00 c7 13 	mulsd  xmm0,QWORD PTR ds:0x1013c700
10090de9:	10 
10090dea:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090dee:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090df1:	f2 0f 11 45 e8       	movsd  QWORD PTR [ebp-0x18],xmm0
10090df6:	e8 25 75 06 00       	call   0x100f8320
10090dfb:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090dff:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10090e04:	f2 0f 10 45 e8       	movsd  xmm0,QWORD PTR [ebp-0x18]
10090e09:	e8 52 73 06 00       	call   0x100f8160
10090e0e:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090e12:	f3 0f 11 45 08       	movss  DWORD PTR [ebp+0x8],xmm0
10090e17:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
10090e1c:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090e1f:	f2 0f 59 05 00 c7 13 	mulsd  xmm0,QWORD PTR ds:0x1013c700
10090e26:	10 
10090e27:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090e2b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090e2e:	f2 0f 11 45 f0       	movsd  QWORD PTR [ebp-0x10],xmm0
10090e33:	e8 e8 74 06 00       	call   0x100f8320
10090e38:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090e3c:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
10090e41:	f2 0f 10 45 f0       	movsd  xmm0,QWORD PTR [ebp-0x10]
10090e46:	e8 15 73 06 00       	call   0x100f8160
10090e4b:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090e4f:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10090e54:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10090e58:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090e5b:	f2 0f 59 05 00 c7 13 	mulsd  xmm0,QWORD PTR ds:0x1013c700
10090e62:	10 
10090e63:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10090e67:	0f 5a c0             	cvtps2pd xmm0,xmm0
10090e6a:	f2 0f 11 45 e0       	movsd  QWORD PTR [ebp-0x20],xmm0
10090e6f:	e8 ac 74 06 00       	call   0x100f8320
10090e74:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10090e78:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10090e7d:	f2 0f 10 45 e0       	movsd  xmm0,QWORD PTR [ebp-0x20]
10090e82:	e8 d9 72 06 00       	call   0x100f8160
10090e87:	f3 0f 10 75 f8       	movss  xmm6,DWORD PTR [ebp-0x8]
10090e8c:	0f 57 e4             	xorps  xmm4,xmm4
10090e8f:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10090e92:	0f 28 de             	movaps xmm3,xmm6
10090e95:	f3 0f 59 5d f4       	mulss  xmm3,DWORD PTR [ebp-0xc]
10090e9a:	5e                   	pop    esi
10090e9b:	f3 0f 59 75 ec       	mulss  xmm6,DWORD PTR [ebp-0x14]
10090ea0:	f2 0f 5a e0          	cvtsd2ss xmm4,xmm0
10090ea4:	0f 28 cb             	movaps xmm1,xmm3
10090ea7:	f3 0f 59 5d fc       	mulss  xmm3,DWORD PTR [ebp-0x4]
10090eac:	f3 0f 59 4d 08       	mulss  xmm1,DWORD PTR [ebp+0x8]
10090eb1:	0f 28 d4             	movaps xmm2,xmm4
10090eb4:	f3 0f 59 55 ec       	mulss  xmm2,DWORD PTR [ebp-0x14]
10090eb9:	f3 0f 59 65 f4       	mulss  xmm4,DWORD PTR [ebp-0xc]
10090ebe:	0f 28 c2             	movaps xmm0,xmm2
10090ec1:	f3 0f 59 55 08       	mulss  xmm2,DWORD PTR [ebp+0x8]
10090ec6:	f3 0f 59 45 fc       	mulss  xmm0,DWORD PTR [ebp-0x4]
10090ecb:	f3 0f 58 d3          	addss  xmm2,xmm3
10090ecf:	f3 0f 5c c8          	subss  xmm1,xmm0
10090ed3:	0f 28 c6             	movaps xmm0,xmm6
10090ed6:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
10090edb:	f3 0f 59 75 fc       	mulss  xmm6,DWORD PTR [ebp-0x4]
10090ee0:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
10090ee4:	0f 28 cc             	movaps xmm1,xmm4
10090ee7:	f3 0f 59 4d fc       	mulss  xmm1,DWORD PTR [ebp-0x4]
10090eec:	f3 0f 59 65 08       	mulss  xmm4,DWORD PTR [ebp+0x8]
10090ef1:	f3 0f 5c c8          	subss  xmm1,xmm0
10090ef5:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
10090efa:	f3 0f 58 f4          	addss  xmm6,xmm4
10090efe:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10090f03:	f3 0f 11 70 0c       	movss  DWORD PTR [eax+0xc],xmm6
10090f08:	8b e5                	mov    esp,ebp
10090f0a:	5d                   	pop    ebp
10090f0b:	c3                   	ret
