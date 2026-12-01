
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086c90 <.text+0x85c90>:
10086c90:	55                   	push   ebp
10086c91:	8b ec                	mov    ebp,esp
10086c93:	83 ec 68             	sub    esp,0x68
10086c96:	56                   	push   esi
10086c97:	8b f1                	mov    esi,ecx
10086c99:	8b 06                	mov    eax,DWORD PTR [esi]
10086c9b:	ff 50 30             	call   DWORD PTR [eax+0x30]
10086c9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086ca1:	68 54 e9 1b 10       	push   0x101be954
10086ca6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10086cac:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10086cb2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086cb5:	83 c0 08             	add    eax,0x8
10086cb8:	50                   	push   eax
10086cb9:	56                   	push   esi
10086cba:	e8 21 33 09 00       	call   0x10119fe0
10086cbf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086cc2:	c7 45 f4 00 00 40 41 	mov    DWORD PTR [ebp-0xc],0x41400000
10086cc9:	c7 45 f8 00 00 40 41 	mov    DWORD PTR [ebp-0x8],0x41400000
10086cd0:	c7 45 fc 00 00 90 42 	mov    DWORD PTR [ebp-0x4],0x42900000
10086cd7:	c7 80 08 01 00 00 05 	mov    DWORD PTR [eax+0x108],0x5
10086cde:	00 00 00 
10086ce1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086ce4:	c7 45 e8 00 00 40 c1 	mov    DWORD PTR [ebp-0x18],0xc1400000
10086ceb:	c7 45 ec 00 00 40 c1 	mov    DWORD PTR [ebp-0x14],0xc1400000
10086cf2:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10086cf9:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10086d00:	00 00 00 
10086d03:	8d 45 f4             	lea    eax,[ebp-0xc]
10086d06:	50                   	push   eax
10086d07:	8d 45 e8             	lea    eax,[ebp-0x18]
10086d0a:	50                   	push   eax
10086d0b:	ff 76 04             	push   DWORD PTR [esi+0x4]
10086d0e:	e8 1d 33 09 00       	call   0x1011a030
10086d13:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086d16:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086d1b:	f3 0f 10 0d d4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afed4
10086d22:	10 
10086d23:	f3 0f 10 61 08       	movss  xmm4,DWORD PTR [ecx+0x8]
10086d28:	f3 0f 11 65 d0       	movss  DWORD PTR [ebp-0x30],xmm4
10086d2d:	f3 0f 10 69 0c       	movss  xmm5,DWORD PTR [ecx+0xc]
10086d32:	f3 0f 11 6d d4       	movss  DWORD PTR [ebp-0x2c],xmm5
10086d37:	f3 0f 10 71 10       	movss  xmm6,DWORD PTR [ecx+0x10]
10086d3c:	f3 0f 11 75 d8       	movss  DWORD PTR [ebp-0x28],xmm6
10086d41:	f3 0f 10 50 38       	movss  xmm2,DWORD PTR [eax+0x38]
10086d46:	f3 0f 10 58 3c       	movss  xmm3,DWORD PTR [eax+0x3c]
10086d4b:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
10086d50:	8d 45 98             	lea    eax,[ebp-0x68]
10086d53:	f3 0f 59 c1          	mulss  xmm0,xmm1
10086d57:	50                   	push   eax
10086d58:	f3 0f 59 d1          	mulss  xmm2,xmm1
10086d5c:	8d 45 dc             	lea    eax,[ebp-0x24]
10086d5f:	f3 0f 59 d9          	mulss  xmm3,xmm1
10086d63:	f3 0f 5c e0          	subss  xmm4,xmm0
10086d67:	f3 0f 5c ea          	subss  xmm5,xmm2
10086d6b:	f3 0f 5c f3          	subss  xmm6,xmm3
10086d6f:	f3 0f 11 65 dc       	movss  DWORD PTR [ebp-0x24],xmm4
10086d74:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
10086d79:	f3 0f 11 75 e4       	movss  DWORD PTR [ebp-0x1c],xmm6
10086d7e:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10086d84:	6a 00                	push   0x0
10086d86:	50                   	push   eax
10086d87:	8d 45 d0             	lea    eax,[ebp-0x30]
10086d8a:	50                   	push   eax
10086d8b:	e8 70 3a 09 00       	call   0x1011a800
10086d90:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086d93:	83 c4 30             	add    esp,0x30
10086d96:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
10086d9b:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10086da0:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
10086da3:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10086da6:	8b ce                	mov    ecx,esi
10086da8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086dab:	68 10 a6 1a 10       	push   0x101aa610
10086db0:	c7 80 20 01 00 00 00 	mov    DWORD PTR [eax+0x120],0x3fc00000
10086db7:	00 c0 3f 
10086dba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086dbd:	c7 80 1c 01 00 00 cd 	mov    DWORD PTR [eax+0x11c],0x3f4ccccd
10086dc4:	cc 4c 3f 
10086dc7:	e8 44 fe ff ff       	call   0x10086c10
10086dcc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086dcf:	8b ce                	mov    ecx,esi
10086dd1:	c7 86 80 00 00 00 40 	mov    DWORD PTR [esi+0x80],0x10087640
10086dd8:	76 08 10 
10086ddb:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10086de2:	00 00 00 
10086de5:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
10086dec:	03 00 00 
10086def:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x42c80000
10086df6:	00 c8 42 
10086df9:	8b 06                	mov    eax,DWORD PTR [esi]
10086dfb:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
10086e01:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
10086e08:	00 00 00 
10086e0b:	5e                   	pop    esi
10086e0c:	8b e5                	mov    esp,ebp
10086e0e:	5d                   	pop    ebp
10086e0f:	c3                   	ret
