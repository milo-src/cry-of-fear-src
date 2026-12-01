
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10087b00 <.text+0x86b00>:
10087b00:	55                   	push   ebp
10087b01:	8b ec                	mov    ebp,esp
10087b03:	83 ec 10             	sub    esp,0x10
10087b06:	57                   	push   edi
10087b07:	8b f9                	mov    edi,ecx
10087b09:	80 bf 20 02 00 00 00 	cmp    BYTE PTR [edi+0x220],0x0
10087b10:	0f 85 84 02 00 00    	jne    0x10087d9a
10087b16:	53                   	push   ebx
10087b17:	56                   	push   esi
10087b18:	bb 0a 00 00 00       	mov    ebx,0xa
10087b1d:	0f 1f 00             	nop    DWORD PTR [eax]
10087b20:	6a 00                	push   0x0
10087b22:	e8 b9 2d fa ff       	call   0x1002a8e0
10087b27:	68 67 01 00 00       	push   0x167
10087b2c:	6a 00                	push   0x0
10087b2e:	8b f0                	mov    esi,eax
10087b30:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087b36:	68 67 01 00 00       	push   0x167
10087b3b:	6a 00                	push   0x0
10087b3d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087b43:	68 67 01 00 00       	push   0x167
10087b48:	6a 00                	push   0x0
10087b4a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087b50:	83 c4 1c             	add    esp,0x1c
10087b53:	8b ce                	mov    ecx,esi
10087b55:	68 80 8f 1a 10       	push   0x101a8f80
10087b5a:	e8 21 31 00 00       	call   0x1008ac80
10087b5f:	6a 03                	push   0x3
10087b61:	6a 00                	push   0x0
10087b63:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087b69:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10087b6c:	68 67 01 00 00       	push   0x167
10087b71:	6a 00                	push   0x0
10087b73:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10087b79:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10087b7c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10087b7f:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
10087b84:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10087b89:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10087b8c:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10087b8f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087b95:	68 67 01 00 00       	push   0x167
10087b9a:	6a 00                	push   0x0
10087b9c:	66 0f 6e c0          	movd   xmm0,eax
10087ba0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087ba3:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10087ba6:	f3 0f 11 40 50       	movss  DWORD PTR [eax+0x50],xmm0
10087bab:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087bb1:	68 67 01 00 00       	push   0x167
10087bb6:	6a 00                	push   0x0
10087bb8:	66 0f 6e c0          	movd   xmm0,eax
10087bbc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087bbf:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10087bc2:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
10087bc7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087bcd:	83 c4 18             	add    esp,0x18
10087bd0:	66 0f 6e c0          	movd   xmm0,eax
10087bd4:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
10087bdb:	42 
10087bdc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087bdf:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10087be2:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
10087be9:	f3 0f 11 40 58       	movss  DWORD PTR [eax+0x58],xmm0
10087bee:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10087bf4:	d9 5d f0             	fstp   DWORD PTR [ebp-0x10]
10087bf7:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
10087bfe:	42 
10087bff:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
10087c06:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10087c0c:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
10087c0f:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
10087c16:	43 
10087c17:	c7 04 24 00 00 48 43 	mov    DWORD PTR [esp],0x43480000
10087c1e:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10087c24:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10087c27:	f3 0f 7e 45 f0       	movq   xmm0,QWORD PTR [ebp-0x10]
10087c2c:	6a 01                	push   0x1
10087c2e:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10087c31:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
10087c34:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10087c39:	6a 00                	push   0x0
10087c3b:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10087c3e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087c44:	83 c4 10             	add    esp,0x10
10087c47:	85 c0                	test   eax,eax
10087c49:	74 2e                	je     0x10087c79
10087c4b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10087c4e:	f3 0f 2c 80 f0 00 00 	cvttss2si eax,DWORD PTR [eax+0xf0]
10087c55:	00 
10087c56:	50                   	push   eax
10087c57:	6a 00                	push   0x0
10087c59:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087c5f:	66 0f 6e c8          	movd   xmm1,eax
10087c63:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087c66:	0f 5b c9             	cvtdq2ps xmm1,xmm1
10087c69:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10087c6e:	f3 0f 58 c1          	addss  xmm0,xmm1
10087c72:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
10087c77:	eb 39                	jmp    0x10087cb2
10087c79:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087c7c:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10087c81:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10087c84:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10087c89:	f3 0f 2c 80 e4 00 00 	cvttss2si eax,DWORD PTR [eax+0xe4]
10087c90:	00 
10087c91:	50                   	push   eax
10087c92:	6a 00                	push   0x0
10087c94:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10087c9a:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
10087c9f:	66 0f 6e c0          	movd   xmm0,eax
10087ca3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087ca6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10087ca9:	f3 0f 5c c8          	subss  xmm1,xmm0
10087cad:	f3 0f 11 48 10       	movss  DWORD PTR [eax+0x10],xmm1
10087cb2:	83 c4 08             	add    esp,0x8
10087cb5:	83 ec 08             	sub    esp,0x8
10087cb8:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x43c80000
10087cbf:	43 
10087cc0:	c7 04 24 00 00 7a 43 	mov    DWORD PTR [esp],0x437a0000
10087cc7:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10087ccd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087cd0:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x43c80000
10087cd7:	43 
10087cd8:	c7 04 24 00 00 7a 43 	mov    DWORD PTR [esp],0x437a0000
10087cdf:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
10087ce2:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10087ce8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087ceb:	83 c4 08             	add    esp,0x8
10087cee:	8b ce                	mov    ecx,esi
10087cf0:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
10087cf3:	e8 48 27 00 00       	call   0x1008a440
10087cf8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087cfb:	6a 00                	push   0x0
10087cfd:	6a 00                	push   0x0
10087cff:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10087d06:	00 00 00 
10087d09:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10087d0f:	6a 02                	push   0x2
10087d11:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10087d17:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087d1a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10087d20:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10087d26:	50                   	push   eax
10087d27:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10087d2d:	68 ec b7 1b 10       	push   0x101bb7ec
10087d32:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10087d38:	6a 00                	push   0x0
10087d3a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10087d40:	68 80 8f 1a 10       	push   0x101a8f80
10087d45:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10087d4b:	6a 00                	push   0x0
10087d4d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10087d53:	83 c4 28             	add    esp,0x28
10087d56:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10087d5c:	83 eb 01             	sub    ebx,0x1
10087d5f:	0f 85 bb fd ff ff    	jne    0x10087b20
10087d65:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10087d68:	6a 64                	push   0x64
10087d6a:	53                   	push   ebx
10087d6b:	83 ec 08             	sub    esp,0x8
10087d6e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10087d75:	3f 
10087d76:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10087d7d:	68 dc 90 1a 10       	push   0x101a90dc
10087d82:	6a 01                	push   0x1
10087d84:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10087d8a:	e8 61 4c 07 00       	call   0x100fc9f0
10087d8f:	57                   	push   edi
10087d90:	e8 6b 1b 09 00       	call   0x10119900
10087d95:	83 c4 20             	add    esp,0x20
10087d98:	5e                   	pop    esi
10087d99:	5b                   	pop    ebx
10087d9a:	5f                   	pop    edi
10087d9b:	8b e5                	mov    esp,ebp
10087d9d:	5d                   	pop    ebp
10087d9e:	c3                   	ret
