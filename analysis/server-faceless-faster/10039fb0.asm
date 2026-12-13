
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039fb0 <.text+0x38fb0>:
10039fb0:	55                   	push   ebp
10039fb1:	8b ec                	mov    ebp,esp
10039fb3:	83 ec 0c             	sub    esp,0xc
10039fb6:	56                   	push   esi
10039fb7:	8b f1                	mov    esi,ecx
10039fb9:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10039fbc:	57                   	push   edi
10039fbd:	8b 01                	mov    eax,DWORD PTR [ecx]
10039fbf:	83 e8 01             	sub    eax,0x1
10039fc2:	0f 84 61 01 00 00    	je     0x1003a129
10039fc8:	83 e8 01             	sub    eax,0x1
10039fcb:	0f 84 cc 00 00 00    	je     0x1003a09d
10039fd1:	83 e8 01             	sub    eax,0x1
10039fd4:	74 10                	je     0x10039fe6
10039fd6:	51                   	push   ecx
10039fd7:	8b ce                	mov    ecx,esi
10039fd9:	e8 32 53 08 00       	call   0x100bf310
10039fde:	5f                   	pop    edi
10039fdf:	5e                   	pop    esi
10039fe0:	8b e5                	mov    esp,ebp
10039fe2:	5d                   	pop    ebp
10039fe3:	c2 04 00             	ret    0x4
10039fe6:	f3 0f 2c 05 b8 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b8
10039fed:	10 
10039fee:	6a 00                	push   0x0
10039ff0:	6a 00                	push   0x0
10039ff2:	6a 04                	push   0x4
10039ff4:	50                   	push   eax
10039ff5:	51                   	push   ecx
10039ff6:	8b ce                	mov    ecx,esi
10039ff8:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
10039fff:	e8 4c d9 04 00       	call   0x10087950
1003a004:	8b c8                	mov    ecx,eax
1003a006:	85 c9                	test   ecx,ecx
1003a008:	0f 84 91 01 00 00    	je     0x1003a19f
1003a00e:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a011:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003a018:	74 60                	je     0x1003a07a
1003a01a:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1003a021:	10 
1003a022:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003a029:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a02e:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1003a031:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1003a036:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1003a03b:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1003a040:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003a044:	f3 0f 5c e0          	subss  xmm4,xmm0
1003a048:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1003a04d:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1003a052:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003a056:	f3 0f 59 cb          	mulss  xmm1,xmm3
1003a05a:	f3 0f 5c d0          	subss  xmm2,xmm0
1003a05e:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1003a063:	f3 0f 5c c1          	subss  xmm0,xmm1
1003a067:	0f 14 e2             	unpcklps xmm4,xmm2
1003a06a:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1003a06f:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1003a074:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1003a077:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003a07a:	6a 05                	push   0x5
1003a07c:	6a fb                	push   0xfffffffb
1003a07e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a084:	6a 02                	push   0x2
1003a086:	6a 00                	push   0x0
1003a088:	8d 78 64             	lea    edi,[eax+0x64]
1003a08b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a091:	8b 0c 85 94 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x10212294]
1003a098:	e9 20 01 00 00       	jmp    0x1003a1bd
1003a09d:	f3 0f 2c 05 b4 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b4
1003a0a4:	10 
1003a0a5:	6a 00                	push   0x0
1003a0a7:	6a 00                	push   0x0
1003a0a9:	6a 04                	push   0x4
1003a0ab:	50                   	push   eax
1003a0ac:	51                   	push   ecx
1003a0ad:	8b ce                	mov    ecx,esi
1003a0af:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003a0b6:	e8 95 d8 04 00       	call   0x10087950
1003a0bb:	8b c8                	mov    ecx,eax
1003a0bd:	85 c9                	test   ecx,ecx
1003a0bf:	0f 84 da 00 00 00    	je     0x1003a19f
1003a0c5:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a0c8:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003a0cf:	74 a9                	je     0x1003a07a
1003a0d1:	f3 0f 10 0d 1c 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f1c
1003a0d8:	10 
1003a0d9:	c7 40 70 00 00 90 41 	mov    DWORD PTR [eax+0x70],0x41900000
1003a0e0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a0e3:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003a0ea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a0ef:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1003a0f2:	f3 0f 10 58 40       	movss  xmm3,DWORD PTR [eax+0x40]
1003a0f7:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1003a0fc:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
1003a101:	f3 0f 59 d9          	mulss  xmm3,xmm1
1003a105:	f3 0f 59 d1          	mulss  xmm2,xmm1
1003a109:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
1003a10e:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003a112:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
1003a117:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
1003a11c:	0f 14 da             	unpcklps xmm3,xmm2
1003a11f:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1003a124:	e9 46 ff ff ff       	jmp    0x1003a06f
1003a129:	f3 0f 2c 05 b4 67 22 	cvttss2si eax,DWORD PTR ds:0x102267b4
1003a130:	10 
1003a131:	6a 00                	push   0x0
1003a133:	6a 00                	push   0x0
1003a135:	6a 04                	push   0x4
1003a137:	50                   	push   eax
1003a138:	51                   	push   ecx
1003a139:	8b ce                	mov    ecx,esi
1003a13b:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003a142:	e8 09 d8 04 00       	call   0x10087950
1003a147:	8b c8                	mov    ecx,eax
1003a149:	85 c9                	test   ecx,ecx
1003a14b:	74 52                	je     0x1003a19f
1003a14d:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a150:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003a157:	0f 84 1d ff ff ff    	je     0x1003a07a
1003a15d:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1003a164:	10 
1003a165:	c7 40 70 00 00 90 c1 	mov    DWORD PTR [eax+0x70],0xc1900000
1003a16c:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a16f:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003a176:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a17b:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1003a17e:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
1003a183:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1003a188:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
1003a18d:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003a191:	f3 0f 5c e0          	subss  xmm4,xmm0
1003a195:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
1003a19a:	e9 ae fe ff ff       	jmp    0x1003a04d
1003a19f:	6a 05                	push   0x5
1003a1a1:	6a fb                	push   0xfffffffb
1003a1a3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a1a9:	6a 01                	push   0x1
1003a1ab:	6a 00                	push   0x0
1003a1ad:	8d 78 64             	lea    edi,[eax+0x64]
1003a1b0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a1b6:	8b 0c 85 a0 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x102122a0]
1003a1bd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003a1c0:	83 c4 10             	add    esp,0x10
1003a1c3:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1003a1c9:	57                   	push   edi
1003a1ca:	6a 00                	push   0x0
1003a1cc:	83 ec 08             	sub    esp,0x8
1003a1cf:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003a1d6:	3f 
1003a1d7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003a1de:	51                   	push   ecx
1003a1df:	6a 01                	push   0x1
1003a1e1:	50                   	push   eax
1003a1e2:	e8 09 28 0c 00       	call   0x100fc9f0
1003a1e7:	6a 01                	push   0x1
1003a1e9:	6a 00                	push   0x0
1003a1eb:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a1f1:	83 c4 24             	add    esp,0x24
1003a1f4:	85 c0                	test   eax,eax
1003a1f6:	74 07                	je     0x1003a1ff
1003a1f8:	8b ce                	mov    ecx,esi
1003a1fa:	e8 11 fd ff ff       	call   0x10039f10
1003a1ff:	5f                   	pop    edi
1003a200:	5e                   	pop    esi
1003a201:	8b e5                	mov    esp,ebp
1003a203:	5d                   	pop    ebp
1003a204:	c2 04 00             	ret    0x4
