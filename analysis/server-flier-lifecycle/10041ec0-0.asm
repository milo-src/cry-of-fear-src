
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041ec0 <.text+0x40ec0>:
10041ec0:	53                   	push   ebx
10041ec1:	8b dc                	mov    ebx,esp
10041ec3:	83 ec 08             	sub    esp,0x8
10041ec6:	83 e4 f0             	and    esp,0xfffffff0
10041ec9:	83 c4 04             	add    esp,0x4
10041ecc:	55                   	push   ebp
10041ecd:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10041ed0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10041ed4:	8b ec                	mov    ebp,esp
10041ed6:	83 ec 3c             	sub    esp,0x3c
10041ed9:	56                   	push   esi
10041eda:	8b f1                	mov    esi,ecx
10041edc:	8b 06                	mov    eax,DWORD PTR [esi]
10041ede:	ff 50 30             	call   DWORD PTR [eax+0x30]
10041ee1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041ee4:	68 c8 fd 1a 10       	push   0x101afdc8
10041ee9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10041eef:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10041ef5:	8d 45 f4             	lea    eax,[ebp-0xc]
10041ef8:	c7 45 f4 00 00 40 41 	mov    DWORD PTR [ebp-0xc],0x41400000
10041eff:	50                   	push   eax
10041f00:	8d 45 e8             	lea    eax,[ebp-0x18]
10041f03:	c7 45 f8 00 00 40 41 	mov    DWORD PTR [ebp-0x8],0x41400000
10041f0a:	50                   	push   eax
10041f0b:	ff 76 04             	push   DWORD PTR [esi+0x4]
10041f0e:	0f 57 c0             	xorps  xmm0,xmm0
10041f11:	c7 45 fc 00 00 90 42 	mov    DWORD PTR [ebp-0x4],0x42900000
10041f18:	c7 45 e8 00 00 40 c1 	mov    DWORD PTR [ebp-0x18],0xc1400000
10041f1f:	c7 45 ec 00 00 40 c1 	mov    DWORD PTR [ebp-0x14],0xc1400000
10041f26:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
10041f2a:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10041f31:	e8 fa 80 0d 00       	call   0x1011a030
10041f36:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041f39:	83 c4 14             	add    esp,0x14
10041f3c:	c7 45 f0 00 00 00 c0 	mov    DWORD PTR [ebp-0x10],0xc0000000
10041f43:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10041f4a:	00 00 00 
10041f4d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041f50:	c7 80 08 01 00 00 05 	mov    DWORD PTR [eax+0x108],0x5
10041f57:	00 00 00 
10041f5a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041f5d:	83 88 a8 01 00 00 01 	or     DWORD PTR [eax+0x1a8],0x1
10041f64:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041f67:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
10041f6e:	00 00 00 
10041f71:	f3 0f 10 05 c8 67 22 	movss  xmm0,DWORD PTR ds:0x102267c8
10041f78:	10 
10041f79:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
10041f80:	00 
10041f81:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041f84:	0f 28 45 d0          	movaps xmm0,XMMWORD PTR [ebp-0x30]
10041f88:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
10041f8b:	0f 14 c0             	unpcklps xmm0,xmm0
10041f8e:	66 0f d6 81 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm0
10041f95:	00 
10041f96:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
10041f9c:	8b ce                	mov    ecx,esi
10041f9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041fa1:	c7 86 08 02 00 00 33 	mov    DWORD PTR [esi+0x208],0xbf333333
10041fa8:	33 33 bf 
10041fab:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10041fb2:	00 00 00 
10041fb5:	c7 80 60 01 00 00 65 	mov    DWORD PTR [eax+0x160],0x65
10041fbc:	00 00 00 
10041fbf:	8b 06                	mov    eax,DWORD PTR [esi]
10041fc1:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
10041fc7:	5e                   	pop    esi
10041fc8:	8b e5                	mov    esp,ebp
10041fca:	5d                   	pop    ebp
10041fcb:	8b e3                	mov    esp,ebx
10041fcd:	5b                   	pop    ebx
10041fce:	c3                   	ret
