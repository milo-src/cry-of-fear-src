
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024e00 <.text+0x23e00>:
10024e00:	53                   	push   ebx
10024e01:	8b dc                	mov    ebx,esp
10024e03:	83 ec 08             	sub    esp,0x8
10024e06:	83 e4 f0             	and    esp,0xfffffff0
10024e09:	83 c4 04             	add    esp,0x4
10024e0c:	55                   	push   ebp
10024e0d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10024e10:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10024e14:	8b ec                	mov    ebp,esp
10024e16:	83 ec 3c             	sub    esp,0x3c
10024e19:	56                   	push   esi
10024e1a:	8b f1                	mov    esi,ecx
10024e1c:	8b 06                	mov    eax,DWORD PTR [esi]
10024e1e:	ff 50 30             	call   DWORD PTR [eax+0x30]
10024e21:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10024e24:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
10024e2a:	85 d2                	test   edx,edx
10024e2c:	74 10                	je     0x10024e3e
10024e2e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024e33:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10024e39:	03 c2                	add    eax,edx
10024e3b:	50                   	push   eax
10024e3c:	eb 05                	jmp    0x10024e43
10024e3e:	68 68 af 1a 10       	push   0x101aaf68
10024e43:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10024e49:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10024e4f:	83 c4 08             	add    esp,0x8
10024e52:	68 80 af 1a 10       	push   0x101aaf80
10024e57:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10024e5d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10024e60:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
10024e65:	c7 45 f8 00 00 90 42 	mov    DWORD PTR [ebp-0x8],0x42900000
10024e6c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
10024e73:	66 0f 6e c0          	movd   xmm0,eax
10024e77:	f7 d8                	neg    eax
10024e79:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10024e7c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10024e81:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10024e86:	66 0f 6e c0          	movd   xmm0,eax
10024e8a:	8d 45 f0             	lea    eax,[ebp-0x10]
10024e8d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10024e90:	50                   	push   eax
10024e91:	8d 45 e4             	lea    eax,[ebp-0x1c]
10024e94:	50                   	push   eax
10024e95:	ff 76 04             	push   DWORD PTR [esi+0x4]
10024e98:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
10024e9d:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10024ea2:	0f 57 c0             	xorps  xmm0,xmm0
10024ea5:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
10024ea9:	e8 82 51 0f 00       	call   0x1011a030
10024eae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024eb1:	83 c4 10             	add    esp,0x10
10024eb4:	8b ce                	mov    ecx,esi
10024eb6:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10024ebd:	00 00 00 
10024ec0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024ec3:	6a 04                	push   0x4
10024ec5:	6a 00                	push   0x0
10024ec7:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
10024ece:	00 00 00 
10024ed1:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
10024ed8:	00 00 00 
10024edb:	e8 60 9c fe ff       	call   0x1000eb40
10024ee0:	6a 00                	push   0x0
10024ee2:	6a 01                	push   0x1
10024ee4:	8b ce                	mov    ecx,esi
10024ee6:	e8 55 9c fe ff       	call   0x1000eb40
10024eeb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10024eee:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
10024ef2:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
10024ef9:	00 
10024efa:	0f 2e c1             	ucomiss xmm0,xmm1
10024efd:	9f                   	lahf
10024efe:	f6 c4 44             	test   ah,0x44
10024f01:	7a 0d                	jp     0x10024f10
10024f03:	c7 81 64 01 00 00 00 	mov    DWORD PTR [ecx+0x164],0x42480000
10024f0a:	00 48 42 
10024f0d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10024f10:	0f 14 c9             	unpcklps xmm1,xmm1
10024f13:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
10024f1a:	00 
10024f1b:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
10024f22:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
10024f25:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
10024f2b:	8b ce                	mov    ecx,esi
10024f2d:	8b 06                	mov    eax,DWORD PTR [esi]
10024f2f:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
10024f36:	00 00 3f 
10024f39:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10024f40:	00 00 00 
10024f43:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
10024f4a:	03 00 00 
10024f4d:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
10024f53:	6a 01                	push   0x1
10024f55:	6a 02                	push   0x2
10024f57:	8b ce                	mov    ecx,esi
10024f59:	e8 e2 9b fe ff       	call   0x1000eb40
10024f5e:	5e                   	pop    esi
10024f5f:	8b e5                	mov    esp,ebp
10024f61:	5d                   	pop    ebp
10024f62:	8b e3                	mov    esp,ebx
10024f64:	5b                   	pop    ebx
10024f65:	c3                   	ret
