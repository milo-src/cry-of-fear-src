
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10100da0 <.text+0xffda0>:
10100da0:	55                   	push   ebp
10100da1:	8b ec                	mov    ebp,esp
10100da3:	81 ec 8c 00 00 00    	sub    esp,0x8c
10100da9:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
10100dad:	53                   	push   ebx
10100dae:	8b d9                	mov    ebx,ecx
10100db0:	57                   	push   edi
10100db1:	89 5d fc             	mov    DWORD PTR [ebp-0x4],ebx
10100db4:	75 1c                	jne    0x10100dd2
10100db6:	8d 8b 68 03 00 00    	lea    ecx,[ebx+0x368]
10100dbc:	e8 bf 69 f1 ff       	call   0x10017780
10100dc1:	85 c0                	test   eax,eax
10100dc3:	75 0d                	jne    0x10100dd2
10100dc5:	5f                   	pop    edi
10100dc6:	b8 01 00 00 00       	mov    eax,0x1
10100dcb:	5b                   	pop    ebx
10100dcc:	8b e5                	mov    esp,ebp
10100dce:	5d                   	pop    ebp
10100dcf:	c2 04 00             	ret    0x4
10100dd2:	56                   	push   esi
10100dd3:	8d 4d b4             	lea    ecx,[ebp-0x4c]
10100dd6:	e8 15 1e fd ff       	call   0x100d2bf0
10100ddb:	8d 4d a0             	lea    ecx,[ebp-0x60]
10100dde:	e8 0d 1e fd ff       	call   0x100d2bf0
10100de3:	8d 4d 8c             	lea    ecx,[ebp-0x74]
10100de6:	e8 05 1e fd ff       	call   0x100d2bf0
10100deb:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
10100df1:	e8 8a 69 f1 ff       	call   0x10017780
10100df6:	85 c0                	test   eax,eax
10100df8:	0f 84 70 02 00 00    	je     0x1010106e
10100dfe:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
10100e04:	e8 97 69 f1 ff       	call   0x100177a0
10100e09:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
10100e0c:	8d 4d 80             	lea    ecx,[ebp-0x80]
10100e0f:	51                   	push   ecx
10100e10:	8b c8                	mov    ecx,eax
10100e12:	8b 10                	mov    edx,DWORD PTR [eax]
10100e14:	ff 92 fc 00 00 00    	call   DWORD PTR [edx+0xfc]
10100e1a:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
10100e1f:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
10100e24:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10100e28:	8d 45 ec             	lea    eax,[ebp-0x14]
10100e2b:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
10100e30:	f3 0f 5c 4e 10       	subss  xmm1,DWORD PTR [esi+0x10]
10100e35:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
10100e3a:	50                   	push   eax
10100e3b:	8d 85 74 ff ff ff    	lea    eax,[ebp-0x8c]
10100e41:	50                   	push   eax
10100e42:	f3 0f 11 55 f0       	movss  DWORD PTR [ebp-0x10],xmm2
10100e47:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
10100e4c:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10100e51:	e8 7a 9a 01 00       	call   0x1011a8d0
10100e56:	50                   	push   eax
10100e57:	e8 c4 84 01 00       	call   0x10119320
10100e5c:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10100e5f:	83 c4 0c             	add    esp,0xc
10100e62:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10100e67:	83 c0 40             	add    eax,0x40
10100e6a:	f3 0f 10 81 f4 00 00 	movss  xmm0,DWORD PTR [ecx+0xf4]
10100e71:	00 
10100e72:	f3 0f 10 51 0c       	movss  xmm2,DWORD PTR [ecx+0xc]
10100e77:	f3 0f 10 60 04       	movss  xmm4,DWORD PTR [eax+0x4]
10100e7c:	f3 0f 10 68 08       	movss  xmm5,DWORD PTR [eax+0x8]
10100e81:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10100e85:	f3 0f 10 59 10       	movss  xmm3,DWORD PTR [ecx+0x10]
10100e8a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10100e8d:	f2 0f 59 05 88 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e88
10100e94:	10 
10100e95:	66 0f 5a f0          	cvtpd2ps xmm6,xmm0
10100e99:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
10100e9e:	f3 0f 59 ee          	mulss  xmm5,xmm6
10100ea2:	f3 0f 59 ce          	mulss  xmm1,xmm6
10100ea6:	f3 0f 59 e6          	mulss  xmm4,xmm6
10100eaa:	f3 0f 5c dd          	subss  xmm3,xmm5
10100eae:	f3 0f 5c c1          	subss  xmm0,xmm1
10100eb2:	f3 0f 5c d4          	subss  xmm2,xmm4
10100eb6:	f3 0f 11 5d e8       	movss  DWORD PTR [ebp-0x18],xmm3
10100ebb:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
10100ec0:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
10100ec5:	f3 0f 10 81 f4 00 00 	movss  xmm0,DWORD PTR [ecx+0xf4]
10100ecc:	00 
10100ecd:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
10100ed2:	f3 0f 10 51 10       	movss  xmm2,DWORD PTR [ecx+0x10]
10100ed7:	0f 5a c0             	cvtps2pd xmm0,xmm0
10100eda:	f3 0f 10 58 04       	movss  xmm3,DWORD PTR [eax+0x4]
10100edf:	f2 0f 59 05 88 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e88
10100ee6:	10 
10100ee7:	f3 0f 10 60 08       	movss  xmm4,DWORD PTR [eax+0x8]
10100eec:	66 0f 5a e8          	cvtpd2ps xmm5,xmm0
10100ef0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10100ef4:	f3 0f 59 c5          	mulss  xmm0,xmm5
10100ef8:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
10100efd:	8d 4d e0             	lea    ecx,[ebp-0x20]
10100f00:	51                   	push   ecx
10100f01:	50                   	push   eax
10100f02:	8d 4d a0             	lea    ecx,[ebp-0x60]
10100f05:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10100f0a:	0f 28 c5             	movaps xmm0,xmm5
10100f0d:	f3 0f 59 c3          	mulss  xmm0,xmm3
10100f11:	f3 0f 59 ec          	mulss  xmm5,xmm4
10100f15:	f3 0f 58 c1          	addss  xmm0,xmm1
10100f19:	f3 0f 10 0d d0 13 1a 	movss  xmm1,DWORD PTR ds:0x101a13d0
10100f20:	10 
10100f21:	f3 0f 58 ea          	addss  xmm5,xmm2
10100f25:	f3 0f 11 45 d8       	movss  DWORD PTR [ebp-0x28],xmm0
10100f2a:	f3 0f 11 6d dc       	movss  DWORD PTR [ebp-0x24],xmm5
10100f2f:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
10100f34:	f3 0f 10 58 08       	movss  xmm3,DWORD PTR [eax+0x8]
10100f39:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10100f3d:	f3 0f 59 c1          	mulss  xmm0,xmm1
10100f41:	f3 0f 59 d1          	mulss  xmm2,xmm1
10100f45:	f3 0f 59 d9          	mulss  xmm3,xmm1
10100f49:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
10100f4e:	f3 0f 11 55 cc       	movss  DWORD PTR [ebp-0x34],xmm2
10100f53:	f3 0f 11 5d d0       	movss  DWORD PTR [ebp-0x30],xmm3
10100f58:	e8 a3 1c fd ff       	call   0x100d2c00
10100f5d:	8d 45 d4             	lea    eax,[ebp-0x2c]
10100f60:	50                   	push   eax
10100f61:	8d 45 c8             	lea    eax,[ebp-0x38]
10100f64:	50                   	push   eax
10100f65:	8d 4d 8c             	lea    ecx,[ebp-0x74]
10100f68:	e8 93 1c fd ff       	call   0x100d2c00
10100f6d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10100f70:	8d 4d b4             	lea    ecx,[ebp-0x4c]
10100f73:	83 c0 08             	add    eax,0x8
10100f76:	50                   	push   eax
10100f77:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10100f7c:	83 c0 28             	add    eax,0x28
10100f7f:	50                   	push   eax
10100f80:	e8 7b 1c fd ff       	call   0x100d2c00
10100f85:	8d 8b 68 03 00 00    	lea    ecx,[ebx+0x368]
10100f8b:	e8 00 68 f1 ff       	call   0x10017790
10100f90:	85 c0                	test   eax,eax
10100f92:	8b cb                	mov    ecx,ebx
10100f94:	0f 45 c8             	cmovne ecx,eax
10100f97:	33 ff                	xor    edi,edi
10100f99:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
10100f9c:	8d 99 70 03 00 00    	lea    ebx,[ecx+0x370]
10100fa2:	83 ff 04             	cmp    edi,0x4
10100fa5:	72 04                	jb     0x10100fab
10100fa7:	8b f1                	mov    esi,ecx
10100fa9:	eb 09                	jmp    0x10100fb4
10100fab:	8b cb                	mov    ecx,ebx
10100fad:	e8 de 67 f1 ff       	call   0x10017790
10100fb2:	8b f0                	mov    esi,eax
10100fb4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10100fb7:	85 f6                	test   esi,esi
10100fb9:	74 40                	je     0x10100ffb
10100fbb:	3b f0                	cmp    esi,eax
10100fbd:	74 3c                	je     0x10100ffb
10100fbf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10100fc2:	8d 4d b4             	lea    ecx,[ebp-0x4c]
10100fc5:	83 c0 08             	add    eax,0x8
10100fc8:	50                   	push   eax
10100fc9:	e8 82 1c fd ff       	call   0x100d2c50
10100fce:	85 c0                	test   eax,eax
10100fd0:	74 26                	je     0x10100ff8
10100fd2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10100fd5:	8d 4d a0             	lea    ecx,[ebp-0x60]
10100fd8:	83 c0 08             	add    eax,0x8
10100fdb:	50                   	push   eax
10100fdc:	e8 6f 1c fd ff       	call   0x100d2c50
10100fe1:	85 c0                	test   eax,eax
10100fe3:	74 13                	je     0x10100ff8
10100fe5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10100fe8:	8d 4d 8c             	lea    ecx,[ebp-0x74]
10100feb:	83 c0 08             	add    eax,0x8
10100fee:	50                   	push   eax
10100fef:	e8 5c 1c fd ff       	call   0x100d2c50
10100ff4:	85 c0                	test   eax,eax
10100ff6:	75 76                	jne    0x1010106e
10100ff8:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10100ffb:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
10100ffe:	47                   	inc    edi
10100fff:	83 c3 08             	add    ebx,0x8
10101002:	83 ff 05             	cmp    edi,0x5
10101005:	7c 9b                	jl     0x10100fa2
10101007:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1010100b:	74 53                	je     0x10101060
1010100d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10101010:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10101016:	ff 15 8c 2f 22 10    	call   DWORD PTR ds:0x10222f8c
1010101c:	8b f0                	mov    esi,eax
1010101e:	83 c4 04             	add    esp,0x4
10101021:	85 f6                	test   esi,esi
10101023:	74 3b                	je     0x10101060
10101025:	56                   	push   esi
10101026:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
1010102c:	83 c4 04             	add    esp,0x4
1010102f:	85 c0                	test   eax,eax
10101031:	74 2d                	je     0x10101060
10101033:	81 c6 88 00 00 00    	add    esi,0x88
10101039:	8d 4d b4             	lea    ecx,[ebp-0x4c]
1010103c:	56                   	push   esi
1010103d:	e8 0e 1c fd ff       	call   0x100d2c50
10101042:	85 c0                	test   eax,eax
10101044:	74 1a                	je     0x10101060
10101046:	56                   	push   esi
10101047:	8d 4d a0             	lea    ecx,[ebp-0x60]
1010104a:	e8 01 1c fd ff       	call   0x100d2c50
1010104f:	85 c0                	test   eax,eax
10101051:	74 0d                	je     0x10101060
10101053:	56                   	push   esi
10101054:	8d 4d 8c             	lea    ecx,[ebp-0x74]
10101057:	e8 f4 1b fd ff       	call   0x100d2c50
1010105c:	85 c0                	test   eax,eax
1010105e:	75 0e                	jne    0x1010106e
10101060:	5e                   	pop    esi
10101061:	5f                   	pop    edi
10101062:	b8 01 00 00 00       	mov    eax,0x1
10101067:	5b                   	pop    ebx
10101068:	8b e5                	mov    esp,ebp
1010106a:	5d                   	pop    ebp
1010106b:	c2 04 00             	ret    0x4
1010106e:	5e                   	pop    esi
1010106f:	5f                   	pop    edi
10101070:	33 c0                	xor    eax,eax
10101072:	5b                   	pop    ebx
10101073:	8b e5                	mov    esp,ebp
10101075:	5d                   	pop    ebp
10101076:	c2 04 00             	ret    0x4
