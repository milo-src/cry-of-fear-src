
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008c200 <.text+0x8b200>:
1008c200:	55                   	push   ebp
1008c201:	8b ec                	mov    ebp,esp
1008c203:	83 ec 50             	sub    esp,0x50
1008c206:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008c20b:	33 c5                	xor    eax,ebp
1008c20d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008c210:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1008c213:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
1008c216:	83 c1 4c             	add    ecx,0x4c
1008c219:	53                   	push   ebx
1008c21a:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
1008c21d:	56                   	push   esi
1008c21e:	8b 75 14             	mov    esi,DWORD PTR [ebp+0x14]
1008c221:	57                   	push   edi
1008c222:	33 ff                	xor    edi,edi
1008c224:	89 45 cc             	mov    DWORD PTR [ebp-0x34],eax
1008c227:	89 4d d4             	mov    DWORD PTR [ebp-0x2c],ecx
1008c22a:	8d 56 06             	lea    edx,[esi+0x6]
1008c22d:	89 7d d0             	mov    DWORD PTR [ebp-0x30],edi
1008c230:	89 55 d8             	mov    DWORD PTR [ebp-0x28],edx
1008c233:	0f b7 02             	movzx  eax,WORD PTR [edx]
1008c236:	66 85 c0             	test   ax,ax
1008c239:	75 0c                	jne    0x1008c247
1008c23b:	f3 0f 10 11          	movss  xmm2,DWORD PTR [ecx]
1008c23f:	0f 28 da             	movaps xmm3,xmm2
1008c242:	e9 d3 00 00 00       	jmp    0x1008c31a
1008c247:	8a 1c 06             	mov    bl,BYTE PTR [esi+eax*1]
1008c24a:	8d 14 06             	lea    edx,[esi+eax*1]
1008c24d:	0f b6 42 01          	movzx  eax,BYTE PTR [edx+0x1]
1008c251:	33 f6                	xor    esi,esi
1008c253:	38 5a 01             	cmp    BYTE PTR [edx+0x1],bl
1008c256:	89 45 bc             	mov    DWORD PTR [ebp-0x44],eax
1008c259:	0f 43 75 08          	cmovae esi,DWORD PTR [ebp+0x8]
1008c25d:	3b c6                	cmp    eax,esi
1008c25f:	7f 24                	jg     0x1008c285
1008c261:	8b f8                	mov    edi,eax
1008c263:	0f b6 c3             	movzx  eax,bl
1008c266:	8d 14 42             	lea    edx,[edx+eax*2]
1008c269:	8b c6                	mov    eax,esi
1008c26b:	83 c2 02             	add    edx,0x2
1008c26e:	2b c7                	sub    eax,edi
1008c270:	33 f6                	xor    esi,esi
1008c272:	8a 1a                	mov    bl,BYTE PTR [edx]
1008c274:	38 5a 01             	cmp    BYTE PTR [edx+0x1],bl
1008c277:	0f b6 7a 01          	movzx  edi,BYTE PTR [edx+0x1]
1008c27b:	0f 43 f0             	cmovae esi,eax
1008c27e:	3b fe                	cmp    edi,esi
1008c280:	7e e1                	jle    0x1008c263
1008c282:	8b 7d d0             	mov    edi,DWORD PTR [ebp-0x30]
1008c285:	0f b6 c3             	movzx  eax,bl
1008c288:	8d 4e 01             	lea    ecx,[esi+0x1]
1008c28b:	3b c6                	cmp    eax,esi
1008c28d:	7e 34                	jle    0x1008c2c3
1008c28f:	0f bf 44 72 02       	movsx  eax,WORD PTR [edx+esi*2+0x2]
1008c294:	66 0f 6e d8          	movd   xmm3,eax
1008c298:	0f 5b db             	cvtdq2ps xmm3,xmm3
1008c29b:	f3 0f 11 5c 3d c0    	movss  DWORD PTR [ebp+edi*1-0x40],xmm3
1008c2a1:	0f b6 1a             	movzx  ebx,BYTE PTR [edx]
1008c2a4:	3b d9                	cmp    ebx,ecx
1008c2a6:	7e 07                	jle    0x1008c2af
1008c2a8:	0f bf 44 72 04       	movsx  eax,WORD PTR [edx+esi*2+0x4]
1008c2ad:	eb 3d                	jmp    0x1008c2ec
1008c2af:	0f b6 42 01          	movzx  eax,BYTE PTR [edx+0x1]
1008c2b3:	3b c1                	cmp    eax,ecx
1008c2b5:	7e 05                	jle    0x1008c2bc
1008c2b7:	0f 28 d3             	movaps xmm2,xmm3
1008c2ba:	eb 37                	jmp    0x1008c2f3
1008c2bc:	0f bf 44 5a 04       	movsx  eax,WORD PTR [edx+ebx*2+0x4]
1008c2c1:	eb 29                	jmp    0x1008c2ec
1008c2c3:	0f bf 04 42          	movsx  eax,WORD PTR [edx+eax*2]
1008c2c7:	66 0f 6e d8          	movd   xmm3,eax
1008c2cb:	0f 5b db             	cvtdq2ps xmm3,xmm3
1008c2ce:	f3 0f 11 5c 3d c0    	movss  DWORD PTR [ebp+edi*1-0x40],xmm3
1008c2d4:	0f 28 c3             	movaps xmm0,xmm3
1008c2d7:	0f b6 42 01          	movzx  eax,BYTE PTR [edx+0x1]
1008c2db:	3b c1                	cmp    eax,ecx
1008c2dd:	7e 05                	jle    0x1008c2e4
1008c2df:	0f 28 d3             	movaps xmm2,xmm3
1008c2e2:	eb 12                	jmp    0x1008c2f6
1008c2e4:	0f b6 02             	movzx  eax,BYTE PTR [edx]
1008c2e7:	0f bf 44 42 04       	movsx  eax,WORD PTR [edx+eax*2+0x4]
1008c2ec:	66 0f 6e d0          	movd   xmm2,eax
1008c2f0:	0f 5b d2             	cvtdq2ps xmm2,xmm2
1008c2f3:	0f 28 c2             	movaps xmm0,xmm2
1008c2f6:	8b 4d d4             	mov    ecx,DWORD PTR [ebp-0x2c]
1008c2f9:	8b 55 d8             	mov    edx,DWORD PTR [ebp-0x28]
1008c2fc:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
1008c2ff:	8b 75 14             	mov    esi,DWORD PTR [ebp+0x14]
1008c302:	f3 0f 11 44 3d b0    	movss  DWORD PTR [ebp+edi*1-0x50],xmm0
1008c308:	f3 0f 59 51 18       	mulss  xmm2,DWORD PTR [ecx+0x18]
1008c30d:	f3 0f 59 59 18       	mulss  xmm3,DWORD PTR [ecx+0x18]
1008c312:	f3 0f 58 11          	addss  xmm2,DWORD PTR [ecx]
1008c316:	f3 0f 58 19          	addss  xmm3,DWORD PTR [ecx]
1008c31a:	f3 0f 11 5c 3d c0    	movss  DWORD PTR [ebp+edi*1-0x40],xmm3
1008c320:	f3 0f 11 54 3d b0    	movss  DWORD PTR [ebp+edi*1-0x50],xmm2
1008c326:	8b 41 e8             	mov    eax,DWORD PTR [ecx-0x18]
1008c329:	83 f8 ff             	cmp    eax,0xffffffff
1008c32c:	74 22                	je     0x1008c350
1008c32e:	f3 0f 10 44 3d c0    	movss  xmm0,DWORD PTR [ebp+edi*1-0x40]
1008c334:	f3 0f 58 04 83       	addss  xmm0,DWORD PTR [ebx+eax*4]
1008c339:	f3 0f 11 44 3d c0    	movss  DWORD PTR [ebp+edi*1-0x40],xmm0
1008c33f:	f3 0f 10 04 83       	movss  xmm0,DWORD PTR [ebx+eax*4]
1008c344:	f3 0f 58 44 3d b0    	addss  xmm0,DWORD PTR [ebp+edi*1-0x50]
1008c34a:	f3 0f 11 44 3d b0    	movss  DWORD PTR [ebp+edi*1-0x50],xmm0
1008c350:	83 c7 04             	add    edi,0x4
1008c353:	83 c2 02             	add    edx,0x2
1008c356:	83 c1 04             	add    ecx,0x4
1008c359:	89 55 d8             	mov    DWORD PTR [ebp-0x28],edx
1008c35c:	89 4d d4             	mov    DWORD PTR [ebp-0x2c],ecx
1008c35f:	89 7d d0             	mov    DWORD PTR [ebp-0x30],edi
1008c362:	83 ff 0c             	cmp    edi,0xc
1008c365:	0f 8c c8 fe ff ff    	jl     0x1008c233
1008c36b:	8d 45 b0             	lea    eax,[ebp-0x50]
1008c36e:	50                   	push   eax
1008c36f:	8d 45 c0             	lea    eax,[ebp-0x40]
1008c372:	50                   	push   eax
1008c373:	e8 d8 53 00 00       	call   0x10091750
1008c378:	83 c4 08             	add    esp,0x8
1008c37b:	5f                   	pop    edi
1008c37c:	5e                   	pop    esi
1008c37d:	5b                   	pop    ebx
1008c37e:	85 c0                	test   eax,eax
1008c380:	75 4b                	jne    0x1008c3cd
1008c382:	8d 45 dc             	lea    eax,[ebp-0x24]
1008c385:	50                   	push   eax
1008c386:	8d 45 c0             	lea    eax,[ebp-0x40]
1008c389:	50                   	push   eax
1008c38a:	e8 41 4a 00 00       	call   0x10090dd0
1008c38f:	8d 45 ec             	lea    eax,[ebp-0x14]
1008c392:	50                   	push   eax
1008c393:	8d 45 b0             	lea    eax,[ebp-0x50]
1008c396:	50                   	push   eax
1008c397:	e8 34 4a 00 00       	call   0x10090dd0
1008c39c:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1008c3a1:	8d 45 ec             	lea    eax,[ebp-0x14]
1008c3a4:	83 c4 10             	add    esp,0x10
1008c3a7:	ff 75 cc             	push   DWORD PTR [ebp-0x34]
1008c3aa:	51                   	push   ecx
1008c3ab:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008c3b0:	50                   	push   eax
1008c3b1:	8d 45 dc             	lea    eax,[ebp-0x24]
1008c3b4:	50                   	push   eax
1008c3b5:	e8 36 50 00 00       	call   0x100913f0
1008c3ba:	83 c4 10             	add    esp,0x10
1008c3bd:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008c3c0:	33 cd                	xor    ecx,ebp
1008c3c2:	e8 f9 7e 02 00       	call   0x100b42c0
1008c3c7:	8b e5                	mov    esp,ebp
1008c3c9:	5d                   	pop    ebp
1008c3ca:	c2 18 00             	ret    0x18
1008c3cd:	ff 75 cc             	push   DWORD PTR [ebp-0x34]
1008c3d0:	8d 45 c0             	lea    eax,[ebp-0x40]
1008c3d3:	50                   	push   eax
1008c3d4:	e8 f7 49 00 00       	call   0x10090dd0
1008c3d9:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008c3dc:	83 c4 08             	add    esp,0x8
1008c3df:	33 cd                	xor    ecx,ebp
1008c3e1:	e8 da 7e 02 00       	call   0x100b42c0
1008c3e6:	8b e5                	mov    esp,ebp
1008c3e8:	5d                   	pop    ebp
1008c3e9:	c2 18 00             	ret    0x18
