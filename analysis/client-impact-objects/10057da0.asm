
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057da0 <.text+0x56da0>:
10057da0:	55                   	push   ebp
10057da1:	8b ec                	mov    ebp,esp
10057da3:	83 e4 f8             	and    esp,0xfffffff8
10057da6:	81 ec 5c 06 00 00    	sub    esp,0x65c
10057dac:	a1 00 06 19 10       	mov    eax,ds:0x10190600
10057db1:	33 c4                	xor    eax,esp
10057db3:	89 84 24 58 06 00 00 	mov    DWORD PTR [esp+0x658],eax
10057dba:	a1 60 f3 1b 10       	mov    eax,ds:0x101bf360
10057dbf:	53                   	push   ebx
10057dc0:	56                   	push   esi
10057dc1:	8b 75 20             	mov    esi,DWORD PTR [ebp+0x20]
10057dc4:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10057dc9:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
10057dd0:	57                   	push   edi
10057dd1:	9f                   	lahf
10057dd2:	f6 c4 44             	test   ah,0x44
10057dd5:	0f 8b 79 05 00 00    	jnp    0x10058354
10057ddb:	e8 30 13 00 00       	call   0x10059110
10057de0:	6a 00                	push   0x0
10057de2:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
10057de8:	83 c4 04             	add    esp,0x4
10057deb:	8b 98 94 0b 00 00    	mov    ebx,DWORD PTR [eax+0xb94]
10057df1:	89 5c 24 44          	mov    DWORD PTR [esp+0x44],ebx
10057df5:	85 db                	test   ebx,ebx
10057df7:	0f 85 98 00 00 00    	jne    0x10057e95
10057dfd:	8b 3d 54 f3 1b 10    	mov    edi,DWORD PTR ds:0x101bf354
10057e03:	81 ff 00 01 00 00    	cmp    edi,0x100
10057e09:	7c 22                	jl     0x10057e2d
10057e0b:	68 30 c4 14 10       	push   0x1014c430
10057e10:	e8 eb 55 02 00       	call   0x1007d400
10057e15:	83 c4 04             	add    esp,0x4
10057e18:	5f                   	pop    edi
10057e19:	5e                   	pop    esi
10057e1a:	5b                   	pop    ebx
10057e1b:	8b 8c 24 58 06 00 00 	mov    ecx,DWORD PTR [esp+0x658]
10057e22:	33 cc                	xor    ecx,esp
10057e24:	e8 97 c4 05 00       	call   0x100b42c0
10057e29:	8b e5                	mov    esp,ebp
10057e2b:	5d                   	pop    ebp
10057e2c:	c3                   	ret
10057e2d:	6b d7 2c             	imul   edx,edi,0x2c
10057e30:	8b ca                	mov    ecx,edx
10057e32:	2b ce                	sub    ecx,esi
10057e34:	8a 06                	mov    al,BYTE PTR [esi]
10057e36:	8d 76 01             	lea    esi,[esi+0x1]
10057e39:	88 84 31 7f 93 1c 10 	mov    BYTE PTR [ecx+esi*1+0x101c937f],al
10057e40:	84 c0                	test   al,al
10057e42:	75 f0                	jne    0x10057e34
10057e44:	f3 0f 7e 45 14       	movq   xmm0,QWORD PTR [ebp+0x14]
10057e49:	47                   	inc    edi
10057e4a:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
10057e4d:	66 0f d6 82 74 93 1c 	movq   QWORD PTR [edx+0x101c9374],xmm0
10057e54:	10 
10057e55:	f3 0f 7e 45 08       	movq   xmm0,QWORD PTR [ebp+0x8]
10057e5a:	89 82 7c 93 1c 10    	mov    DWORD PTR [edx+0x101c937c],eax
10057e60:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10057e63:	66 0f d6 82 68 93 1c 	movq   QWORD PTR [edx+0x101c9368],xmm0
10057e6a:	10 
10057e6b:	89 82 70 93 1c 10    	mov    DWORD PTR [edx+0x101c9370],eax
10057e71:	8b 45 24             	mov    eax,DWORD PTR [ebp+0x24]
10057e74:	89 82 90 93 1c 10    	mov    DWORD PTR [edx+0x101c9390],eax
10057e7a:	89 3d 54 f3 1b 10    	mov    DWORD PTR ds:0x101bf354,edi
10057e80:	5f                   	pop    edi
10057e81:	5e                   	pop    esi
10057e82:	5b                   	pop    ebx
10057e83:	8b 8c 24 58 06 00 00 	mov    ecx,DWORD PTR [esp+0x658]
10057e8a:	33 cc                	xor    ecx,esp
10057e8c:	e8 2f c4 05 00       	call   0x100b42c0
10057e91:	8b e5                	mov    esp,ebp
10057e93:	5d                   	pop    ebp
10057e94:	c3                   	ret
10057e95:	56                   	push   esi
10057e96:	e8 25 0e 00 00       	call   0x10058cc0
10057e9b:	83 c4 04             	add    esp,0x4
10057e9e:	85 c0                	test   eax,eax
10057ea0:	0f 84 ae 04 00 00    	je     0x10058354
10057ea6:	8b c8                	mov    ecx,eax
10057ea8:	e8 63 0f 00 00       	call   0x10058e10
10057ead:	8b f8                	mov    edi,eax
10057eaf:	85 ff                	test   edi,edi
10057eb1:	0f 84 9d 04 00 00    	je     0x10058354
10057eb7:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
10057eba:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
10057ebf:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10057ec2:	89 44 24 3c          	mov    DWORD PTR [esp+0x3c],eax
10057ec6:	8d 44 24 24          	lea    eax,[esp+0x24]
10057eca:	50                   	push   eax
10057ecb:	8d 44 24 34          	lea    eax,[esp+0x34]
10057ecf:	89 74 24 44          	mov    DWORD PTR [esp+0x44],esi
10057ed3:	50                   	push   eax
10057ed4:	83 ec 0c             	sub    esp,0xc
10057ed7:	8b c4                	mov    eax,esp
10057ed9:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10057edd:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
10057ee2:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10057ee7:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
10057eec:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10057ef1:	e8 4a 0f 00 00       	call   0x10058e40
10057ef6:	8b 4c 24 50          	mov    ecx,DWORD PTR [esp+0x50]
10057efa:	8b c6                	mov    eax,esi
10057efc:	0f af c9             	imul   ecx,ecx
10057eff:	0f 57 c9             	xorps  xmm1,xmm1
10057f02:	0f af c6             	imul   eax,esi
10057f05:	83 c4 14             	add    esp,0x14
10057f08:	03 c8                	add    ecx,eax
10057f0a:	66 0f 6e c1          	movd   xmm0,ecx
10057f0e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10057f11:	0f 5a c0             	cvtps2pd xmm0,xmm0
10057f14:	66 0f 2e c8          	ucomisd xmm1,xmm0
10057f18:	77 06                	ja     0x10057f20
10057f1a:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10057f1e:	eb 05                	jmp    0x10057f25
10057f20:	e8 cb 05 0a 00       	call   0x100f84f0
10057f25:	f3 0f 10 5d 0c       	movss  xmm3,DWORD PTR [ebp+0xc]
10057f2a:	0f 57 ff             	xorps  xmm7,xmm7
10057f2d:	f3 0f 10 55 08       	movss  xmm2,DWORD PTR [ebp+0x8]
10057f32:	0f 28 e3             	movaps xmm4,xmm3
10057f35:	f3 0f 59 64 24 28    	mulss  xmm4,DWORD PTR [esp+0x28]
10057f3b:	33 c9                	xor    ecx,ecx
10057f3d:	8b 44 24 44          	mov    eax,DWORD PTR [esp+0x44]
10057f41:	f3 0f 59 5c 24 34    	mulss  xmm3,DWORD PTR [esp+0x34]
10057f47:	89 4c 24 1c          	mov    DWORD PTR [esp+0x1c],ecx
10057f4b:	f3 0f 10 4d 10       	movss  xmm1,DWORD PTR [ebp+0x10]
10057f50:	6b 5b 70 5c          	imul   ebx,DWORD PTR [ebx+0x70],0x5c
10057f54:	f2 0f 5a f8          	cvtsd2ss xmm7,xmm0
10057f58:	83 c3 08             	add    ebx,0x8
10057f5b:	0f 28 c2             	movaps xmm0,xmm2
10057f5e:	f3 0f 59 54 24 30    	mulss  xmm2,DWORD PTR [esp+0x30]
10057f64:	f3 0f 59 44 24 24    	mulss  xmm0,DWORD PTR [esp+0x24]
10057f6a:	f3 0f 58 da          	addss  xmm3,xmm2
10057f6e:	f3 0f 11 7c 24 48    	movss  DWORD PTR [esp+0x48],xmm7
10057f74:	f3 0f 58 e0          	addss  xmm4,xmm0
10057f78:	0f 28 c1             	movaps xmm0,xmm1
10057f7b:	f3 0f 59 44 24 2c    	mulss  xmm0,DWORD PTR [esp+0x2c]
10057f81:	f3 0f 59 4c 24 38    	mulss  xmm1,DWORD PTR [esp+0x38]
10057f87:	f3 0f 58 e0          	addss  xmm4,xmm0
10057f8b:	f3 0f 58 d9          	addss  xmm3,xmm1
10057f8f:	f3 0f 11 64 24 58    	movss  DWORD PTR [esp+0x58],xmm4
10057f95:	f3 0f 11 5c 24 5c    	movss  DWORD PTR [esp+0x5c],xmm3
10057f9b:	39 48 74             	cmp    DWORD PTR [eax+0x74],ecx
10057f9e:	0f 8e b0 03 00 00    	jle    0x10058354
10057fa4:	03 98 b4 00 00 00    	add    ebx,DWORD PTR [eax+0xb4]
10057faa:	89 5c 24 0c          	mov    DWORD PTR [esp+0xc],ebx
10057fae:	f6 03 02             	test   BYTE PTR [ebx],0x2
10057fb1:	8b 43 fc             	mov    eax,DWORD PTR [ebx-0x4]
10057fb4:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
10057fbb:	10 
10057fbc:	f3 0f 10 70 0c       	movss  xmm6,DWORD PTR [eax+0xc]
10057fc1:	f3 0f 10 20          	movss  xmm4,DWORD PTR [eax]
10057fc5:	f3 0f 11 64 24 4c    	movss  DWORD PTR [esp+0x4c],xmm4
10057fcb:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
10057fd0:	f3 0f 11 54 24 50    	movss  DWORD PTR [esp+0x50],xmm2
10057fd6:	f3 0f 10 68 08       	movss  xmm5,DWORD PTR [eax+0x8]
10057fdb:	f3 0f 11 74 24 20    	movss  DWORD PTR [esp+0x20],xmm6
10057fe1:	f3 0f 11 6c 24 54    	movss  DWORD PTR [esp+0x54],xmm5
10057fe7:	74 3b                	je     0x10058024
10057fe9:	8d 44 24 4c          	lea    eax,[esp+0x4c]
10057fed:	50                   	push   eax
10057fee:	e8 3d c7 03 00       	call   0x10094730
10057ff3:	f3 0f 10 74 24 24    	movss  xmm6,DWORD PTR [esp+0x24]
10057ff9:	83 c4 04             	add    esp,0x4
10057ffc:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
10058003:	10 
10058004:	f3 0f 10 6c 24 54    	movss  xmm5,DWORD PTR [esp+0x54]
1005800a:	f3 0f 10 54 24 50    	movss  xmm2,DWORD PTR [esp+0x50]
10058010:	f3 0f 10 64 24 4c    	movss  xmm4,DWORD PTR [esp+0x4c]
10058016:	f3 0f 10 7c 24 48    	movss  xmm7,DWORD PTR [esp+0x48]
1005801c:	8b 4c 24 1c          	mov    ecx,DWORD PTR [esp+0x1c]
10058020:	f3 0f 59 f3          	mulss  xmm6,xmm3
10058024:	0f 28 ca             	movaps xmm1,xmm2
10058027:	0f 28 c4             	movaps xmm0,xmm4
1005802a:	f3 0f 59 45 14       	mulss  xmm0,DWORD PTR [ebp+0x14]
1005802f:	f3 0f 59 4d 18       	mulss  xmm1,DWORD PTR [ebp+0x18]
10058034:	f3 0f 58 c8          	addss  xmm1,xmm0
10058038:	0f 28 c5             	movaps xmm0,xmm5
1005803b:	f3 0f 59 45 1c       	mulss  xmm0,DWORD PTR [ebp+0x1c]
10058040:	f3 0f 58 c8          	addss  xmm1,xmm0
10058044:	0f 5a c1             	cvtps2pd xmm0,xmm1
10058047:	f2 0f 10 0d a0 ee 13 	movsd  xmm1,QWORD PTR ds:0x1013eea0
1005804e:	10 
1005804f:	66 0f 2f c8          	comisd xmm1,xmm0
10058053:	0f 87 65 04 00 00    	ja     0x100584be
10058059:	f3 0f 59 55 0c       	mulss  xmm2,DWORD PTR [ebp+0xc]
1005805e:	0f 57 c0             	xorps  xmm0,xmm0
10058061:	f3 0f 59 65 08       	mulss  xmm4,DWORD PTR [ebp+0x8]
10058066:	f3 0f 59 6d 10       	mulss  xmm5,DWORD PTR [ebp+0x10]
1005806b:	f3 0f 58 d4          	addss  xmm2,xmm4
1005806f:	f3 0f 58 d5          	addss  xmm2,xmm5
10058073:	f3 0f 5c d6          	subss  xmm2,xmm6
10058077:	0f 2f c2             	comiss xmm0,xmm2
1005807a:	76 04                	jbe    0x10058080
1005807c:	f3 0f 59 d3          	mulss  xmm2,xmm3
10058080:	0f 2f d7             	comiss xmm2,xmm7
10058083:	0f 87 35 04 00 00    	ja     0x100584be
10058089:	f6 03 14             	test   BYTE PTR [ebx],0x14
1005808c:	0f 85 2c 04 00 00    	jne    0x100584be
10058092:	83 7b 4c 00          	cmp    DWORD PTR [ebx+0x4c],0x0
10058096:	0f 84 22 04 00 00    	je     0x100584be
1005809c:	8b 43 1c             	mov    eax,DWORD PTR [ebx+0x1c]
1005809f:	33 f6                	xor    esi,esi
100580a1:	89 44 24 20          	mov    DWORD PTR [esp+0x20],eax
100580a5:	8d 50 10             	lea    edx,[eax+0x10]
100580a8:	39 70 08             	cmp    DWORD PTR [eax+0x8],esi
100580ab:	7e 26                	jle    0x100580d3
100580ad:	8d 4c 24 64          	lea    ecx,[esp+0x64]
100580b1:	8b d8                	mov    ebx,eax
100580b3:	8b 02                	mov    eax,DWORD PTR [edx]
100580b5:	8d 52 1c             	lea    edx,[edx+0x1c]
100580b8:	89 41 fc             	mov    DWORD PTR [ecx-0x4],eax
100580bb:	46                   	inc    esi
100580bc:	8b 42 e8             	mov    eax,DWORD PTR [edx-0x18]
100580bf:	89 01                	mov    DWORD PTR [ecx],eax
100580c1:	8b 42 ec             	mov    eax,DWORD PTR [edx-0x14]
100580c4:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100580c7:	83 c1 0c             	add    ecx,0xc
100580ca:	3b 73 08             	cmp    esi,DWORD PTR [ebx+0x8]
100580cd:	7c e4                	jl     0x100580b3
100580cf:	8b 5c 24 0c          	mov    ebx,DWORD PTR [esp+0xc]
100580d3:	8d 44 24 10          	lea    eax,[esp+0x10]
100580d7:	50                   	push   eax
100580d8:	8d 44 24 28          	lea    eax,[esp+0x28]
100580dc:	50                   	push   eax
100580dd:	8b 44 24 48          	mov    eax,DWORD PTR [esp+0x48]
100580e1:	f7 d8                	neg    eax
100580e3:	51                   	push   ecx
100580e4:	66 0f 6e c0          	movd   xmm0,eax
100580e8:	8d 45 08             	lea    eax,[ebp+0x8]
100580eb:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100580ee:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100580f3:	50                   	push   eax
100580f4:	e8 77 c6 03 00       	call   0x10094770
100580f9:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
100580ff:	8d 84 24 70 03 00 00 	lea    eax,[esp+0x370]
10058106:	83 c4 10             	add    esp,0x10
10058109:	50                   	push   eax
1005810a:	83 ec 0c             	sub    esp,0xc
1005810d:	8b c4                	mov    eax,esp
1005810f:	83 ec 0c             	sub    esp,0xc
10058112:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058116:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
1005811c:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058121:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
10058127:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005812c:	8b c4                	mov    eax,esp
1005812e:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
10058134:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058138:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1005813e:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058143:	f3 0f 10 44 24 48    	movss  xmm0,DWORD PTR [esp+0x48]
10058149:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005814e:	8b 44 24 3c          	mov    eax,DWORD PTR [esp+0x3c]
10058152:	ff 70 08             	push   DWORD PTR [eax+0x8]
10058155:	8d 84 24 80 00 00 00 	lea    eax,[esp+0x80]
1005815c:	50                   	push   eax
1005815d:	e8 5e f8 ff ff       	call   0x100579c0
10058162:	66 0f 6e 44 24 64    	movd   xmm0,DWORD PTR [esp+0x64]
10058168:	83 c4 24             	add    esp,0x24
1005816b:	8b f0                	mov    esi,eax
1005816d:	8d 44 24 10          	lea    eax,[esp+0x10]
10058171:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058174:	50                   	push   eax
10058175:	8d 44 24 28          	lea    eax,[esp+0x28]
10058179:	50                   	push   eax
1005817a:	51                   	push   ecx
1005817b:	8d 45 08             	lea    eax,[ebp+0x8]
1005817e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10058183:	50                   	push   eax
10058184:	e8 e7 c5 03 00       	call   0x10094770
10058189:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
1005818f:	8d 44 24 70          	lea    eax,[esp+0x70]
10058193:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
1005819a:	10 
1005819b:	83 c4 10             	add    esp,0x10
1005819e:	50                   	push   eax
1005819f:	83 ec 0c             	sub    esp,0xc
100581a2:	8b c4                	mov    eax,esp
100581a4:	83 ec 0c             	sub    esp,0xc
100581a7:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100581ab:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
100581b1:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100581b6:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
100581bc:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100581c1:	8b c4                	mov    eax,esp
100581c3:	f3 0f 10 54 24 40    	movss  xmm2,DWORD PTR [esp+0x40]
100581c9:	f3 0f 10 4c 24 44    	movss  xmm1,DWORD PTR [esp+0x44]
100581cf:	f3 0f 10 44 24 48    	movss  xmm0,DWORD PTR [esp+0x48]
100581d5:	f3 0f 59 d3          	mulss  xmm2,xmm3
100581d9:	56                   	push   esi
100581da:	f3 0f 59 cb          	mulss  xmm1,xmm3
100581de:	f3 0f 59 c3          	mulss  xmm0,xmm3
100581e2:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
100581e6:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100581eb:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100581f0:	8d 84 24 80 03 00 00 	lea    eax,[esp+0x380]
100581f7:	50                   	push   eax
100581f8:	e8 c3 f7 ff ff       	call   0x100579c0
100581fd:	83 c4 24             	add    esp,0x24
10058200:	8b f0                	mov    esi,eax
10058202:	8d 44 24 10          	lea    eax,[esp+0x10]
10058206:	50                   	push   eax
10058207:	8b 4c 24 40          	mov    ecx,DWORD PTR [esp+0x40]
1005820b:	8d 44 24 34          	lea    eax,[esp+0x34]
1005820f:	f7 d9                	neg    ecx
10058211:	50                   	push   eax
10058212:	51                   	push   ecx
10058213:	8d 45 08             	lea    eax,[ebp+0x8]
10058216:	66 0f 6e c1          	movd   xmm0,ecx
1005821a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005821d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10058222:	50                   	push   eax
10058223:	e8 48 c5 03 00       	call   0x10094770
10058228:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
1005822e:	8d 84 24 70 03 00 00 	lea    eax,[esp+0x370]
10058235:	83 c4 10             	add    esp,0x10
10058238:	50                   	push   eax
10058239:	83 ec 0c             	sub    esp,0xc
1005823c:	8b c4                	mov    eax,esp
1005823e:	83 ec 0c             	sub    esp,0xc
10058241:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058245:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
1005824b:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058250:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
10058256:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005825b:	8b c4                	mov    eax,esp
1005825d:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
10058263:	56                   	push   esi
10058264:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058268:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
1005826e:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10058273:	f3 0f 10 44 24 58    	movss  xmm0,DWORD PTR [esp+0x58]
10058279:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1005827e:	8d 84 24 80 00 00 00 	lea    eax,[esp+0x80]
10058285:	50                   	push   eax
10058286:	e8 35 f7 ff ff       	call   0x100579c0
1005828b:	66 0f 6e 44 24 60    	movd   xmm0,DWORD PTR [esp+0x60]
10058291:	83 c4 24             	add    esp,0x24
10058294:	8b f0                	mov    esi,eax
10058296:	8d 44 24 10          	lea    eax,[esp+0x10]
1005829a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005829d:	50                   	push   eax
1005829e:	8d 44 24 34          	lea    eax,[esp+0x34]
100582a2:	50                   	push   eax
100582a3:	51                   	push   ecx
100582a4:	8d 45 08             	lea    eax,[ebp+0x8]
100582a7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100582ac:	50                   	push   eax
100582ad:	e8 be c4 03 00       	call   0x10094770
100582b2:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
100582b8:	8d 44 24 70          	lea    eax,[esp+0x70]
100582bc:	f3 0f 10 1d 28 e4 13 	movss  xmm3,DWORD PTR ds:0x1013e428
100582c3:	10 
100582c4:	83 c4 10             	add    esp,0x10
100582c7:	50                   	push   eax
100582c8:	83 ec 0c             	sub    esp,0xc
100582cb:	8b c4                	mov    eax,esp
100582cd:	83 ec 0c             	sub    esp,0xc
100582d0:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100582d4:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
100582da:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100582df:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
100582e5:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100582ea:	8b c4                	mov    eax,esp
100582ec:	f3 0f 10 54 24 50    	movss  xmm2,DWORD PTR [esp+0x50]
100582f2:	f3 0f 10 4c 24 54    	movss  xmm1,DWORD PTR [esp+0x54]
100582f8:	f3 0f 10 44 24 4c    	movss  xmm0,DWORD PTR [esp+0x4c]
100582fe:	f3 0f 59 d3          	mulss  xmm2,xmm3
10058302:	56                   	push   esi
10058303:	f3 0f 59 cb          	mulss  xmm1,xmm3
10058307:	f3 0f 59 c3          	mulss  xmm0,xmm3
1005830b:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
10058310:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10058315:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10058319:	8d 84 24 80 03 00 00 	lea    eax,[esp+0x380]
10058320:	50                   	push   eax
10058321:	e8 9a f6 ff ff       	call   0x100579c0
10058326:	83 c4 24             	add    esp,0x24
10058329:	85 c0                	test   eax,eax
1005832b:	0f 84 89 01 00 00    	je     0x100584ba
10058331:	83 7d 24 00          	cmp    DWORD PTR [ebp+0x24],0x0
10058335:	74 32                	je     0x10058369
10058337:	e8 54 f6 ff ff       	call   0x10057990
1005833c:	8b c8                	mov    ecx,eax
1005833e:	85 c9                	test   ecx,ecx
10058340:	0f 85 30 01 00 00    	jne    0x10058476
10058346:	68 4c c4 14 10       	push   0x1014c44c
1005834b:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
10058351:	83 c4 04             	add    esp,0x4
10058354:	8b 8c 24 64 06 00 00 	mov    ecx,DWORD PTR [esp+0x664]
1005835b:	5f                   	pop    edi
1005835c:	5e                   	pop    esi
1005835d:	5b                   	pop    ebx
1005835e:	33 cc                	xor    ecx,esp
10058360:	e8 5b bf 05 00       	call   0x100b42c0
10058365:	8b e5                	mov    esp,ebp
10058367:	5d                   	pop    ebp
10058368:	c3                   	ret
10058369:	33 c9                	xor    ecx,ecx
1005836b:	39 0d 48 f3 1b 10    	cmp    DWORD PTR ds:0x101bf348,ecx
10058371:	0f 8e f4 00 00 00    	jle    0x1005846b
10058377:	f3 0f 10 6c 24 2c    	movss  xmm5,DWORD PTR [esp+0x2c]
1005837d:	ba 84 13 1c 10       	mov    edx,0x101c1384
10058382:	f3 0f 10 74 24 28    	movss  xmm6,DWORD PTR [esp+0x28]
10058388:	f3 0f 10 7c 24 24    	movss  xmm7,DWORD PTR [esp+0x24]
1005838e:	66 90                	xchg   ax,ax
10058390:	8d 43 f8             	lea    eax,[ebx-0x8]
10058393:	39 42 e4             	cmp    DWORD PTR [edx-0x1c],eax
10058396:	0f 85 b2 00 00 00    	jne    0x1005844e
1005839c:	8b 02                	mov    eax,DWORD PTR [edx]
1005839e:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
100583a1:	39 58 04             	cmp    DWORD PTR [eax+0x4],ebx
100583a4:	0f 85 a0 00 00 00    	jne    0x1005844a
100583aa:	8b 77 08             	mov    esi,DWORD PTR [edi+0x8]
100583ad:	39 70 08             	cmp    DWORD PTR [eax+0x8],esi
100583b0:	0f 85 94 00 00 00    	jne    0x1005844a
100583b6:	f3 0f 10 52 e8       	movss  xmm2,DWORD PTR [edx-0x18]
100583bb:	f3 0f 10 5a ec       	movss  xmm3,DWORD PTR [edx-0x14]
100583c0:	0f 28 c2             	movaps xmm0,xmm2
100583c3:	f3 0f 10 4a f0       	movss  xmm1,DWORD PTR [edx-0x10]
100583c8:	0f 28 e3             	movaps xmm4,xmm3
100583cb:	f3 0f 59 5c 24 34    	mulss  xmm3,DWORD PTR [esp+0x34]
100583d1:	f3 0f 59 54 24 30    	mulss  xmm2,DWORD PTR [esp+0x30]
100583d7:	f3 0f 59 c7          	mulss  xmm0,xmm7
100583db:	f3 0f 59 e6          	mulss  xmm4,xmm6
100583df:	f3 0f 58 da          	addss  xmm3,xmm2
100583e3:	f3 0f 58 e0          	addss  xmm4,xmm0
100583e7:	0f 28 c1             	movaps xmm0,xmm1
100583ea:	f3 0f 59 4c 24 38    	mulss  xmm1,DWORD PTR [esp+0x38]
100583f0:	f3 0f 59 c5          	mulss  xmm0,xmm5
100583f4:	f3 0f 58 d9          	addss  xmm3,xmm1
100583f8:	0f 57 c9             	xorps  xmm1,xmm1
100583fb:	f3 0f 58 e0          	addss  xmm4,xmm0
100583ff:	f3 0f 10 05 28 e4 13 	movss  xmm0,DWORD PTR ds:0x1013e428
10058406:	10 
10058407:	f3 0f 5c 5c 24 5c    	subss  xmm3,DWORD PTR [esp+0x5c]
1005840d:	f3 0f 5c 64 24 58    	subss  xmm4,DWORD PTR [esp+0x58]
10058413:	0f 2f cc             	comiss xmm1,xmm4
10058416:	76 04                	jbe    0x1005841c
10058418:	f3 0f 59 e0          	mulss  xmm4,xmm0
1005841c:	0f 2f cb             	comiss xmm1,xmm3
1005841f:	76 04                	jbe    0x10058425
10058421:	f3 0f 59 d8          	mulss  xmm3,xmm0
10058425:	f3 0f 10 4f 0c       	movss  xmm1,DWORD PTR [edi+0xc]
1005842a:	66 0f 6e c3          	movd   xmm0,ebx
1005842e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058431:	f3 0f 59 c1          	mulss  xmm0,xmm1
10058435:	0f 2f c4             	comiss xmm0,xmm4
10058438:	76 10                	jbe    0x1005844a
1005843a:	66 0f 6e c6          	movd   xmm0,esi
1005843e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10058441:	f3 0f 59 c1          	mulss  xmm0,xmm1
10058445:	0f 2f c3             	comiss xmm0,xmm3
10058448:	77 16                	ja     0x10058460
1005844a:	8b 5c 24 0c          	mov    ebx,DWORD PTR [esp+0xc]
1005844e:	41                   	inc    ecx
1005844f:	83 c2 20             	add    edx,0x20
10058452:	3b 0d 48 f3 1b 10    	cmp    ecx,DWORD PTR ds:0x101bf348
10058458:	0f 8c 32 ff ff ff    	jl     0x10058390
1005845e:	eb 0b                	jmp    0x1005846b
10058460:	c1 e1 05             	shl    ecx,0x5
10058463:	81 c1 68 13 1c 10    	add    ecx,0x101c1368
10058469:	75 07                	jne    0x10058472
1005846b:	e8 e0 f4 ff ff       	call   0x10057950
10058470:	8b c8                	mov    ecx,eax
10058472:	8b 5c 24 0c          	mov    ebx,DWORD PTR [esp+0xc]
10058476:	8d 43 f8             	lea    eax,[ebx-0x8]
10058479:	89 01                	mov    DWORD PTR [ecx],eax
1005847b:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10058480:	f3 0f 11 41 04       	movss  DWORD PTR [ecx+0x4],xmm0
10058485:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1005848a:	f3 0f 11 41 08       	movss  DWORD PTR [ecx+0x8],xmm0
1005848f:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10058494:	f3 0f 11 41 0c       	movss  DWORD PTR [ecx+0xc],xmm0
10058499:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1005849e:	f3 0f 11 41 10       	movss  DWORD PTR [ecx+0x10],xmm0
100584a3:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
100584a8:	f3 0f 11 41 14       	movss  DWORD PTR [ecx+0x14],xmm0
100584ad:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
100584b2:	f3 0f 11 41 18       	movss  DWORD PTR [ecx+0x18],xmm0
100584b7:	89 79 1c             	mov    DWORD PTR [ecx+0x1c],edi
100584ba:	8b 4c 24 1c          	mov    ecx,DWORD PTR [esp+0x1c]
100584be:	8b 44 24 44          	mov    eax,DWORD PTR [esp+0x44]
100584c2:	41                   	inc    ecx
100584c3:	83 c3 5c             	add    ebx,0x5c
100584c6:	89 4c 24 1c          	mov    DWORD PTR [esp+0x1c],ecx
100584ca:	89 5c 24 0c          	mov    DWORD PTR [esp+0xc],ebx
100584ce:	3b 48 74             	cmp    ecx,DWORD PTR [eax+0x74]
100584d1:	0f 8d 7d fe ff ff    	jge    0x10058354
100584d7:	f3 0f 10 7c 24 48    	movss  xmm7,DWORD PTR [esp+0x48]
100584dd:	e9 cc fa ff ff       	jmp    0x10057fae
