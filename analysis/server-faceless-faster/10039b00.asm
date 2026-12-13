
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039b00 <.text+0x38b00>:
10039b00:	53                   	push   ebx
10039b01:	8b dc                	mov    ebx,esp
10039b03:	83 ec 08             	sub    esp,0x8
10039b06:	83 e4 f0             	and    esp,0xfffffff0
10039b09:	83 c4 04             	add    esp,0x4
10039b0c:	55                   	push   ebp
10039b0d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10039b10:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10039b14:	8b ec                	mov    ebp,esp
10039b16:	83 ec 3c             	sub    esp,0x3c
10039b19:	56                   	push   esi
10039b1a:	8b f1                	mov    esi,ecx
10039b1c:	8b 06                	mov    eax,DWORD PTR [esi]
10039b1e:	ff 50 30             	call   DWORD PTR [eax+0x30]
10039b21:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10039b24:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
10039b2a:	85 d2                	test   edx,edx
10039b2c:	74 10                	je     0x10039b3e
10039b2e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039b33:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10039b39:	03 c2                	add    eax,edx
10039b3b:	50                   	push   eax
10039b3c:	eb 05                	jmp    0x10039b43
10039b3e:	68 d0 e5 1a 10       	push   0x101ae5d0
10039b43:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10039b49:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10039b4f:	83 c4 08             	add    esp,0x8
10039b52:	68 80 af 1a 10       	push   0x101aaf80
10039b57:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10039b5d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10039b60:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
10039b65:	c7 45 f8 00 00 90 42 	mov    DWORD PTR [ebp-0x8],0x42900000
10039b6c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
10039b73:	66 0f 6e c0          	movd   xmm0,eax
10039b77:	f7 d8                	neg    eax
10039b79:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10039b7c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10039b81:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10039b86:	66 0f 6e c0          	movd   xmm0,eax
10039b8a:	8d 45 f0             	lea    eax,[ebp-0x10]
10039b8d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10039b90:	50                   	push   eax
10039b91:	8d 45 e4             	lea    eax,[ebp-0x1c]
10039b94:	50                   	push   eax
10039b95:	ff 76 04             	push   DWORD PTR [esi+0x4]
10039b98:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
10039b9d:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10039ba2:	0f 57 c0             	xorps  xmm0,xmm0
10039ba5:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
10039ba9:	e8 82 04 0e 00       	call   0x1011a030
10039bae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039bb1:	83 c4 10             	add    esp,0x10
10039bb4:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
10039bb8:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10039bbf:	00 00 00 
10039bc2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039bc5:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
10039bcc:	00 00 00 
10039bcf:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10039bd2:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
10039bd9:	00 00 00 
10039bdc:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
10039be3:	00 
10039be4:	0f 2e c1             	ucomiss xmm0,xmm1
10039be7:	9f                   	lahf
10039be8:	f6 c4 44             	test   ah,0x44
10039beb:	7a 13                	jp     0x10039c00
10039bed:	f3 0f 10 05 b0 67 22 	movss  xmm0,DWORD PTR ds:0x102267b0
10039bf4:	10 
10039bf5:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
10039bfc:	00 
10039bfd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10039c00:	0f 14 c9             	unpcklps xmm1,xmm1
10039c03:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
10039c0a:	00 
10039c0b:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
10039c12:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
10039c15:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
10039c1b:	8b ce                	mov    ecx,esi
10039c1d:	8b 06                	mov    eax,DWORD PTR [esi]
10039c1f:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
10039c26:	00 00 3f 
10039c29:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10039c30:	00 00 00 
10039c33:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
10039c3a:	03 00 00 
10039c3d:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
10039c43:	5e                   	pop    esi
10039c44:	8b e5                	mov    esp,ebp
10039c46:	5d                   	pop    ebp
10039c47:	8b e3                	mov    esp,ebx
10039c49:	5b                   	pop    ebx
10039c4a:	c3                   	ret
