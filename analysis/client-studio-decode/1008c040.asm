
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008c040 <.text+0x8b040>:
1008c040:	55                   	push   ebp
1008c041:	8b ec                	mov    ebp,esp
1008c043:	51                   	push   ecx
1008c044:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1008c047:	f3 0f 10 65 0c       	movss  xmm4,DWORD PTR [ebp+0xc]
1008c04c:	f2 0f 10 2d c0 ee 13 	movsd  xmm5,QWORD PTR ds:0x1013eec0
1008c053:	10 
1008c054:	8b 55 1c             	mov    edx,DWORD PTR [ebp+0x1c]
1008c057:	53                   	push   ebx
1008c058:	56                   	push   esi
1008c059:	57                   	push   edi
1008c05a:	33 ff                	xor    edi,edi
1008c05c:	83 c1 58             	add    ecx,0x58
1008c05f:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
1008c062:	89 4d 10             	mov    DWORD PTR [ebp+0x10],ecx
1008c065:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
1008c06c:	00 00 00 00 
1008c070:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
1008c073:	f3 0f 10 59 e8       	movss  xmm3,DWORD PTR [ecx-0x18]
1008c078:	f3 0f 11 1c ba       	movss  DWORD PTR [edx+edi*4],xmm3
1008c07d:	0f b7 04 7b          	movzx  eax,WORD PTR [ebx+edi*2]
1008c081:	66 85 c0             	test   ax,ax
1008c084:	0f 84 37 01 00 00    	je     0x1008c1c1
1008c08a:	8d 34 03             	lea    esi,[ebx+eax*1]
1008c08d:	33 d2                	xor    edx,edx
1008c08f:	8a 1e                	mov    bl,BYTE PTR [esi]
1008c091:	38 5e 01             	cmp    BYTE PTR [esi+0x1],bl
1008c094:	0f b6 46 01          	movzx  eax,BYTE PTR [esi+0x1]
1008c098:	0f 43 55 08          	cmovae edx,DWORD PTR [ebp+0x8]
1008c09c:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
1008c09f:	3b c2                	cmp    eax,edx
1008c0a1:	7f 27                	jg     0x1008c0ca
1008c0a3:	8b f8                	mov    edi,eax
1008c0a5:	0f b6 c3             	movzx  eax,bl
1008c0a8:	8d 34 46             	lea    esi,[esi+eax*2]
1008c0ab:	8b c2                	mov    eax,edx
1008c0ad:	83 c6 02             	add    esi,0x2
1008c0b0:	2b c7                	sub    eax,edi
1008c0b2:	33 d2                	xor    edx,edx
1008c0b4:	8a 1e                	mov    bl,BYTE PTR [esi]
1008c0b6:	38 5e 01             	cmp    BYTE PTR [esi+0x1],bl
1008c0b9:	0f b6 7e 01          	movzx  edi,BYTE PTR [esi+0x1]
1008c0bd:	0f 43 d0             	cmovae edx,eax
1008c0c0:	3b fa                	cmp    edi,edx
1008c0c2:	7e e1                	jle    0x1008c0a5
1008c0c4:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
1008c0c7:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1008c0ca:	0f b6 db             	movzx  ebx,bl
1008c0cd:	8d 42 01             	lea    eax,[edx+0x1]
1008c0d0:	89 45 10             	mov    DWORD PTR [ebp+0x10],eax
1008c0d3:	3b da                	cmp    ebx,edx
1008c0d5:	7e 74                	jle    0x1008c14b
1008c0d7:	3b d8                	cmp    ebx,eax
1008c0d9:	7e 57                	jle    0x1008c132
1008c0db:	0f bf 44 56 04       	movsx  eax,WORD PTR [esi+edx*2+0x4]
1008c0e0:	0f 57 c0             	xorps  xmm0,xmm0
1008c0e3:	0f 28 cd             	movaps xmm1,xmm5
1008c0e6:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
1008c0e9:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
1008c0ed:	0f bf 44 56 02       	movsx  eax,WORD PTR [esi+edx*2+0x2]
1008c0f2:	f3 0f 59 c4          	mulss  xmm0,xmm4
1008c0f6:	0f 5a d0             	cvtps2pd xmm2,xmm0
1008c0f9:	0f 57 c0             	xorps  xmm0,xmm0
1008c0fc:	f3 0f 5a c4          	cvtss2sd xmm0,xmm4
1008c100:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008c104:	0f 57 c0             	xorps  xmm0,xmm0
1008c107:	f2 0f 2a c0          	cvtsi2sd xmm0,eax
1008c10b:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008c10f:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008c113:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008c116:	f2 0f 58 d1          	addsd  xmm2,xmm1
1008c11a:	f2 0f 59 d0          	mulsd  xmm2,xmm0
1008c11e:	0f 57 c0             	xorps  xmm0,xmm0
1008c121:	f3 0f 5a c3          	cvtss2sd xmm0,xmm3
1008c125:	f2 0f 58 d0          	addsd  xmm2,xmm0
1008c129:	66 0f 5a da          	cvtpd2ps xmm3,xmm2
1008c12d:	e9 87 00 00 00       	jmp    0x1008c1b9
1008c132:	0f bf 44 56 02       	movsx  eax,WORD PTR [esi+edx*2+0x2]
1008c137:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
1008c13a:	66 0f 6e c0          	movd   xmm0,eax
1008c13e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008c141:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
1008c145:	f3 0f 58 d8          	addss  xmm3,xmm0
1008c149:	eb 6e                	jmp    0x1008c1b9
1008c14b:	0f b6 46 01          	movzx  eax,BYTE PTR [esi+0x1]
1008c14f:	0f b7 14 5e          	movzx  edx,WORD PTR [esi+ebx*2]
1008c153:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
1008c156:	7f 4f                	jg     0x1008c1a7
1008c158:	0f bf 44 5e 04       	movsx  eax,WORD PTR [esi+ebx*2+0x4]
1008c15d:	0f 57 c0             	xorps  xmm0,xmm0
1008c160:	0f 28 cd             	movaps xmm1,xmm5
1008c163:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
1008c167:	0f bf c2             	movsx  eax,dx
1008c16a:	f3 0f 59 c4          	mulss  xmm0,xmm4
1008c16e:	0f 5a d0             	cvtps2pd xmm2,xmm0
1008c171:	0f 57 c0             	xorps  xmm0,xmm0
1008c174:	f3 0f 5a c4          	cvtss2sd xmm0,xmm4
1008c178:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008c17c:	0f 57 c0             	xorps  xmm0,xmm0
1008c17f:	f2 0f 2a c0          	cvtsi2sd xmm0,eax
1008c183:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008c187:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008c18b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008c18e:	f2 0f 58 d1          	addsd  xmm2,xmm1
1008c192:	f2 0f 59 d0          	mulsd  xmm2,xmm0
1008c196:	0f 57 c0             	xorps  xmm0,xmm0
1008c199:	f3 0f 5a c3          	cvtss2sd xmm0,xmm3
1008c19d:	f2 0f 58 d0          	addsd  xmm2,xmm0
1008c1a1:	66 0f 5a da          	cvtpd2ps xmm3,xmm2
1008c1a5:	eb 12                	jmp    0x1008c1b9
1008c1a7:	0f bf c2             	movsx  eax,dx
1008c1aa:	66 0f 6e c0          	movd   xmm0,eax
1008c1ae:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008c1b1:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
1008c1b5:	f3 0f 58 d8          	addss  xmm3,xmm0
1008c1b9:	8b 55 1c             	mov    edx,DWORD PTR [ebp+0x1c]
1008c1bc:	f3 0f 11 1c ba       	movss  DWORD PTR [edx+edi*4],xmm3
1008c1c1:	8b 41 d0             	mov    eax,DWORD PTR [ecx-0x30]
1008c1c4:	83 f8 ff             	cmp    eax,0xffffffff
1008c1c7:	74 15                	je     0x1008c1de
1008c1c9:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
1008c1cc:	85 db                	test   ebx,ebx
1008c1ce:	74 0e                	je     0x1008c1de
1008c1d0:	f3 0f 10 04 83       	movss  xmm0,DWORD PTR [ebx+eax*4]
1008c1d5:	f3 0f 58 c3          	addss  xmm0,xmm3
1008c1d9:	f3 0f 11 04 ba       	movss  DWORD PTR [edx+edi*4],xmm0
1008c1de:	47                   	inc    edi
1008c1df:	83 c1 04             	add    ecx,0x4
1008c1e2:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
1008c1e5:	89 4d 10             	mov    DWORD PTR [ebp+0x10],ecx
1008c1e8:	83 ff 03             	cmp    edi,0x3
1008c1eb:	0f 8c 7f fe ff ff    	jl     0x1008c070
1008c1f1:	5f                   	pop    edi
1008c1f2:	5e                   	pop    esi
1008c1f3:	5b                   	pop    ebx
1008c1f4:	8b e5                	mov    esp,ebp
1008c1f6:	5d                   	pop    ebp
1008c1f7:	c2 18 00             	ret    0x18
