
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ebe0c <.text+0xeae0c>:
100ebe0c:	80 bf 0c 05 00 00 00 	cmp    BYTE PTR [edi+0x50c],0x0
100ebe13:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
100ebe1a:	10 
100ebe1b:	0f 84 af 00 00 00    	je     0x100ebed0
100ebe21:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebe24:	f3 0f 10 80 60 02 00 	movss  xmm0,DWORD PTR [eax+0x260]
100ebe2b:	00 
100ebe2c:	0f 2e c1             	ucomiss xmm0,xmm1
100ebe2f:	9f                   	lahf
100ebe30:	f6 c4 44             	test   ah,0x44
100ebe33:	0f 8b 97 00 00 00    	jnp    0x100ebed0
100ebe39:	68 e8 b3 1d 10       	push   0x101db3e8
100ebe3e:	8b cf                	mov    ecx,edi
100ebe40:	e8 6b 2b f2 ff       	call   0x1000e9b0
100ebe45:	8b f0                	mov    esi,eax
100ebe47:	33 c0                	xor    eax,eax
100ebe49:	83 fe ff             	cmp    esi,0xffffffff
100ebe4c:	0f 44 f0             	cmove  esi,eax
100ebe4f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebe52:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ebe58:	75 09                	jne    0x100ebe63
100ebe5a:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100ebe61:	75 0d                	jne    0x100ebe70
100ebe63:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ebe6a:	00 00 00 
100ebe6d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebe70:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100ebe77:	00 00 00 
100ebe7a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebe7d:	56                   	push   esi
100ebe7e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ebe84:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100ebe8a:	83 c4 04             	add    esp,0x4
100ebe8d:	50                   	push   eax
100ebe8e:	e8 fd 34 f2 ff       	call   0x1000f390
100ebe93:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ebe98:	83 c4 08             	add    esp,0x8
100ebe9b:	d8 00                	fadd   DWORD PTR [eax]
100ebe9d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebea0:	d9 9f f4 04 00 00    	fstp   DWORD PTR [edi+0x4f4]
100ebea6:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ebeac:	74 1a                	je     0x100ebec8
100ebeae:	89 b0 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],esi
100ebeb4:	8b cf                	mov    ecx,edi
100ebeb6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebeb9:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ebec0:	00 00 00 
100ebec3:	e8 18 2b f2 ff       	call   0x1000e9e0
100ebec8:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
100ebecf:	10 
100ebed0:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100ebed3:	8b ca                	mov    ecx,edx
100ebed5:	f3 0f 10 82 60 02 00 	movss  xmm0,DWORD PTR [edx+0x260]
100ebedc:	00 
100ebedd:	0f 2e c1             	ucomiss xmm0,xmm1
100ebee0:	9f                   	lahf
100ebee1:	f6 c4 44             	test   ah,0x44
100ebee4:	0f 8a b5 00 00 00    	jp     0x100ebf9f
100ebeea:	80 bf 00 05 00 00 00 	cmp    BYTE PTR [edi+0x500],0x0
100ebef1:	0f 85 a8 00 00 00    	jne    0x100ebf9f
100ebef7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ebefc:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ebf00:	0f 2f 87 f4 04 00 00 	comiss xmm0,DWORD PTR [edi+0x4f4]
100ebf07:	0f 86 92 00 00 00    	jbe    0x100ebf9f
100ebf0d:	68 f0 b1 1d 10       	push   0x101db1f0
100ebf12:	8b cf                	mov    ecx,edi
100ebf14:	e8 97 2a f2 ff       	call   0x1000e9b0
100ebf19:	8b f0                	mov    esi,eax
100ebf1b:	33 c0                	xor    eax,eax
100ebf1d:	83 fe ff             	cmp    esi,0xffffffff
100ebf20:	0f 44 f0             	cmove  esi,eax
100ebf23:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebf26:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ebf2c:	75 09                	jne    0x100ebf37
100ebf2e:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100ebf35:	75 0d                	jne    0x100ebf44
100ebf37:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ebf3e:	00 00 00 
100ebf41:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebf44:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100ebf4b:	00 00 00 
100ebf4e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebf51:	56                   	push   esi
100ebf52:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ebf58:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100ebf5e:	83 c4 04             	add    esp,0x4
100ebf61:	50                   	push   eax
100ebf62:	e8 29 34 f2 ff       	call   0x1000f390
100ebf67:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ebf6c:	83 c4 08             	add    esp,0x8
100ebf6f:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ebf72:	d8 00                	fadd   DWORD PTR [eax]
100ebf74:	d9 9f f4 04 00 00    	fstp   DWORD PTR [edi+0x4f4]
100ebf7a:	39 b1 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],esi
100ebf80:	74 1d                	je     0x100ebf9f
100ebf82:	89 b1 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],esi
100ebf88:	8b cf                	mov    ecx,edi
100ebf8a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ebf8d:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ebf94:	00 00 00 
100ebf97:	e8 44 2a f2 ff       	call   0x1000e9e0
100ebf9c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ebf9f:	80 bf 0c 05 00 00 00 	cmp    BYTE PTR [edi+0x50c],0x0
100ebfa6:	0f 57 db             	xorps  xmm3,xmm3
100ebfa9:	0f 84 69 02 00 00    	je     0x100ec218
100ebfaf:	f7 81 a8 01 00 00 00 	test   DWORD PTR [ecx+0x1a8],0x200
100ebfb6:	02 00 00 
100ebfb9:	0f 84 59 02 00 00    	je     0x100ec218
100ebfbf:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
100ebfc6:	00 
100ebfc7:	0f 2e c3             	ucomiss xmm0,xmm3
100ebfca:	9f                   	lahf
100ebfcb:	f6 c4 44             	test   ah,0x44
100ebfce:	0f 8a 44 02 00 00    	jp     0x100ec218
100ebfd4:	6a 5a                	push   0x5a
100ebfd6:	6a 00                	push   0x0
100ebfd8:	83 ec 08             	sub    esp,0x8
100ebfdb:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ebfe2:	3f 
100ebfe3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ebfea:	68 fc c1 1b 10       	push   0x101bc1fc
100ebfef:	6a 00                	push   0x0
100ebff1:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ebff7:	e8 f4 09 01 00       	call   0x100fc9f0
100ebffc:	83 c4 1c             	add    esp,0x1c
100ebfff:	8b cf                	mov    ecx,edi
100ec001:	68 f4 b3 1d 10       	push   0x101db3f4
100ec006:	e8 a5 29 f2 ff       	call   0x1000e9b0
100ec00b:	8b f0                	mov    esi,eax
100ec00d:	33 c0                	xor    eax,eax
100ec00f:	83 fe ff             	cmp    esi,0xffffffff
100ec012:	0f 44 f0             	cmove  esi,eax
100ec015:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec018:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ec01e:	75 09                	jne    0x100ec029
100ec020:	83 bf fc 00 00 00 00 	cmp    DWORD PTR [edi+0xfc],0x0
100ec027:	75 0d                	jne    0x100ec036
100ec029:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ec030:	00 00 00 
100ec033:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec036:	c7 80 30 01 00 00 00 	mov    DWORD PTR [eax+0x130],0x0
100ec03d:	00 00 00 
100ec040:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec043:	56                   	push   esi
100ec044:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ec04a:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100ec050:	83 c4 04             	add    esp,0x4
100ec053:	50                   	push   eax
100ec054:	e8 37 33 f2 ff       	call   0x1000f390
100ec059:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec05e:	83 c4 08             	add    esp,0x8
100ec061:	d8 00                	fadd   DWORD PTR [eax]
100ec063:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec066:	d9 9f f4 04 00 00    	fstp   DWORD PTR [edi+0x4f4]
100ec06c:	39 b0 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],esi
100ec072:	74 1d                	je     0x100ec091
100ec074:	89 b0 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],esi
100ec07a:	8b cf                	mov    ecx,edi
100ec07c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec07f:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
100ec086:	00 00 00 
100ec089:	e8 52 29 f2 ff       	call   0x1000e9e0
100ec08e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec091:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
100ec096:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100ec09d:	10 
100ec09e:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ec0a2:	f3 0f 11 40 20       	movss  DWORD PTR [eax+0x20],xmm0
100ec0a7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec0aa:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
100ec0af:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ec0b3:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
100ec0b8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec0bb:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100ec0c0:	f3 0f 59 c1          	mulss  xmm0,xmm1
100ec0c4:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
100ec0c9:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100ec0cf:	85 c9                	test   ecx,ecx
100ec0d1:	74 1e                	je     0x100ec0f1
100ec0d3:	8b 01                	mov    eax,DWORD PTR [ecx]
100ec0d5:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100ec0d8:	ff d0                	call   eax
100ec0da:	85 c0                	test   eax,eax
100ec0dc:	74 13                	je     0x100ec0f1
100ec0de:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec0e3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ec0e7:	f3 0f 58 05 a0 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ea0
100ec0ee:	10 
100ec0ef:	eb 11                	jmp    0x100ec102
100ec0f1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ec0f6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ec0fa:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
100ec101:	10 
100ec102:	f3 0f 11 87 cc 1e 00 	movss  DWORD PTR [edi+0x1ecc],xmm0
100ec109:	00 
100ec10a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec10d:	c6 87 d0 1e 00 00 01 	mov    BYTE PTR [edi+0x1ed0],0x1
100ec114:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x40000000
100ec11b:	00 00 40 
100ec11e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec121:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ec127:	6a 00                	push   0x0
100ec129:	ff 35 b4 65 22 10    	push   DWORD PTR ds:0x102265b4
100ec12f:	6a 01                	push   0x1
100ec131:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ec137:	6a 01                	push   0x1
100ec139:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ec13f:	6a 0c                	push   0xc
100ec141:	6a 06                	push   0x6
100ec143:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ec149:	50                   	push   eax
100ec14a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100ec150:	83 c4 20             	add    esp,0x20
100ec153:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ec159:	6a 00                	push   0x0
100ec15b:	6a 64                	push   0x64
100ec15d:	8b cf                	mov    ecx,edi
100ec15f:	e8 2c 7c 00 00       	call   0x100f3d90
100ec164:	6a 23                	push   0x23
100ec166:	6a dd                	push   0xffffffdd
100ec168:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ec16e:	83 c4 04             	add    esp,0x4
100ec171:	66 0f 6e c0          	movd   xmm0,eax
100ec175:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ec178:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ec17d:	6a 23                	push   0x23
100ec17f:	6a dd                	push   0xffffffdd
100ec181:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ec187:	8b cf                	mov    ecx,edi
100ec189:	66 0f 6e c0          	movd   xmm0,eax
100ec18d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ec190:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100ec196:	c7 04 24 00 00 f0 c1 	mov    DWORD PTR [esp],0xc1f00000
100ec19d:	e8 0e d0 00 00       	call   0x100f91b0
100ec1a2:	8b cf                	mov    ecx,edi
100ec1a4:	e8 07 dd ff ff       	call   0x100e9eb0
100ec1a9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec1ac:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffbffff
100ec1b3:	ff fb ff 
100ec1b6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec1b9:	8a 8f c8 1e 00 00    	mov    cl,BYTE PTR [edi+0x1ec8]
100ec1bf:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x80000
100ec1c6:	00 08 00 
100ec1c9:	75 0e                	jne    0x100ec1d9
100ec1cb:	84 c9                	test   cl,cl
100ec1cd:	75 18                	jne    0x100ec1e7
100ec1cf:	f3 0f 10 05 b0 68 22 	movss  xmm0,DWORD PTR ds:0x102268b0
100ec1d6:	10 
100ec1d7:	eb 16                	jmp    0x100ec1ef
100ec1d9:	84 c9                	test   cl,cl
100ec1db:	75 0a                	jne    0x100ec1e7
100ec1dd:	f3 0f 10 05 b4 68 22 	movss  xmm0,DWORD PTR ds:0x102268b4
100ec1e4:	10 
100ec1e5:	eb 08                	jmp    0x100ec1ef
100ec1e7:	f3 0f 10 05 bc 68 22 	movss  xmm0,DWORD PTR ds:0x102268bc
100ec1ee:	10 
100ec1ef:	f3 0f 11 80 14 02 00 	movss  DWORD PTR [eax+0x214],xmm0
100ec1f6:	00 
100ec1f7:	0f 57 db             	xorps  xmm3,xmm3
100ec1fa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec1fd:	f3 0f 10 05 f4 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1ef4
100ec204:	10 
100ec205:	0f 2f 80 14 02 00 00 	comiss xmm0,DWORD PTR [eax+0x214]
100ec20c:	76 0a                	jbe    0x100ec218
100ec20e:	c7 80 14 02 00 00 00 	mov    DWORD PTR [eax+0x214],0x41f00000
100ec215:	00 f0 41 
