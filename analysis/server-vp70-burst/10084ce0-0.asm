
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10084ce0 <.text+0x83ce0>:
10084ce0:	55                   	push   ebp
10084ce1:	8b ec                	mov    ebp,esp
10084ce3:	83 ec 50             	sub    esp,0x50
10084ce6:	56                   	push   esi
10084ce7:	8b f1                	mov    esi,ecx
10084ce9:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10084cf0:	0f 85 96 05 00 00    	jne    0x1008528c
10084cf6:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10084cfd:	0f 85 89 05 00 00    	jne    0x1008528c
10084d03:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084d09:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084d0c:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
10084d13:	75 62                	jne    0x10084d77
10084d15:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084d1a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084d1e:	0f 2f 86 b0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1b0]
10084d25:	0f 86 61 05 00 00    	jbe    0x1008528c
10084d2b:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10084d32:	8b 06                	mov    eax,DWORD PTR [esi]
10084d34:	6a 00                	push   0x0
10084d36:	6a 01                	push   0x1
10084d38:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10084d3e:	74 04                	je     0x10084d44
10084d40:	6a 0b                	push   0xb
10084d42:	eb 02                	jmp    0x10084d46
10084d44:	6a 05                	push   0x5
10084d46:	ff d0                	call   eax
10084d48:	8b 06                	mov    eax,DWORD PTR [esi]
10084d4a:	8b ce                	mov    ecx,esi
10084d4c:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10084d52:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084d57:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10084d5b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10084d5e:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10084d65:	10 
10084d66:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10084d6a:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10084d71:	00 
10084d72:	5e                   	pop    esi
10084d73:	8b e5                	mov    esp,ebp
10084d75:	5d                   	pop    ebp
10084d76:	c3                   	ret
10084d77:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10084d7e:	7f 16                	jg     0x10084d96
10084d80:	83 be b8 01 00 00 00 	cmp    DWORD PTR [esi+0x1b8],0x0
10084d87:	75 8c                	jne    0x10084d15
10084d89:	8b 06                	mov    eax,DWORD PTR [esi]
10084d8b:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10084d91:	5e                   	pop    esi
10084d92:	8b e5                	mov    esp,ebp
10084d94:	5d                   	pop    ebp
10084d95:	c3                   	ret
10084d96:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10084d9b:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
10084da2:	10 
10084da3:	6a 01                	push   0x1
10084da5:	ff b6 fc 01 00 00    	push   DWORD PTR [esi+0x1fc]
10084dab:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10084db0:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
10084db5:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
10084dba:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
10084dbf:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
10084dc4:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
10084dc9:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
10084dce:	f3 0f 59 c8          	mulss  xmm1,xmm0
10084dd2:	51                   	push   ecx
10084dd3:	f3 0f 59 f8          	mulss  xmm7,xmm0
10084dd7:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10084ddc:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
10084de1:	f3 0f 59 c8          	mulss  xmm1,xmm0
10084de5:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
10084dec:	10 
10084ded:	f3 0f 59 d8          	mulss  xmm3,xmm0
10084df1:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10084df6:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
10084dfb:	f3 0f 59 c8          	mulss  xmm1,xmm0
10084dff:	f3 0f 59 d0          	mulss  xmm2,xmm0
10084e03:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
10084e0a:	10 
10084e0b:	f3 0f 59 e8          	mulss  xmm5,xmm0
10084e0f:	f3 0f 59 e0          	mulss  xmm4,xmm0
10084e13:	f3 0f 59 f0          	mulss  xmm6,xmm0
10084e17:	f3 0f 58 e9          	addss  xmm5,xmm1
10084e1b:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
10084e22:	10 
10084e23:	f3 0f 58 e2          	addss  xmm4,xmm2
10084e27:	f3 0f 58 f3          	addss  xmm6,xmm3
10084e2b:	f3 0f 58 ef          	addss  xmm5,xmm7
10084e2f:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
10084e34:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
10084e39:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
10084e3e:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
10084e43:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
10084e48:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
10084e4d:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10084e52:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10084e57:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10084e5c:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10084e61:	f3 0f 59 c8          	mulss  xmm1,xmm0
10084e65:	f3 0f 59 f0          	mulss  xmm6,xmm0
10084e69:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10084e6e:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10084e73:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084e76:	f3 0f 59 f8          	mulss  xmm7,xmm0
10084e7a:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10084e81:	10 
10084e82:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10084e89:	00 
10084e8a:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10084e91:	00 
10084e92:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10084e97:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10084e9c:	f3 0f 59 d8          	mulss  xmm3,xmm0
10084ea0:	f3 0f 59 c8          	mulss  xmm1,xmm0
10084ea4:	f3 0f 59 d0          	mulss  xmm2,xmm0
10084ea8:	f3 0f 58 eb          	addss  xmm5,xmm3
10084eac:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10084eb3:	00 
10084eb4:	f3 0f 58 e1          	addss  xmm4,xmm1
10084eb8:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10084ebd:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
10084ec2:	f3 0f 58 e6          	addss  xmm4,xmm6
10084ec6:	f3 0f 58 c2          	addss  xmm0,xmm2
10084eca:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
10084ecf:	f3 0f 11 65 e4       	movss  DWORD PTR [ebp-0x1c],xmm4
10084ed4:	f3 0f 58 c7          	addss  xmm0,xmm7
10084ed8:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10084edd:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10084ee2:	8d 45 ec             	lea    eax,[ebp-0x14]
10084ee5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10084eea:	50                   	push   eax
10084eeb:	8d 45 e0             	lea    eax,[ebp-0x20]
10084eee:	50                   	push   eax
10084eef:	e8 7c 80 09 00       	call   0x1011cf70
10084ef4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084efa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084efd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084f03:	6a 00                	push   0x0
10084f05:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10084f0b:	6a 01                	push   0x1
10084f0d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10084f13:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10084f16:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10084f1c:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10084f22:	50                   	push   eax
10084f23:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10084f29:	68 e4 b5 1a 10       	push   0x101ab5e4
10084f2e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10084f34:	6a 01                	push   0x1
10084f36:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10084f3c:	68 8c dd 1a 10       	push   0x101add8c
10084f41:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10084f47:	6a 00                	push   0x0
10084f49:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10084f4f:	83 c4 3c             	add    esp,0x3c
10084f52:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10084f58:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10084f5e:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
10084f65:	75 06                	jne    0x10084f6d
10084f67:	ff 8e e4 01 00 00    	dec    DWORD PTR [esi+0x1e4]
10084f6d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10084f70:	83 c0 74             	add    eax,0x74
10084f73:	50                   	push   eax
10084f74:	e8 a7 43 09 00       	call   0x10119320
10084f79:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10084f7f:	8d 55 b0             	lea    edx,[ebp-0x50]
10084f82:	83 c4 04             	add    esp,0x4
10084f85:	8b 01                	mov    eax,DWORD PTR [ecx]
10084f87:	52                   	push   edx
10084f88:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10084f8e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10084f94:	6a 00                	push   0x0
10084f96:	68 64 e4 1b 10       	push   0x101be464
10084f9b:	e8 a0 52 06 00       	call   0x100ea240
10084fa0:	6a 02                	push   0x2
10084fa2:	6a 00                	push   0x0
10084fa4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10084faa:	83 c4 08             	add    esp,0x8
10084fad:	83 e8 00             	sub    eax,0x0
10084fb0:	74 33                	je     0x10084fe5
10084fb2:	83 e8 01             	sub    eax,0x1
10084fb5:	74 12                	je     0x10084fc9
10084fb7:	83 e8 01             	sub    eax,0x1
10084fba:	75 4e                	jne    0x1008500a
10084fbc:	83 ec 0c             	sub    esp,0xc
10084fbf:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0xbf800000
10084fc6:	bf 
10084fc7:	eb 27                	jmp    0x10084ff0
10084fc9:	83 ec 0c             	sub    esp,0xc
10084fcc:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10084fd3:	3f 
10084fd4:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10084fdb:	3f 
10084fdc:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10084fe3:	eb 1a                	jmp    0x10084fff
10084fe5:	83 ec 0c             	sub    esp,0xc
10084fe8:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10084fef:	3f 
10084ff0:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10084ff7:	3f 
10084ff8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10084fff:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10085005:	e8 a6 41 07 00       	call   0x100f91b0
1008500a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085010:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
10085017:	10 
10085018:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1008501b:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
10085022:	40 00 00 
10085025:	74 0d                	je     0x10085034
10085027:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
1008502e:	10 
1008502f:	0f 28 d0             	movaps xmm2,xmm0
10085032:	eb 18                	jmp    0x1008504c
10085034:	f3 0f 10 0d 24 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9724
1008503b:	10 
1008503c:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
10085043:	10 
10085044:	f3 0f 10 15 6c e0 1a 	movss  xmm2,DWORD PTR ds:0x101ae06c
1008504b:	10 
1008504c:	83 ec 10             	sub    esp,0x10
1008504f:	83 c0 08             	add    eax,0x8
10085052:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
10085059:	40 
1008505a:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
10085060:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10085066:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1008506b:	50                   	push   eax
1008506c:	e8 6f 4d 09 00       	call   0x10119de0
10085071:	8b 06                	mov    eax,DWORD PTR [esi]
10085073:	83 c4 14             	add    esp,0x14
10085076:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1008507d:	8b ce                	mov    ecx,esi
1008507f:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10085085:	6a 00                	push   0x0
10085087:	6a 01                	push   0x1
10085089:	74 04                	je     0x1008508f
1008508b:	6a 0a                	push   0xa
1008508d:	eb 02                	jmp    0x10085091
1008508f:	6a 04                	push   0x4
10085091:	ff d0                	call   eax
10085093:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10085099:	6a 05                	push   0x5
1008509b:	e8 b0 d9 06 00       	call   0x100f2a50
100850a0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100850a6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100850a9:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
100850b0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100850b6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100850b9:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
100850be:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
100850c3:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
100850c8:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
100850cd:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
100850d2:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
100850d7:	8d 45 d4             	lea    eax,[ebp-0x2c]
100850da:	50                   	push   eax
100850db:	f3 0f 11 55 d4       	movss  DWORD PTR [ebp-0x2c],xmm2
100850e0:	f3 0f 11 4d d8       	movss  DWORD PTR [ebp-0x28],xmm1
100850e5:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
100850ea:	e8 31 42 09 00       	call   0x10119320
100850ef:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100850f5:	8d 55 bc             	lea    edx,[ebp-0x44]
100850f8:	83 c4 04             	add    esp,0x4
100850fb:	8b 01                	mov    eax,DWORD PTR [ecx]
100850fd:	52                   	push   edx
100850fe:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10085104:	51                   	push   ecx
10085105:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1008510b:	8d 45 c8             	lea    eax,[ebp-0x38]
1008510e:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
10085115:	50                   	push   eax
10085116:	e8 85 ad 05 00       	call   0x100dfea0
1008511b:	f3 0f 10 86 98 01 00 	movss  xmm0,DWORD PTR [esi+0x198]
10085122:	00 
10085123:	f3 0f 58 86 9c 01 00 	addss  xmm0,DWORD PTR [esi+0x19c]
1008512a:	00 
1008512b:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
10085132:	00 
10085133:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085138:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008513c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085142:	0f 5a c0             	cvtps2pd xmm0,xmm0
10085145:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1008514c:	10 
1008514d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10085151:	f3 0f 11 86 a0 01 00 	movss  DWORD PTR [esi+0x1a0],xmm0
10085158:	00 
10085159:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
1008515f:	ff 70 04             	push   DWORD PTR [eax+0x4]
10085162:	f3 0f 2c 05 58 68 22 	cvttss2si eax,DWORD PTR ds:0x10226858
10085169:	10 
1008516a:	50                   	push   eax
1008516b:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
10085171:	6a 02                	push   0x2
10085173:	6a 03                	push   0x3
10085175:	83 ec 10             	sub    esp,0x10
10085178:	8b cc                	mov    ecx,esp
1008517a:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10085181:	46 
10085182:	83 ec 0c             	sub    esp,0xc
10085185:	89 01                	mov    DWORD PTR [ecx],eax
10085187:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
1008518d:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10085190:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10085196:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10085199:	8b c4                	mov    eax,esp
1008519b:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [ebp-0x38]
100851a0:	83 ec 0c             	sub    esp,0xc
100851a3:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100851a7:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
100851ac:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100851b1:	f3 0f 10 45 d0       	movss  xmm0,DWORD PTR [ebp-0x30]
100851b6:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100851bb:	8b c4                	mov    eax,esp
100851bd:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [ebp-0x44]
100851c2:	6a 01                	push   0x1
100851c4:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100851c8:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
100851cd:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100851d2:	f3 0f 10 45 c4       	movss  xmm0,DWORD PTR [ebp-0x3c]
100851d7:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100851dc:	8d 45 d4             	lea    eax,[ebp-0x2c]
100851df:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100851e5:	50                   	push   eax
100851e6:	e8 b5 3a 00 00       	call   0x10088ca0
100851eb:	6a 64                	push   0x64
100851ed:	6a 00                	push   0x0
100851ef:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100851f5:	83 ec 08             	sub    esp,0x8
100851f8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100851fb:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10085202:	3f 
10085203:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008520a:	68 7c e3 1b 10       	push   0x101be37c
1008520f:	6a 01                	push   0x1
10085211:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10085217:	e8 d4 77 07 00       	call   0x100fc9f0
1008521c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10085222:	83 c4 18             	add    esp,0x18
10085225:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
1008522c:	e8 cf 3e 07 00       	call   0x100f9100
10085231:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085237:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
1008523e:	00 00 00 
10085241:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085246:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1008524a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085250:	0f 5a c0             	cvtps2pd xmm0,xmm0
10085253:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
1008525a:	10 
1008525b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008525f:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10085266:	00 
10085267:	ff 86 f8 01 00 00    	inc    DWORD PTR [esi+0x1f8]
1008526d:	83 be f8 01 00 00 03 	cmp    DWORD PTR [esi+0x1f8],0x3
10085274:	7d 16                	jge    0x1008528c
10085276:	8b 06                	mov    eax,DWORD PTR [esi]
10085278:	51                   	push   ecx
10085279:	8b ce                	mov    ecx,esi
1008527b:	c7 04 24 1b 2f dd 3c 	mov    DWORD PTR [esp],0x3cdd2f1b
10085282:	ff 50 08             	call   DWORD PTR [eax+0x8]
10085285:	c7 46 78 e0 4c 08 10 	mov    DWORD PTR [esi+0x78],0x10084ce0
1008528c:	5e                   	pop    esi
1008528d:	8b e5                	mov    esp,ebp
1008528f:	5d                   	pop    ebp
10085290:	c3                   	ret
