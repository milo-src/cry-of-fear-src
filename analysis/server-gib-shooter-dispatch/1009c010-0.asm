
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009c010 <.text+0x9b010>:
1009c010:	55                   	push   ebp
1009c011:	8b ec                	mov    ebp,esp
1009c013:	83 e4 c0             	and    esp,0xffffffc0
1009c016:	83 ec 74             	sub    esp,0x74
1009c019:	53                   	push   ebx
1009c01a:	56                   	push   esi
1009c01b:	8b f1                	mov    esi,ecx
1009c01d:	57                   	push   edi
1009c01e:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
1009c025:	00 
1009c026:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1009c02d:	9f                   	lahf
1009c02e:	f6 c4 44             	test   ah,0x44
1009c031:	7a 16                	jp     0x1009c049
1009c033:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
1009c039:	8b d8                	mov    ebx,eax
1009c03b:	89 5c 24 24          	mov    DWORD PTR [esp+0x24],ebx
1009c03f:	85 c0                	test   eax,eax
1009c041:	0f 8e 72 05 00 00    	jle    0x1009c5b9
1009c047:	eb 17                	jmp    0x1009c060
1009c049:	8b 06                	mov    eax,DWORD PTR [esi]
1009c04b:	bb 01 00 00 00       	mov    ebx,0x1
1009c050:	51                   	push   ecx
1009c051:	89 5c 24 28          	mov    DWORD PTR [esp+0x28],ebx
1009c055:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009c05a:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009c05d:	0f 1f 00             	nop    DWORD PTR [eax]
1009c060:	8b 8e 10 01 00 00    	mov    ecx,DWORD PTR [esi+0x110]
1009c066:	85 c9                	test   ecx,ecx
1009c068:	74 2e                	je     0x1009c098
1009c06a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c06f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009c075:	03 c1                	add    eax,ecx
1009c077:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1009c07d:	50                   	push   eax
1009c07e:	e8 0d b7 f7 ff       	call   0x10017790
1009c083:	50                   	push   eax
1009c084:	e8 57 c1 01 00       	call   0x100b81e0
1009c089:	d9 5c 24 38          	fstp   DWORD PTR [esp+0x38]
1009c08d:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
1009c093:	83 c4 08             	add    esp,0x8
1009c096:	eb 08                	jmp    0x1009c0a0
1009c098:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1009c09f:	10 
1009c0a0:	8b 8e 0c 01 00 00    	mov    ecx,DWORD PTR [esi+0x10c]
1009c0a6:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
1009c0ac:	85 c9                	test   ecx,ecx
1009c0ae:	0f 84 20 01 00 00    	je     0x1009c1d4
1009c0b4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c0b9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009c0bf:	03 c1                	add    eax,ecx
1009c0c1:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1009c0c7:	50                   	push   eax
1009c0c8:	e8 c3 b6 f7 ff       	call   0x10017790
1009c0cd:	50                   	push   eax
1009c0ce:	8d 44 24 70          	lea    eax,[esp+0x70]
1009c0d2:	56                   	push   esi
1009c0d3:	50                   	push   eax
1009c0d4:	e8 67 c1 01 00       	call   0x100b8240
1009c0d9:	83 c4 10             	add    esp,0x10
1009c0dc:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1009c0e0:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1009c0e3:	66 0f d6 44 24 44    	movq   QWORD PTR [esp+0x44],xmm0
1009c0e9:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
1009c0ef:	f3 0f 10 54 24 48    	movss  xmm2,DWORD PTR [esp+0x48]
1009c0f5:	0f 28 c8             	movaps xmm1,xmm0
1009c0f8:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c0fc:	89 44 24 4c          	mov    DWORD PTR [esp+0x4c],eax
1009c100:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1009c106:	0f 28 c2             	movaps xmm0,xmm2
1009c109:	f3 0f 59 c2          	mulss  xmm0,xmm2
1009c10d:	f3 0f 11 54 24 2c    	movss  DWORD PTR [esp+0x2c],xmm2
1009c113:	f3 0f 10 54 24 4c    	movss  xmm2,DWORD PTR [esp+0x4c]
1009c119:	f3 0f 58 c8          	addss  xmm1,xmm0
1009c11d:	f3 0f 11 54 24 28    	movss  DWORD PTR [esp+0x28],xmm2
1009c123:	0f 28 c2             	movaps xmm0,xmm2
1009c126:	f3 0f 59 c2          	mulss  xmm0,xmm2
1009c12a:	f3 0f 58 c8          	addss  xmm1,xmm0
1009c12e:	0f 5a c1             	cvtps2pd xmm0,xmm1
1009c131:	0f 57 c9             	xorps  xmm1,xmm1
1009c134:	66 0f 2e c8          	ucomisd xmm1,xmm0
1009c138:	77 06                	ja     0x1009c140
1009c13a:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1009c13e:	eb 05                	jmp    0x1009c145
1009c140:	e8 4b fd 0c 00       	call   0x1016be90
1009c145:	0f 57 c9             	xorps  xmm1,xmm1
1009c148:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1009c14c:	0f 2e 0d 70 13 1a 10 	ucomiss xmm1,DWORD PTR ds:0x101a1370
1009c153:	0f 28 c1             	movaps xmm0,xmm1
1009c156:	f3 0f 59 44 24 20    	mulss  xmm0,DWORD PTR [esp+0x20]
1009c15c:	9f                   	lahf
1009c15d:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
1009c163:	f6 c4 44             	test   ah,0x44
1009c166:	7a 24                	jp     0x1009c18c
1009c168:	c7 44 24 50 00 00 00 	mov    DWORD PTR [esp+0x50],0x0
1009c16f:	00 
1009c170:	c7 44 24 54 00 00 00 	mov    DWORD PTR [esp+0x54],0x0
1009c177:	00 
1009c178:	f3 0f 7e 44 24 50    	movq   xmm0,QWORD PTR [esp+0x50]
1009c17e:	c7 44 24 58 00 00 80 	mov    DWORD PTR [esp+0x58],0x3f800000
1009c185:	3f 
1009c186:	8b 44 24 58          	mov    eax,DWORD PTR [esp+0x58]
1009c18a:	eb 53                	jmp    0x1009c1df
1009c18c:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1009c193:	10 
1009c194:	f3 0f 5e c1          	divss  xmm0,xmm1
1009c198:	f3 0f 10 4c 24 30    	movss  xmm1,DWORD PTR [esp+0x30]
1009c19e:	f3 0f 10 54 24 2c    	movss  xmm2,DWORD PTR [esp+0x2c]
1009c1a4:	f3 0f 10 5c 24 28    	movss  xmm3,DWORD PTR [esp+0x28]
1009c1aa:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c1ae:	f3 0f 59 d0          	mulss  xmm2,xmm0
1009c1b2:	f3 0f 59 d8          	mulss  xmm3,xmm0
1009c1b6:	f3 0f 11 4c 24 50    	movss  DWORD PTR [esp+0x50],xmm1
1009c1bc:	f3 0f 11 54 24 54    	movss  DWORD PTR [esp+0x54],xmm2
1009c1c2:	f3 0f 7e 44 24 50    	movq   xmm0,QWORD PTR [esp+0x50]
1009c1c8:	f3 0f 11 5c 24 58    	movss  DWORD PTR [esp+0x58],xmm3
1009c1ce:	8b 44 24 58          	mov    eax,DWORD PTR [esp+0x58]
1009c1d2:	eb 0b                	jmp    0x1009c1df
1009c1d4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c1d7:	f3 0f 7e 40 44       	movq   xmm0,QWORD PTR [eax+0x44]
1009c1dc:	8b 40 4c             	mov    eax,DWORD PTR [eax+0x4c]
1009c1df:	83 ec 08             	sub    esp,0x8
1009c1e2:	89 44 24 54          	mov    DWORD PTR [esp+0x54],eax
1009c1e6:	66 0f d6 44 24 4c    	movq   QWORD PTR [esp+0x4c],xmm0
1009c1ec:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1009c1f3:	3f 
1009c1f4:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
1009c1fb:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1009c201:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c206:	f3 0f 10 a6 fc 00 00 	movss  xmm4,DWORD PTR [esi+0xfc]
1009c20d:	00 
1009c20e:	d9 5c 24 38          	fstp   DWORD PTR [esp+0x38]
1009c212:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
1009c218:	f3 0f 10 58 40       	movss  xmm3,DWORD PTR [eax+0x40]
1009c21d:	f3 0f 10 48 44       	movss  xmm1,DWORD PTR [eax+0x44]
1009c222:	f3 0f 10 50 48       	movss  xmm2,DWORD PTR [eax+0x48]
1009c227:	f3 0f 59 d8          	mulss  xmm3,xmm0
1009c22b:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1009c232:	3f 
1009c233:	f3 0f 59 d0          	mulss  xmm2,xmm0
1009c237:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
1009c23e:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c242:	0f 28 c4             	movaps xmm0,xmm4
1009c245:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009c249:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
1009c24f:	0f 28 c4             	movaps xmm0,xmm4
1009c252:	f3 0f 59 c1          	mulss  xmm0,xmm1
1009c256:	f3 0f 59 e2          	mulss  xmm4,xmm2
1009c25a:	f3 0f 11 44 24 3c    	movss  DWORD PTR [esp+0x3c],xmm0
1009c260:	f3 0f 11 64 24 44    	movss  DWORD PTR [esp+0x44],xmm4
1009c266:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1009c26c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c271:	f3 0f 10 a6 fc 00 00 	movss  xmm4,DWORD PTR [esi+0xfc]
1009c278:	00 
1009c279:	d9 5c 24 38          	fstp   DWORD PTR [esp+0x38]
1009c27d:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
1009c283:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
1009c288:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1009c28d:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
1009c292:	f3 0f 59 d8          	mulss  xmm3,xmm0
1009c296:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1009c29d:	3f 
1009c29e:	f3 0f 59 d0          	mulss  xmm2,xmm0
1009c2a2:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
1009c2a9:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c2ad:	0f 28 c4             	movaps xmm0,xmm4
1009c2b0:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009c2b4:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1009c2ba:	0f 28 c4             	movaps xmm0,xmm4
1009c2bd:	f3 0f 59 c1          	mulss  xmm0,xmm1
1009c2c1:	f3 0f 59 e2          	mulss  xmm4,xmm2
1009c2c5:	f3 0f 11 44 24 40    	movss  DWORD PTR [esp+0x40],xmm0
1009c2cb:	f3 0f 11 64 24 48    	movss  DWORD PTR [esp+0x48],xmm4
1009c2d1:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1009c2d7:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
1009c2dd:	83 c4 08             	add    esp,0x8
1009c2e0:	f3 0f 10 a6 fc 00 00 	movss  xmm4,DWORD PTR [esi+0xfc]
1009c2e7:	00 
1009c2e8:	d9 5c 24 30          	fstp   DWORD PTR [esp+0x30]
1009c2ec:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
1009c2f2:	f3 0f 10 5f 34       	movss  xmm3,DWORD PTR [edi+0x34]
1009c2f7:	f3 0f 10 4f 38       	movss  xmm1,DWORD PTR [edi+0x38]
1009c2fc:	f3 0f 10 57 3c       	movss  xmm2,DWORD PTR [edi+0x3c]
1009c301:	f3 0f 59 d8          	mulss  xmm3,xmm0
1009c305:	f3 0f 59 d0          	mulss  xmm2,xmm0
1009c309:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c30d:	0f 28 c4             	movaps xmm0,xmm4
1009c310:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009c314:	0f 28 dc             	movaps xmm3,xmm4
1009c317:	f3 0f 59 e2          	mulss  xmm4,xmm2
1009c31b:	f3 0f 10 54 24 44    	movss  xmm2,DWORD PTR [esp+0x44]
1009c321:	f3 0f 58 54 24 2c    	addss  xmm2,DWORD PTR [esp+0x2c]
1009c327:	f3 0f 59 d9          	mulss  xmm3,xmm1
1009c32b:	f3 0f 58 54 24 28    	addss  xmm2,DWORD PTR [esp+0x28]
1009c331:	f3 0f 58 d0          	addss  xmm2,xmm0
1009c335:	f3 0f 10 44 24 48    	movss  xmm0,DWORD PTR [esp+0x48]
1009c33b:	f3 0f 58 44 24 34    	addss  xmm0,DWORD PTR [esp+0x34]
1009c341:	f3 0f 11 54 24 30    	movss  DWORD PTR [esp+0x30],xmm2
1009c347:	f3 0f 58 44 24 38    	addss  xmm0,DWORD PTR [esp+0x38]
1009c34d:	f3 0f 58 c3          	addss  xmm0,xmm3
1009c351:	f3 0f 10 5c 24 4c    	movss  xmm3,DWORD PTR [esp+0x4c]
1009c357:	f3 0f 58 5c 24 3c    	addss  xmm3,DWORD PTR [esp+0x3c]
1009c35d:	0f 28 c8             	movaps xmm1,xmm0
1009c360:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
1009c366:	f3 0f 58 5c 24 40    	addss  xmm3,DWORD PTR [esp+0x40]
1009c36c:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009c370:	f3 0f 58 dc          	addss  xmm3,xmm4
1009c374:	f3 0f 11 5c 24 40    	movss  DWORD PTR [esp+0x40],xmm3
1009c37a:	0f 28 c2             	movaps xmm0,xmm2
1009c37d:	f3 0f 59 c2          	mulss  xmm0,xmm2
1009c381:	f3 0f 58 c8          	addss  xmm1,xmm0
1009c385:	0f 28 c3             	movaps xmm0,xmm3
1009c388:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009c38c:	f3 0f 58 c8          	addss  xmm1,xmm0
1009c390:	0f 5a c1             	cvtps2pd xmm0,xmm1
1009c393:	0f 57 c9             	xorps  xmm1,xmm1
1009c396:	66 0f 2e c8          	ucomisd xmm1,xmm0
1009c39a:	77 06                	ja     0x1009c3a2
1009c39c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1009c3a0:	eb 05                	jmp    0x1009c3a7
1009c3a2:	e8 e9 fa 0c 00       	call   0x1016be90
1009c3a7:	0f 57 c9             	xorps  xmm1,xmm1
1009c3aa:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1009c3ae:	0f 57 c0             	xorps  xmm0,xmm0
1009c3b1:	0f 2e c8             	ucomiss xmm1,xmm0
1009c3b4:	9f                   	lahf
1009c3b5:	f6 c4 44             	test   ah,0x44
1009c3b8:	7a 16                	jp     0x1009c3d0
1009c3ba:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
1009c3c0:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1009c3c6:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1009c3cd:	10 
1009c3ce:	eb 30                	jmp    0x1009c400
1009c3d0:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1009c3d7:	10 
1009c3d8:	f3 0f 5e c1          	divss  xmm0,xmm1
1009c3dc:	0f 28 c8             	movaps xmm1,xmm0
1009c3df:	f3 0f 59 4c 24 30    	mulss  xmm1,DWORD PTR [esp+0x30]
1009c3e5:	f3 0f 11 4c 24 28    	movss  DWORD PTR [esp+0x28],xmm1
1009c3eb:	0f 28 c8             	movaps xmm1,xmm0
1009c3ee:	f3 0f 59 4c 24 38    	mulss  xmm1,DWORD PTR [esp+0x38]
1009c3f4:	f3 0f 59 44 24 40    	mulss  xmm0,DWORD PTR [esp+0x40]
1009c3fa:	f3 0f 11 4c 24 2c    	movss  DWORD PTR [esp+0x2c],xmm1
1009c400:	8b 8e 08 01 00 00    	mov    ecx,DWORD PTR [esi+0x108]
1009c406:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
1009c40c:	85 c9                	test   ecx,ecx
1009c40e:	74 2c                	je     0x1009c43c
1009c410:	8b 87 98 00 00 00    	mov    eax,DWORD PTR [edi+0x98]
1009c416:	03 c1                	add    eax,ecx
1009c418:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1009c41e:	50                   	push   eax
1009c41f:	e8 6c b3 f7 ff       	call   0x10017790
1009c424:	50                   	push   eax
1009c425:	8d 44 24 7c          	lea    eax,[esp+0x7c]
1009c429:	56                   	push   esi
1009c42a:	50                   	push   eax
1009c42b:	e8 e0 bc 01 00       	call   0x100b8110
1009c430:	83 c4 10             	add    esp,0x10
1009c433:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1009c437:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1009c43a:	eb 0b                	jmp    0x1009c447
1009c43c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c43f:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
1009c444:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
1009c447:	f3 0f 10 5c 24 20    	movss  xmm3,DWORD PTR [esp+0x20]
1009c44d:	83 ec 0c             	sub    esp,0xc
1009c450:	f3 0f 10 4c 24 34    	movss  xmm1,DWORD PTR [esp+0x34]
1009c456:	8b ce                	mov    ecx,esi
1009c458:	f3 0f 10 54 24 38    	movss  xmm2,DWORD PTR [esp+0x38]
1009c45e:	66 0f d6 44 24 68    	movq   QWORD PTR [esp+0x68],xmm0
1009c464:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
1009c46a:	89 44 24 70          	mov    DWORD PTR [esp+0x70],eax
1009c46e:	8b c4                	mov    eax,esp
1009c470:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009c474:	83 ec 0c             	sub    esp,0xc
1009c477:	f3 0f 59 cb          	mulss  xmm1,xmm3
1009c47b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1009c480:	f3 0f 10 44 24 74    	movss  xmm0,DWORD PTR [esp+0x74]
1009c486:	f3 0f 59 d3          	mulss  xmm2,xmm3
1009c48a:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
1009c48e:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
1009c493:	8b c4                	mov    eax,esp
1009c495:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1009c499:	f3 0f 10 44 24 78    	movss  xmm0,DWORD PTR [esp+0x78]
1009c49f:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1009c4a4:	f3 0f 10 44 24 7c    	movss  xmm0,DWORD PTR [esp+0x7c]
1009c4aa:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1009c4af:	8b 06                	mov    eax,DWORD PTR [esi]
1009c4b1:	ff 90 1c 01 00 00    	call   DWORD PTR [eax+0x11c]
1009c4b7:	8b f8                	mov    edi,eax
1009c4b9:	85 ff                	test   edi,edi
1009c4bb:	0f 84 da 00 00 00    	je     0x1009c59b
1009c4c1:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1009c4c4:	8b 8e 04 01 00 00    	mov    ecx,DWORD PTR [esi+0x104]
1009c4ca:	89 8a d0 01 00 00    	mov    DWORD PTR [edx+0x1d0],ecx
1009c4d0:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1009c4d3:	f6 83 a4 01 00 00 04 	test   BYTE PTR [ebx+0x1a4],0x4
1009c4da:	0f 84 8b 00 00 00    	je     0x1009c56b
1009c4e0:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009c4e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c4e8:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1009c4ed:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
1009c4f3:	8b 86 08 01 00 00    	mov    eax,DWORD PTR [esi+0x108]
1009c4f9:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c4fc:	03 c2                	add    eax,edx
1009c4fe:	50                   	push   eax
1009c4ff:	83 ec 30             	sub    esp,0x30
1009c502:	8b 83 d0 01 00 00    	mov    eax,DWORD PTR [ebx+0x1d0]
1009c508:	03 c2                	add    eax,edx
1009c50a:	f2 0f 11 44 24 28    	movsd  QWORD PTR [esp+0x28],xmm0
1009c510:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
1009c515:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c518:	f2 0f 11 44 24 20    	movsd  QWORD PTR [esp+0x20],xmm0
1009c51e:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
1009c523:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c526:	f2 0f 11 44 24 18    	movsd  QWORD PTR [esp+0x18],xmm0
1009c52c:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1009c531:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c534:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
1009c53a:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1009c53f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c542:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1009c548:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009c54d:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009c550:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1009c555:	50                   	push   eax
1009c556:	8b 03                	mov    eax,DWORD PTR [ebx]
1009c558:	03 c2                	add    eax,edx
1009c55a:	50                   	push   eax
1009c55b:	68 68 13 1c 10       	push   0x101c1368
1009c560:	6a 01                	push   0x1
1009c562:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1009c568:	83 c4 44             	add    esp,0x44
1009c56b:	8b 8e 14 01 00 00    	mov    ecx,DWORD PTR [esi+0x114]
1009c571:	85 c9                	test   ecx,ecx
1009c573:	74 22                	je     0x1009c597
1009c575:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c57a:	51                   	push   ecx
1009c57b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009c582:	6a 03                	push   0x3
1009c584:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009c58a:	56                   	push   esi
1009c58b:	03 c1                	add    eax,ecx
1009c58d:	57                   	push   edi
1009c58e:	50                   	push   eax
1009c58f:	e8 5c 5a 06 00       	call   0x10101ff0
1009c594:	83 c4 14             	add    esp,0x14
1009c597:	8b 5c 24 24          	mov    ebx,DWORD PTR [esp+0x24]
1009c59b:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
1009c5a1:	4b                   	dec    ebx
1009c5a2:	48                   	dec    eax
1009c5a3:	89 5c 24 24          	mov    DWORD PTR [esp+0x24],ebx
1009c5a7:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
1009c5ad:	85 db                	test   ebx,ebx
1009c5af:	0f 8f ab fa ff ff    	jg     0x1009c060
1009c5b5:	85 c0                	test   eax,eax
1009c5b7:	7f 43                	jg     0x1009c5fc
1009c5b9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c5bc:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009c5c3:	74 21                	je     0x1009c5e6
1009c5c5:	8b 86 f0 00 00 00    	mov    eax,DWORD PTR [esi+0xf0]
1009c5cb:	8b ce                	mov    ecx,esi
1009c5cd:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
1009c5d3:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1009c5da:	e8 f1 b4 f7 ff       	call   0x10017ad0
1009c5df:	5f                   	pop    edi
1009c5e0:	5e                   	pop    esi
1009c5e1:	5b                   	pop    ebx
1009c5e2:	8b e5                	mov    esp,ebp
1009c5e4:	5d                   	pop    ebp
1009c5e5:	c3                   	ret
1009c5e6:	8b 06                	mov    eax,DWORD PTR [esi]
1009c5e8:	51                   	push   ecx
1009c5e9:	8b ce                	mov    ecx,esi
1009c5eb:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1009c5f2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009c5f9:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009c5fc:	5f                   	pop    edi
1009c5fd:	5e                   	pop    esi
1009c5fe:	5b                   	pop    ebx
1009c5ff:	8b e5                	mov    esp,ebp
1009c601:	5d                   	pop    ebp
1009c602:	c3                   	ret
