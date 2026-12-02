
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001af3f <.text+0x19f3f>:
1001af3f:	68 ac 8a 1a 10       	push   0x101a8aac
1001af44:	57                   	push   edi
1001af45:	e8 56 fc fe ff       	call   0x1000aba0
1001af4a:	83 c4 08             	add    esp,0x8
1001af4d:	85 c0                	test   eax,eax
1001af4f:	0f 84 64 07 00 00    	je     0x1001b6b9
1001af55:	53                   	push   ebx
1001af56:	e8 85 76 ff ff       	call   0x100125e0
1001af5b:	8b f0                	mov    esi,eax
1001af5d:	83 c4 04             	add    esp,0x4
1001af60:	85 f6                	test   esi,esi
1001af62:	0f 84 d8 1c 00 00    	je     0x1001cc40
1001af68:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001af6e:	85 c0                	test   eax,eax
1001af70:	0f 84 57 03 00 00    	je     0x1001b2cd
1001af76:	83 b8 68 01 00 00 0d 	cmp    DWORD PTR [eax+0x168],0xd
1001af7d:	0f 85 4a 03 00 00    	jne    0x1001b2cd
1001af83:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001af86:	e8 55 d7 ff ff       	call   0x100186e0
1001af8b:	8b f8                	mov    edi,eax
1001af8d:	83 c4 04             	add    esp,0x4
1001af90:	85 ff                	test   edi,edi
1001af92:	0f 84 35 03 00 00    	je     0x1001b2cd
1001af98:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001af9b:	8d 85 64 ff ff ff    	lea    eax,[ebp-0x9c]
1001afa1:	50                   	push   eax
1001afa2:	f3 0f 10 51 6c       	movss  xmm2,DWORD PTR [ecx+0x6c]
1001afa7:	f3 0f 10 49 70       	movss  xmm1,DWORD PTR [ecx+0x70]
1001afac:	f3 0f 10 41 68       	movss  xmm0,DWORD PTR [ecx+0x68]
1001afb1:	f3 0f 58 51 78       	addss  xmm2,DWORD PTR [ecx+0x78]
1001afb6:	f3 0f 58 49 7c       	addss  xmm1,DWORD PTR [ecx+0x7c]
1001afbb:	f3 0f 58 41 74       	addss  xmm0,DWORD PTR [ecx+0x74]
1001afc0:	f3 0f 11 95 68 ff ff 	movss  DWORD PTR [ebp-0x98],xmm2
1001afc7:	ff 
1001afc8:	f3 0f 11 8d 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm1
1001afcf:	ff 
1001afd0:	f3 0f 11 85 64 ff ff 	movss  DWORD PTR [ebp-0x9c],xmm0
1001afd7:	ff 
1001afd8:	e8 43 e3 0f 00       	call   0x10119320
1001afdd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001afe2:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
1001afe8:	83 c4 04             	add    esp,0x4
1001afeb:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1001aff0:	f3 0f 11 85 70 ff ff 	movss  DWORD PTR [ebp-0x90],xmm0
1001aff7:	ff 
1001aff8:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1001affd:	f3 0f 11 85 74 ff ff 	movss  DWORD PTR [ebp-0x8c],xmm0
1001b004:	ff 
1001b005:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
1001b00a:	8b 06                	mov    eax,DWORD PTR [esi]
1001b00c:	51                   	push   ecx
1001b00d:	8b ce                	mov    ecx,esi
1001b00f:	f3 0f 11 85 78 ff ff 	movss  DWORD PTR [ebp-0x88],xmm0
1001b016:	ff 
1001b017:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1001b01d:	f3 0f 10 1d e0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ee0
1001b024:	10 
1001b025:	8d 8d dc fe ff ff    	lea    ecx,[ebp-0x124]
1001b02b:	f3 0f 10 85 74 ff ff 	movss  xmm0,DWORD PTR [ebp-0x8c]
1001b032:	ff 
1001b033:	f3 0f 10 8d 78 ff ff 	movss  xmm1,DWORD PTR [ebp-0x88]
1001b03a:	ff 
1001b03b:	f3 0f 10 95 70 ff ff 	movss  xmm2,DWORD PTR [ebp-0x90]
1001b042:	ff 
1001b043:	f3 0f 59 c3          	mulss  xmm0,xmm3
1001b047:	51                   	push   ecx
1001b048:	f3 0f 59 cb          	mulss  xmm1,xmm3
1001b04c:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
1001b052:	f3 0f 58 40 04       	addss  xmm0,DWORD PTR [eax+0x4]
1001b057:	f3 0f 59 d3          	mulss  xmm2,xmm3
1001b05b:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
1001b060:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1001b064:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b067:	f3 0f 11 85 5c ff ff 	movss  DWORD PTR [ebp-0xa4],xmm0
1001b06e:	ff 
1001b06f:	f3 0f 11 8d 60 ff ff 	movss  DWORD PTR [ebp-0xa0],xmm1
1001b076:	ff 
1001b077:	f3 0f 11 95 58 ff ff 	movss  DWORD PTR [ebp-0xa8],xmm2
1001b07e:	ff 
1001b07f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b085:	8d 85 58 ff ff ff    	lea    eax,[ebp-0xa8]
1001b08b:	6a 00                	push   0x0
1001b08d:	50                   	push   eax
1001b08e:	8b 06                	mov    eax,DWORD PTR [esi]
1001b090:	51                   	push   ecx
1001b091:	8b ce                	mov    ecx,esi
1001b093:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1001b099:	50                   	push   eax
1001b09a:	e8 61 f7 0f 00       	call   0x1011a800
1001b09f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b0a2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b0a8:	83 c0 74             	add    eax,0x74
1001b0ab:	50                   	push   eax
1001b0ac:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
1001b0b2:	50                   	push   eax
1001b0b3:	68 b8 8a 1a 10       	push   0x101a8ab8
1001b0b8:	e8 93 c8 ff ff       	call   0x10017950
1001b0bd:	8b d8                	mov    ebx,eax
1001b0bf:	83 c4 24             	add    esp,0x24
1001b0c2:	85 db                	test   ebx,ebx
1001b0c4:	0f 84 03 02 00 00    	je     0x1001b2cd
1001b0ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001b0cd:	83 c1 74             	add    ecx,0x74
1001b0d0:	51                   	push   ecx
1001b0d1:	e8 4a e2 0f 00       	call   0x10119320
1001b0d6:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
1001b0dc:	50                   	push   eax
1001b0dd:	53                   	push   ebx
1001b0de:	e8 fd ee 0f 00       	call   0x10119fe0
1001b0e3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b0e6:	83 c4 0c             	add    esp,0xc
1001b0e9:	8b 88 48 02 00 00    	mov    ecx,DWORD PTR [eax+0x248]
1001b0ef:	85 c9                	test   ecx,ecx
1001b0f1:	7e 54                	jle    0x1001b147
1001b0f3:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1001b0f6:	89 88 48 02 00 00    	mov    DWORD PTR [eax+0x248],ecx
1001b0fc:	33 c0                	xor    eax,eax
1001b0fe:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b101:	83 b9 48 02 00 00 01 	cmp    DWORD PTR [ecx+0x248],0x1
1001b108:	0f 94 c0             	sete   al
1001b10b:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1001b111:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001b116:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b119:	8b 00                	mov    eax,DWORD PTR [eax]
1001b11b:	89 81 b8 01 00 00    	mov    DWORD PTR [ecx+0x1b8],eax
1001b121:	8b cb                	mov    ecx,ebx
1001b123:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1001b126:	c7 80 9c 01 00 00 00 	mov    DWORD PTR [eax+0x19c],0x0
1001b12d:	00 00 00 
1001b130:	8b 03                	mov    eax,DWORD PTR [ebx]
1001b132:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
1001b135:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b138:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b13b:	8b 80 08 02 00 00    	mov    eax,DWORD PTR [eax+0x208]
1001b141:	89 81 08 02 00 00    	mov    DWORD PTR [ecx+0x208],eax
1001b147:	80 be ea 21 00 00 00 	cmp    BYTE PTR [esi+0x21ea],0x0
1001b14e:	75 0d                	jne    0x1001b15d
1001b150:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b156:	ff 8c 86 40 25 00 00 	dec    DWORD PTR [esi+eax*4+0x2540]
1001b15d:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b163:	83 bc 86 40 25 00 00 	cmp    DWORD PTR [esi+eax*4+0x2540],0x0
1001b16a:	00 
1001b16b:	7d 0b                	jge    0x1001b178
1001b16d:	c7 84 86 40 25 00 00 	mov    DWORD PTR [esi+eax*4+0x2540],0x0
1001b174:	00 00 00 00 
1001b178:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b17b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b181:	6a 00                	push   0x0
1001b183:	ff 35 b8 65 22 10    	push   DWORD PTR ds:0x102265b8
1001b189:	6a 01                	push   0x1
1001b18b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1001b191:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
1001b197:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001b19d:	6b 87 68 01 00 00 2c 	imul   eax,DWORD PTR [edi+0x168],0x2c
1001b1a4:	ff b0 a4 18 23 10    	push   DWORD PTR [eax+0x102318a4]
1001b1aa:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001b1b0:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b1b6:	ff b4 86 40 25 00 00 	push   DWORD PTR [esi+eax*4+0x2540]
1001b1bd:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1001b1c3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1001b1c9:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b1cf:	68 c8 8a 1a 10       	push   0x101a8ac8
1001b1d4:	6a 01                	push   0x1
1001b1d6:	8b 84 86 40 25 00 00 	mov    eax,DWORD PTR [esi+eax*4+0x2540]
1001b1dd:	89 87 20 01 00 00    	mov    DWORD PTR [edi+0x120],eax
1001b1e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b1e6:	83 a6 d0 05 00 00 ef 	and    DWORD PTR [esi+0x5d0],0xffffffef
1001b1ed:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b1f3:	e8 98 37 00 00       	call   0x1001e990
1001b1f8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b1fb:	83 c4 28             	add    esp,0x28
1001b1fe:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1001b205:	75 47                	jne    0x1001b24e
1001b207:	6a 01                	push   0x1
1001b209:	6a 00                	push   0x0
1001b20b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1001b211:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001b214:	83 c4 08             	add    esp,0x8
1001b217:	8b 89 0c 02 00 00    	mov    ecx,DWORD PTR [ecx+0x20c]
1001b21d:	6a 64                	push   0x64
1001b21f:	6a 00                	push   0x0
1001b221:	83 ec 08             	sub    esp,0x8
1001b224:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1001b22b:	3f 
1001b22c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1001b233:	85 c0                	test   eax,eax
1001b235:	74 07                	je     0x1001b23e
1001b237:	68 e8 8a 1a 10       	push   0x101a8ae8
1001b23c:	eb 05                	jmp    0x1001b243
1001b23e:	68 0c 8b 1a 10       	push   0x101a8b0c
1001b243:	6a 00                	push   0x0
1001b245:	51                   	push   ecx
1001b246:	e8 a5 17 0e 00       	call   0x100fc9f0
1001b24b:	83 c4 1c             	add    esp,0x1c
1001b24e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001b253:	f3 0f 10 2d 30 97 1a 	movss  xmm5,DWORD PTR ds:0x101a9730
1001b25a:	10 
1001b25b:	f3 0f 10 35 1c 1f 1a 	movss  xmm6,DWORD PTR ds:0x101a1f1c
1001b262:	10 
1001b263:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b266:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1001b26b:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1001b270:	0f 28 e0             	movaps xmm4,xmm0
1001b273:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
1001b278:	0f 28 ca             	movaps xmm1,xmm2
1001b27b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b27e:	f3 0f 59 e5          	mulss  xmm4,xmm5
1001b282:	f3 0f 59 c6          	mulss  xmm0,xmm6
1001b286:	f3 0f 58 60 20       	addss  xmm4,DWORD PTR [eax+0x20]
1001b28b:	f3 0f 59 cd          	mulss  xmm1,xmm5
1001b28f:	f3 0f 59 d6          	mulss  xmm2,xmm6
1001b293:	f3 0f 58 48 24       	addss  xmm1,DWORD PTR [eax+0x24]
1001b298:	f3 0f 58 e0          	addss  xmm4,xmm0
1001b29c:	0f 28 c3             	movaps xmm0,xmm3
1001b29f:	f3 0f 59 c5          	mulss  xmm0,xmm5
1001b2a3:	f3 0f 59 de          	mulss  xmm3,xmm6
1001b2a7:	f3 0f 58 40 28       	addss  xmm0,DWORD PTR [eax+0x28]
1001b2ac:	f3 0f 58 ca          	addss  xmm1,xmm2
1001b2b0:	f3 0f 58 c3          	addss  xmm0,xmm3
1001b2b4:	0f 14 e1             	unpcklps xmm4,xmm1
1001b2b7:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1001b2bc:	f3 0f 11 85 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm0
1001b2c3:	ff 
1001b2c4:	8b 85 6c ff ff ff    	mov    eax,DWORD PTR [ebp-0x94]
1001b2ca:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1001b2cd:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001b2d3:	85 c0                	test   eax,eax
1001b2d5:	0f 84 65 19 00 00    	je     0x1001cc40
1001b2db:	83 b8 68 01 00 00 0f 	cmp    DWORD PTR [eax+0x168],0xf
1001b2e2:	0f 85 58 19 00 00    	jne    0x1001cc40
1001b2e8:	83 be 74 1e 00 00 0d 	cmp    DWORD PTR [esi+0x1e74],0xd
1001b2ef:	0f 85 4b 19 00 00    	jne    0x1001cc40
1001b2f5:	6a 0d                	push   0xd
1001b2f7:	8b ce                	mov    ecx,esi
1001b2f9:	e8 12 50 0c 00       	call   0x100e0310
1001b2fe:	8b f8                	mov    edi,eax
1001b300:	85 ff                	test   edi,edi
1001b302:	0f 84 38 19 00 00    	je     0x1001cc40
1001b308:	6a 01                	push   0x1
1001b30a:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001b310:	50                   	push   eax
1001b311:	e8 48 02 15 00       	call   0x1016b55e
1001b316:	6a 02                	push   0x2
1001b318:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001b31e:	50                   	push   eax
1001b31f:	e8 3a 02 15 00       	call   0x1016b55e
1001b324:	6a 03                	push   0x3
1001b326:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001b32c:	50                   	push   eax
1001b32d:	e8 2c 02 15 00       	call   0x1016b55e
1001b332:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b335:	f3 0f 10 50 6c       	movss  xmm2,DWORD PTR [eax+0x6c]
1001b33a:	f3 0f 10 48 70       	movss  xmm1,DWORD PTR [eax+0x70]
1001b33f:	f3 0f 10 40 68       	movss  xmm0,DWORD PTR [eax+0x68]
1001b344:	f3 0f 58 50 78       	addss  xmm2,DWORD PTR [eax+0x78]
1001b349:	f3 0f 58 48 7c       	addss  xmm1,DWORD PTR [eax+0x7c]
1001b34e:	f3 0f 58 40 74       	addss  xmm0,DWORD PTR [eax+0x74]
1001b353:	8d 85 64 ff ff ff    	lea    eax,[ebp-0x9c]
1001b359:	50                   	push   eax
1001b35a:	f3 0f 11 95 68 ff ff 	movss  DWORD PTR [ebp-0x98],xmm2
1001b361:	ff 
1001b362:	f3 0f 11 8d 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm1
1001b369:	ff 
1001b36a:	f3 0f 11 85 64 ff ff 	movss  DWORD PTR [ebp-0x9c],xmm0
1001b371:	ff 
1001b372:	e8 a9 df 0f 00       	call   0x10119320
1001b377:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001b37c:	8d 8d 64 ff ff ff    	lea    ecx,[ebp-0x9c]
1001b382:	83 c4 1c             	add    esp,0x1c
1001b385:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1001b38a:	f3 0f 11 85 78 ff ff 	movss  DWORD PTR [ebp-0x88],xmm0
1001b391:	ff 
1001b392:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1001b397:	f3 0f 11 85 70 ff ff 	movss  DWORD PTR [ebp-0x90],xmm0
1001b39e:	ff 
1001b39f:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
1001b3a4:	8b 06                	mov    eax,DWORD PTR [esi]
1001b3a6:	51                   	push   ecx
1001b3a7:	8b ce                	mov    ecx,esi
1001b3a9:	f3 0f 11 85 74 ff ff 	movss  DWORD PTR [ebp-0x8c],xmm0
1001b3b0:	ff 
1001b3b1:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1001b3b7:	f3 0f 10 1d e0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ee0
1001b3be:	10 
1001b3bf:	8d 8d 14 ff ff ff    	lea    ecx,[ebp-0xec]
1001b3c5:	f3 0f 10 85 70 ff ff 	movss  xmm0,DWORD PTR [ebp-0x90]
1001b3cc:	ff 
1001b3cd:	f3 0f 10 8d 74 ff ff 	movss  xmm1,DWORD PTR [ebp-0x8c]
1001b3d4:	ff 
1001b3d5:	f3 0f 10 95 78 ff ff 	movss  xmm2,DWORD PTR [ebp-0x88]
1001b3dc:	ff 
1001b3dd:	f3 0f 59 c3          	mulss  xmm0,xmm3
1001b3e1:	51                   	push   ecx
1001b3e2:	f3 0f 59 cb          	mulss  xmm1,xmm3
1001b3e6:	8d 8d 64 ff ff ff    	lea    ecx,[ebp-0x9c]
1001b3ec:	f3 0f 58 40 04       	addss  xmm0,DWORD PTR [eax+0x4]
1001b3f1:	f3 0f 59 d3          	mulss  xmm2,xmm3
1001b3f5:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
1001b3fa:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1001b3fe:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b401:	f3 0f 11 85 50 ff ff 	movss  DWORD PTR [ebp-0xb0],xmm0
1001b408:	ff 
1001b409:	f3 0f 11 8d 54 ff ff 	movss  DWORD PTR [ebp-0xac],xmm1
1001b410:	ff 
1001b411:	f3 0f 11 95 4c ff ff 	movss  DWORD PTR [ebp-0xb4],xmm2
1001b418:	ff 
1001b419:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b41f:	8d 85 4c ff ff ff    	lea    eax,[ebp-0xb4]
1001b425:	6a 00                	push   0x0
1001b427:	50                   	push   eax
1001b428:	8b 06                	mov    eax,DWORD PTR [esi]
1001b42a:	51                   	push   ecx
1001b42b:	8b ce                	mov    ecx,esi
1001b42d:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1001b433:	50                   	push   eax
1001b434:	e8 c7 f3 0f 00       	call   0x1011a800
1001b439:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b43c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b442:	83 c0 74             	add    eax,0x74
1001b445:	50                   	push   eax
1001b446:	8d 85 28 ff ff ff    	lea    eax,[ebp-0xd8]
1001b44c:	50                   	push   eax
1001b44d:	68 b8 8a 1a 10       	push   0x101a8ab8
1001b452:	e8 f9 c4 ff ff       	call   0x10017950
1001b457:	8b d8                	mov    ebx,eax
1001b459:	83 c4 24             	add    esp,0x24
1001b45c:	85 db                	test   ebx,ebx
1001b45e:	0f 84 dc 17 00 00    	je     0x1001cc40
1001b464:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001b467:	83 c1 74             	add    ecx,0x74
1001b46a:	51                   	push   ecx
1001b46b:	e8 b0 de 0f 00       	call   0x10119320
1001b470:	8d 85 28 ff ff ff    	lea    eax,[ebp-0xd8]
1001b476:	50                   	push   eax
1001b477:	53                   	push   ebx
1001b478:	e8 63 eb 0f 00       	call   0x10119fe0
1001b47d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b480:	83 c4 0c             	add    esp,0xc
1001b483:	8b 88 48 02 00 00    	mov    ecx,DWORD PTR [eax+0x248]
1001b489:	85 c9                	test   ecx,ecx
1001b48b:	7e 54                	jle    0x1001b4e1
1001b48d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1001b490:	89 88 48 02 00 00    	mov    DWORD PTR [eax+0x248],ecx
1001b496:	33 c0                	xor    eax,eax
1001b498:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b49b:	83 b9 48 02 00 00 01 	cmp    DWORD PTR [ecx+0x248],0x1
1001b4a2:	0f 94 c0             	sete   al
1001b4a5:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1001b4ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001b4b0:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b4b3:	8b 00                	mov    eax,DWORD PTR [eax]
1001b4b5:	89 81 b8 01 00 00    	mov    DWORD PTR [ecx+0x1b8],eax
1001b4bb:	8b cb                	mov    ecx,ebx
1001b4bd:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1001b4c0:	c7 80 9c 01 00 00 00 	mov    DWORD PTR [eax+0x19c],0x0
1001b4c7:	00 00 00 
1001b4ca:	8b 03                	mov    eax,DWORD PTR [ebx]
1001b4cc:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
1001b4cf:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b4d2:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b4d5:	8b 80 08 02 00 00    	mov    eax,DWORD PTR [eax+0x208]
1001b4db:	89 81 08 02 00 00    	mov    DWORD PTR [ecx+0x208],eax
1001b4e1:	80 be ea 21 00 00 00 	cmp    BYTE PTR [esi+0x21ea],0x0
1001b4e8:	75 0d                	jne    0x1001b4f7
1001b4ea:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b4f0:	ff 8c 86 40 25 00 00 	dec    DWORD PTR [esi+eax*4+0x2540]
1001b4f7:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b4fd:	83 bc 86 40 25 00 00 	cmp    DWORD PTR [esi+eax*4+0x2540],0x0
1001b504:	00 
1001b505:	7d 0b                	jge    0x1001b512
1001b507:	c7 84 86 40 25 00 00 	mov    DWORD PTR [esi+eax*4+0x2540],0x0
1001b50e:	00 00 00 00 
1001b512:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b515:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b51b:	6a 00                	push   0x0
1001b51d:	ff 35 b8 65 22 10    	push   DWORD PTR ds:0x102265b8
1001b523:	6a 01                	push   0x1
1001b525:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1001b52b:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
1001b531:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001b537:	6b 87 68 01 00 00 2c 	imul   eax,DWORD PTR [edi+0x168],0x2c
1001b53e:	ff b0 a4 18 23 10    	push   DWORD PTR [eax+0x102318a4]
1001b544:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001b54a:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b550:	ff b4 86 40 25 00 00 	push   DWORD PTR [esi+eax*4+0x2540]
1001b557:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1001b55d:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1001b563:	8b 87 dc 01 00 00    	mov    eax,DWORD PTR [edi+0x1dc]
1001b569:	68 c8 8a 1a 10       	push   0x101a8ac8
1001b56e:	6a 01                	push   0x1
1001b570:	8b 84 86 40 25 00 00 	mov    eax,DWORD PTR [esi+eax*4+0x2540]
1001b577:	89 87 20 01 00 00    	mov    DWORD PTR [edi+0x120],eax
1001b57d:	c6 87 f9 01 00 00 01 	mov    BYTE PTR [edi+0x1f9],0x1
1001b584:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b587:	83 a6 d0 05 00 00 ef 	and    DWORD PTR [esi+0x5d0],0xffffffef
1001b58e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b594:	e8 f7 33 00 00       	call   0x1001e990
1001b599:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b59c:	83 c4 28             	add    esp,0x28
1001b59f:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1001b5a6:	75 47                	jne    0x1001b5ef
1001b5a8:	6a 01                	push   0x1
1001b5aa:	6a 00                	push   0x0
1001b5ac:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1001b5b2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001b5b5:	83 c4 08             	add    esp,0x8
1001b5b8:	8b 89 0c 02 00 00    	mov    ecx,DWORD PTR [ecx+0x20c]
1001b5be:	6a 64                	push   0x64
1001b5c0:	6a 00                	push   0x0
1001b5c2:	83 ec 08             	sub    esp,0x8
1001b5c5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1001b5cc:	3f 
1001b5cd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1001b5d4:	85 c0                	test   eax,eax
1001b5d6:	74 07                	je     0x1001b5df
1001b5d8:	68 e8 8a 1a 10       	push   0x101a8ae8
1001b5dd:	eb 05                	jmp    0x1001b5e4
1001b5df:	68 0c 8b 1a 10       	push   0x101a8b0c
1001b5e4:	6a 00                	push   0x0
1001b5e6:	51                   	push   ecx
1001b5e7:	e8 04 14 0e 00       	call   0x100fc9f0
1001b5ec:	83 c4 1c             	add    esp,0x1c
1001b5ef:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1001b5f2:	83 b8 48 02 00 00 02 	cmp    DWORD PTR [eax+0x248],0x2
1001b5f9:	75 2e                	jne    0x1001b629
1001b5fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b5fe:	6a 64                	push   0x64
1001b600:	6a 00                	push   0x0
1001b602:	83 ec 08             	sub    esp,0x8
1001b605:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1001b60c:	3f 
1001b60d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1001b614:	68 30 8b 1a 10       	push   0x101a8b30
1001b619:	6a 00                	push   0x0
1001b61b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1001b621:	e8 ca 13 0e 00       	call   0x100fc9f0
1001b626:	83 c4 1c             	add    esp,0x1c
1001b629:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001b62e:	f3 0f 10 2d 30 97 1a 	movss  xmm5,DWORD PTR ds:0x101a9730
1001b635:	10 
1001b636:	f3 0f 10 35 1c 1f 1a 	movss  xmm6,DWORD PTR ds:0x101a1f1c
1001b63d:	10 
1001b63e:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1001b641:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1001b646:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1001b64b:	0f 28 e0             	movaps xmm4,xmm0
1001b64e:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
1001b653:	0f 28 ca             	movaps xmm1,xmm2
1001b656:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b659:	f3 0f 59 e5          	mulss  xmm4,xmm5
1001b65d:	f3 0f 59 c6          	mulss  xmm0,xmm6
1001b661:	f3 0f 58 60 20       	addss  xmm4,DWORD PTR [eax+0x20]
1001b666:	f3 0f 59 cd          	mulss  xmm1,xmm5
1001b66a:	f3 0f 59 d6          	mulss  xmm2,xmm6
1001b66e:	f3 0f 58 48 24       	addss  xmm1,DWORD PTR [eax+0x24]
1001b673:	f3 0f 58 e0          	addss  xmm4,xmm0
1001b677:	0f 28 c3             	movaps xmm0,xmm3
1001b67a:	f3 0f 59 c5          	mulss  xmm0,xmm5
1001b67e:	f3 0f 59 de          	mulss  xmm3,xmm6
1001b682:	f3 0f 58 40 28       	addss  xmm0,DWORD PTR [eax+0x28]
1001b687:	f3 0f 58 ca          	addss  xmm1,xmm2
1001b68b:	f3 0f 58 c3          	addss  xmm0,xmm3
1001b68f:	0f 14 e1             	unpcklps xmm4,xmm1
1001b692:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1001b697:	f3 0f 11 85 6c ff ff 	movss  DWORD PTR [ebp-0x94],xmm0
1001b69e:	ff 
1001b69f:	8b 85 6c ff ff ff    	mov    eax,DWORD PTR [ebp-0x94]
1001b6a5:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1001b6a8:	5f                   	pop    edi
1001b6a9:	5e                   	pop    esi
1001b6aa:	5b                   	pop    ebx
1001b6ab:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001b6ae:	33 cd                	xor    ecx,ebp
1001b6b0:	e8 fe 24 12 00       	call   0x1013dbb3
1001b6b5:	8b e5                	mov    esp,ebp
1001b6b7:	5d                   	pop    ebp
1001b6b8:	c3                   	ret
