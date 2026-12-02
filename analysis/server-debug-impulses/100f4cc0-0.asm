
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f4cc0 <.text+0xf3cc0>:
100f4cc0:	55                   	push   ebp
100f4cc1:	8b ec                	mov    ebp,esp
100f4cc3:	83 ec 44             	sub    esp,0x44
100f4cc6:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
100f4ccd:	56                   	push   esi
100f4cce:	8b f1                	mov    esi,ecx
100f4cd0:	74 7e                	je     0x100f4d50
100f4cd2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4cd5:	83 c0 50             	add    eax,0x50
100f4cd8:	50                   	push   eax
100f4cd9:	e8 42 46 02 00       	call   0x10119320
100f4cde:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f4ce3:	f3 0f 10 0d c4 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afec4
100f4cea:	10 
100f4ceb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f4cee:	8d 51 08             	lea    edx,[ecx+0x8]
100f4cf1:	f3 0f 10 58 2c       	movss  xmm3,DWORD PTR [eax+0x2c]
100f4cf6:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100f4cfb:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100f4d00:	8d 45 bc             	lea    eax,[ebp-0x44]
100f4d03:	f3 0f 59 d9          	mulss  xmm3,xmm1
100f4d07:	50                   	push   eax
100f4d08:	f3 0f 59 d1          	mulss  xmm2,xmm1
100f4d0c:	8d 45 f4             	lea    eax,[ebp-0xc]
100f4d0f:	f3 0f 58 5a 04       	addss  xmm3,DWORD PTR [edx+0x4]
100f4d14:	f3 0f 59 c1          	mulss  xmm0,xmm1
100f4d18:	f3 0f 58 52 08       	addss  xmm2,DWORD PTR [edx+0x8]
100f4d1d:	f3 0f 58 02          	addss  xmm0,DWORD PTR [edx]
100f4d21:	f3 0f 11 5d f8       	movss  DWORD PTR [ebp-0x8],xmm3
100f4d26:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
100f4d2b:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100f4d30:	ff b1 9c 01 00 00    	push   DWORD PTR [ecx+0x19c]
100f4d36:	6a 01                	push   0x1
100f4d38:	50                   	push   eax
100f4d39:	52                   	push   edx
100f4d3a:	e8 c1 5a 02 00       	call   0x1011a800
100f4d3f:	8d 45 bc             	lea    eax,[ebp-0x44]
100f4d42:	68 f7 00 00 00       	push   0xf7
100f4d47:	50                   	push   eax
100f4d48:	e8 b3 29 02 00       	call   0x10117700
100f4d4d:	83 c4 20             	add    esp,0x20
100f4d50:	8b 06                	mov    eax,DWORD PTR [esi]
100f4d52:	51                   	push   ecx
100f4d53:	8b ce                	mov    ecx,esi
100f4d55:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100f4d5c:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100f4d63:	ff 50 08             	call   DWORD PTR [eax+0x8]
100f4d66:	5e                   	pop    esi
100f4d67:	8b e5                	mov    esp,ebp
100f4d69:	5d                   	pop    ebp
100f4d6a:	c3                   	ret
