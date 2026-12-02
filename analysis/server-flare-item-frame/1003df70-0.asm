
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003df70 <.text+0x3cf70>:
1003df70:	55                   	push   ebp
1003df71:	8b ec                	mov    ebp,esp
1003df73:	83 e4 f8             	and    esp,0xfffffff8
1003df76:	83 ec 0c             	sub    esp,0xc
1003df79:	53                   	push   ebx
1003df7a:	56                   	push   esi
1003df7b:	8b f1                	mov    esi,ecx
1003df7d:	57                   	push   edi
1003df7e:	8b 9e 60 01 00 00    	mov    ebx,DWORD PTR [esi+0x160]
1003df84:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
1003df87:	f3 0f 10 4f 24       	movss  xmm1,DWORD PTR [edi+0x24]
1003df8c:	f3 0f 10 47 20       	movss  xmm0,DWORD PTR [edi+0x20]
1003df91:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003df95:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003df99:	f3 0f 58 c1          	addss  xmm0,xmm1
1003df9d:	0f 57 c9             	xorps  xmm1,xmm1
1003dfa0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003dfa3:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003dfa7:	77 06                	ja     0x1003dfaf
1003dfa9:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003dfad:	eb 05                	jmp    0x1003dfb4
1003dfaf:	e8 dc de 12 00       	call   0x1016be90
1003dfb4:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
1003dfbb:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003dfbf:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
1003dfc5:	74 48                	je     0x1003e00f
1003dfc7:	85 db                	test   ebx,ebx
1003dfc9:	74 44                	je     0x1003e00f
1003dfcb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dfce:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003dfd5:	75 38                	jne    0x1003e00f
1003dfd7:	6a 64                	push   0x64
1003dfd9:	6a 20                	push   0x20
1003dfdb:	83 ec 08             	sub    esp,0x8
1003dfde:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003dfe5:	00 
1003dfe6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003dfed:	68 c8 8a 1a 10       	push   0x101a8ac8
1003dff2:	6a 01                	push   0x1
1003dff4:	ff b7 0c 02 00 00    	push   DWORD PTR [edi+0x20c]
1003dffa:	e8 f1 e9 0b 00       	call   0x100fc9f0
1003dfff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e004:	83 c4 1c             	add    esp,0x1c
1003e007:	8b 00                	mov    eax,DWORD PTR [eax]
1003e009:	89 86 fc 01 00 00    	mov    DWORD PTR [esi+0x1fc],eax
1003e00f:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1003e016:	0f 85 46 04 00 00    	jne    0x1003e462
1003e01c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003e023:	0f 85 39 04 00 00    	jne    0x1003e462
1003e029:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1003e030:	0f 84 2c 04 00 00    	je     0x1003e462
1003e036:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e03b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e03f:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1003e046:	0f 86 16 04 00 00    	jbe    0x1003e462
1003e04c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003e052:	e8 49 7d 0b 00       	call   0x100f5da0
1003e057:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1003e05d:	85 c0                	test   eax,eax
1003e05f:	0f 84 a5 00 00 00    	je     0x1003e10a
1003e065:	85 c9                	test   ecx,ecx
1003e067:	0f 85 2e 01 00 00    	jne    0x1003e19b
1003e06d:	8b 06                	mov    eax,DWORD PTR [esi]
1003e06f:	51                   	push   ecx
1003e070:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1003e077:	00 00 00 
1003e07a:	8b ce                	mov    ecx,esi
1003e07c:	6a 01                	push   0x1
1003e07e:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003e084:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e087:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e08e:	75 04                	jne    0x1003e094
1003e090:	6a 1d                	push   0x1d
1003e092:	eb 02                	jmp    0x1003e096
1003e094:	6a 1b                	push   0x1b
1003e096:	ff d2                	call   edx
1003e098:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e09e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e0a1:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003e0a7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e0aa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e0b0:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003e0b6:	83 c4 04             	add    esp,0x4
1003e0b9:	50                   	push   eax
1003e0ba:	e8 d1 12 fd ff       	call   0x1000f390
1003e0bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e0c4:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1003e0c8:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [esp+0x18]
1003e0ce:	0f 5a ca             	cvtps2pd xmm1,xmm2
1003e0d1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e0d5:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1003e0dc:	10 
1003e0dd:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e0e0:	f2 0f 58 c8          	addsd  xmm1,xmm0
1003e0e4:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1003e0e8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003e0ef:	00 
1003e0f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e0f5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e0f9:	f3 0f 58 c2          	addss  xmm0,xmm2
1003e0fd:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003e104:	00 
1003e105:	e9 8e 00 00 00       	jmp    0x1003e198
1003e10a:	83 f9 05             	cmp    ecx,0x5
1003e10d:	0f 85 88 00 00 00    	jne    0x1003e19b
1003e113:	8b 06                	mov    eax,DWORD PTR [esi]
1003e115:	8b ce                	mov    ecx,esi
1003e117:	6a 00                	push   0x0
1003e119:	6a 01                	push   0x1
1003e11b:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003e121:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e124:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e12b:	75 04                	jne    0x1003e131
1003e12d:	6a 1e                	push   0x1e
1003e12f:	eb 02                	jmp    0x1003e133
1003e131:	6a 1c                	push   0x1c
1003e133:	ff d2                	call   edx
1003e135:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e13b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e13e:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003e144:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e147:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e14d:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003e153:	83 c4 04             	add    esp,0x4
1003e156:	50                   	push   eax
1003e157:	e8 34 12 fd ff       	call   0x1000f390
1003e15c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e161:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1003e165:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e169:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
1003e16f:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003e176:	00 
1003e177:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e17c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e180:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
1003e186:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003e18d:	00 00 00 
1003e190:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003e197:	00 
1003e198:	83 c4 08             	add    esp,0x8
1003e19b:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
1003e1a1:	0f 57 c0             	xorps  xmm0,xmm0
1003e1a4:	0f 2f c8             	comiss xmm1,xmm0
1003e1a7:	0f 86 d6 00 00 00    	jbe    0x1003e283
1003e1ad:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e1b3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e1b6:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003e1bd:	00 04 00 
1003e1c0:	0f 84 bd 00 00 00    	je     0x1003e283
1003e1c6:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003e1cc:	83 f8 05             	cmp    eax,0x5
1003e1cf:	0f 84 ae 00 00 00    	je     0x1003e283
1003e1d5:	83 f8 01             	cmp    eax,0x1
1003e1d8:	0f 84 a5 00 00 00    	je     0x1003e283
1003e1de:	8b 06                	mov    eax,DWORD PTR [esi]
1003e1e0:	8b ce                	mov    ecx,esi
1003e1e2:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1003e1e9:	00 00 00 
1003e1ec:	6a 00                	push   0x0
1003e1ee:	6a 01                	push   0x1
1003e1f0:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003e1f6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e1f9:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e200:	75 04                	jne    0x1003e206
1003e202:	6a 0c                	push   0xc
1003e204:	eb 02                	jmp    0x1003e208
1003e206:	6a 09                	push   0x9
1003e208:	ff d2                	call   edx
1003e20a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e210:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e213:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003e219:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e21c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e222:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003e228:	83 c4 04             	add    esp,0x4
1003e22b:	50                   	push   eax
1003e22c:	e8 5f 11 fd ff       	call   0x1000f390
1003e231:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e236:	83 c4 08             	add    esp,0x8
1003e239:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1003e23d:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1003e243:	0f 5a ca             	cvtps2pd xmm1,xmm2
1003e246:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e24a:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1003e251:	10 
1003e252:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e255:	f2 0f 58 c8          	addsd  xmm1,xmm0
1003e259:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1003e25d:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
1003e263:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003e26a:	00 
1003e26b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e270:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e274:	f3 0f 58 c2          	addss  xmm0,xmm2
1003e278:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003e27f:	00 
1003e280:	0f 57 c0             	xorps  xmm0,xmm0
1003e283:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003e289:	8b f9                	mov    edi,ecx
1003e28b:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1003e28e:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1003e295:	00 04 00 
1003e298:	0f 84 e1 00 00 00    	je     0x1003e37f
1003e29e:	0f 2f c8             	comiss xmm1,xmm0
1003e2a1:	0f 86 d8 00 00 00    	jbe    0x1003e37f
1003e2a7:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003e2ad:	83 f8 05             	cmp    eax,0x5
1003e2b0:	0f 84 c9 00 00 00    	je     0x1003e37f
1003e2b6:	83 f8 01             	cmp    eax,0x1
1003e2b9:	0f 85 c0 00 00 00    	jne    0x1003e37f
1003e2bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e2c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e2c8:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003e2cf:	0f 86 aa 00 00 00    	jbe    0x1003e37f
1003e2d5:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1003e2da:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1003e2df:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003e2e3:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003e2e7:	f3 0f 58 c1          	addss  xmm0,xmm1
1003e2eb:	0f 57 c9             	xorps  xmm1,xmm1
1003e2ee:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e2f1:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003e2f5:	77 06                	ja     0x1003e2fd
1003e2f7:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003e2fb:	eb 05                	jmp    0x1003e302
1003e2fd:	e8 8e db 12 00       	call   0x1016be90
1003e302:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003e306:	0f 57 c9             	xorps  xmm1,xmm1
1003e309:	0f 2e c1             	ucomiss xmm0,xmm1
1003e30c:	9f                   	lahf
1003e30d:	f6 c4 44             	test   ah,0x44
1003e310:	7b 70                	jnp    0x1003e382
1003e312:	8b 06                	mov    eax,DWORD PTR [esi]
1003e314:	8b ce                	mov    ecx,esi
1003e316:	6a 00                	push   0x0
1003e318:	6a 01                	push   0x1
1003e31a:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003e320:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e323:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e32a:	75 04                	jne    0x1003e330
1003e32c:	6a 0d                	push   0xd
1003e32e:	eb 02                	jmp    0x1003e332
1003e330:	6a 0a                	push   0xa
1003e332:	ff d2                	call   edx
1003e334:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e33a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e33d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003e343:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e346:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e34c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003e352:	83 c4 04             	add    esp,0x4
1003e355:	50                   	push   eax
1003e356:	e8 35 10 fd ff       	call   0x1000f390
1003e35b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e360:	83 c4 08             	add    esp,0x8
1003e363:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003e369:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1003e36d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e371:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
1003e377:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003e37e:	00 
1003e37f:	0f 57 c9             	xorps  xmm1,xmm1
1003e382:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003e385:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003e38c:	00 04 00 
1003e38f:	74 0b                	je     0x1003e39c
1003e391:	0f 2f 4c 24 14       	comiss xmm1,DWORD PTR [esp+0x14]
1003e396:	0f 82 c6 00 00 00    	jb     0x1003e462
1003e39c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e3a1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e3a5:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003e3ac:	0f 86 b0 00 00 00    	jbe    0x1003e462
1003e3b2:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003e3b8:	83 f8 05             	cmp    eax,0x5
1003e3bb:	0f 84 a1 00 00 00    	je     0x1003e462
1003e3c1:	83 f8 01             	cmp    eax,0x1
1003e3c4:	0f 85 98 00 00 00    	jne    0x1003e462
1003e3ca:	8b 06                	mov    eax,DWORD PTR [esi]
1003e3cc:	8b ce                	mov    ecx,esi
1003e3ce:	6a 00                	push   0x0
1003e3d0:	6a 01                	push   0x1
1003e3d2:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003e3d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e3db:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e3e2:	75 04                	jne    0x1003e3e8
1003e3e4:	6a 0e                	push   0xe
1003e3e6:	eb 02                	jmp    0x1003e3ea
1003e3e8:	6a 0b                	push   0xb
1003e3ea:	ff d2                	call   edx
1003e3ec:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e3f2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e3f5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003e3fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e3fe:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e404:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003e40a:	83 c4 04             	add    esp,0x4
1003e40d:	50                   	push   eax
1003e40e:	e8 7d 0f fd ff       	call   0x1000f390
1003e413:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e418:	dd d8                	fstp   st(0)
1003e41a:	83 c4 08             	add    esp,0x8
1003e41d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e421:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e424:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1003e42b:	10 
1003e42c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003e430:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003e437:	00 
1003e438:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e43d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e441:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e444:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003e44b:	00 00 00 
1003e44e:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1003e455:	10 
1003e456:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003e45a:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003e461:	00 
1003e462:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e467:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003e46a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e46e:	0f 2f 81 08 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x208]
1003e475:	0f 86 32 02 00 00    	jbe    0x1003e6ad
1003e47b:	83 b9 48 02 00 00 01 	cmp    DWORD PTR [ecx+0x248],0x1
1003e482:	0f 85 25 02 00 00    	jne    0x1003e6ad
1003e488:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
1003e48f:	0f 85 18 02 00 00    	jne    0x1003e6ad
1003e495:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e49b:	6a 64                	push   0x64
1003e49d:	6a 20                	push   0x20
1003e49f:	83 ec 08             	sub    esp,0x8
1003e4a2:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
1003e4a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e4ac:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003e4b3:	00 
1003e4b4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003e4bb:	c7 80 48 02 00 00 02 	mov    DWORD PTR [eax+0x248],0x2
1003e4c2:	00 00 00 
1003e4c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e4c8:	68 c8 8a 1a 10       	push   0x101a8ac8
1003e4cd:	6a 01                	push   0x1
1003e4cf:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
1003e4d6:	00 00 00 
1003e4d9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e4df:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e4e2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e4e8:	e8 03 e5 0b 00       	call   0x100fc9f0
1003e4ed:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e4f3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e4f6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e4fc:	6a 00                	push   0x0
1003e4fe:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
1003e504:	6a 08                	push   0x8
1003e506:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003e50c:	6a 00                	push   0x0
1003e50e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003e514:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003e51a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e520:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e523:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e529:	6a 00                	push   0x0
1003e52b:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003e531:	6a 01                	push   0x1
1003e533:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003e539:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e53c:	83 c4 40             	add    esp,0x40
1003e53f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e545:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003e54b:	50                   	push   eax
1003e54c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003e552:	68 08 e0 1a 10       	push   0x101ae008
1003e557:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003e55d:	6a 01                	push   0x1
1003e55f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003e565:	68 cc dc 1a 10       	push   0x101adccc
1003e56a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003e570:	6a 00                	push   0x0
1003e572:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003e578:	83 c4 18             	add    esp,0x18
1003e57b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003e581:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003e587:	80 b9 ea 21 00 00 00 	cmp    BYTE PTR [ecx+0x21ea],0x0
1003e58e:	75 13                	jne    0x1003e5a3
1003e590:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
1003e596:	ff 8c 81 40 25 00 00 	dec    DWORD PTR [ecx+eax*4+0x2540]
1003e59d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003e5a3:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
1003e5a9:	83 bc 81 40 25 00 00 	cmp    DWORD PTR [ecx+eax*4+0x2540],0x0
1003e5b0:	00 
1003e5b1:	7d 11                	jge    0x1003e5c4
1003e5b3:	c7 84 81 40 25 00 00 	mov    DWORD PTR [ecx+eax*4+0x2540],0x0
1003e5ba:	00 00 00 00 
1003e5be:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003e5c4:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003e5c7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e5cd:	6a 00                	push   0x0
1003e5cf:	ff 35 b8 65 22 10    	push   DWORD PTR ds:0x102265b8
1003e5d5:	6a 01                	push   0x1
1003e5d7:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003e5dd:	ff b6 68 01 00 00    	push   DWORD PTR [esi+0x168]
1003e5e3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003e5e9:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
1003e5f0:	ff b0 a4 18 23 10    	push   DWORD PTR [eax+0x102318a4]
1003e5f6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003e5fc:	8b 8e dc 01 00 00    	mov    ecx,DWORD PTR [esi+0x1dc]
1003e602:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e608:	ff b4 88 40 25 00 00 	push   DWORD PTR [eax+ecx*4+0x2540]
1003e60f:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003e615:	83 c4 1c             	add    esp,0x1c
1003e618:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003e61e:	80 be fa 01 00 00 00 	cmp    BYTE PTR [esi+0x1fa],0x0
1003e625:	8b 8e dc 01 00 00    	mov    ecx,DWORD PTR [esi+0x1dc]
1003e62b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e631:	8b 84 88 40 25 00 00 	mov    eax,DWORD PTR [eax+ecx*4+0x2540]
1003e638:	89 86 20 01 00 00    	mov    DWORD PTR [esi+0x120],eax
1003e63e:	75 6d                	jne    0x1003e6ad
1003e640:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
1003e647:	75 64                	jne    0x1003e6ad
1003e649:	8b 06                	mov    eax,DWORD PTR [esi]
1003e64b:	8b ce                	mov    ecx,esi
1003e64d:	6a 00                	push   0x0
1003e64f:	6a 01                	push   0x1
1003e651:	6a 10                	push   0x10
1003e653:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003e659:	8b 06                	mov    eax,DWORD PTR [esi]
1003e65b:	51                   	push   ecx
1003e65c:	8b ce                	mov    ecx,esi
1003e65e:	c7 46 78 10 eb 03 10 	mov    DWORD PTR [esi+0x78],0x1003eb10
1003e665:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003e66c:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003e66f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e674:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e678:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e67e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e681:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
1003e688:	10 
1003e689:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003e68d:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003e694:	00 
1003e695:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003e69c:	00 
1003e69d:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003e6a4:	00 
1003e6a5:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003e6ac:	00 
1003e6ad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003e6b0:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
1003e6b6:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003e6bd:	8b 8a d0 05 00 00    	mov    ecx,DWORD PTR [edx+0x5d0]
1003e6c3:	0f 85 94 00 00 00    	jne    0x1003e75d
1003e6c9:	f6 c1 10             	test   cl,0x10
1003e6cc:	75 12                	jne    0x1003e6e0
1003e6ce:	80 be f9 01 00 00 00 	cmp    BYTE PTR [esi+0x1f9],0x0
1003e6d5:	75 09                	jne    0x1003e6e0
1003e6d7:	83 c9 10             	or     ecx,0x10
1003e6da:	89 8a d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],ecx
1003e6e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e6e5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e6e9:	0f 2f 86 fc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1fc]
1003e6f0:	76 79                	jbe    0x1003e76b
1003e6f2:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
1003e6f9:	75 70                	jne    0x1003e76b
1003e6fb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003e701:	6a 64                	push   0x64
1003e703:	6a 00                	push   0x0
1003e705:	83 ec 08             	sub    esp,0x8
1003e708:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003e70b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003e712:	3f 
1003e713:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003e71a:	68 c8 8a 1a 10       	push   0x101a8ac8
1003e71f:	6a 01                	push   0x1
1003e721:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003e727:	e8 c4 e2 0b 00       	call   0x100fc9f0
1003e72c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e731:	83 c4 1c             	add    esp,0x1c
1003e734:	8b ce                	mov    ecx,esi
1003e736:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003e73a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003e73d:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
1003e744:	10 
1003e745:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003e749:	f3 0f 11 86 fc 01 00 	movss  DWORD PTR [esi+0x1fc],xmm0
1003e750:	00 
1003e751:	e8 0a ee 0d 00       	call   0x1011d560
1003e756:	5f                   	pop    edi
1003e757:	5e                   	pop    esi
1003e758:	5b                   	pop    ebx
1003e759:	8b e5                	mov    esp,ebp
1003e75b:	5d                   	pop    ebp
1003e75c:	c3                   	ret
1003e75d:	f6 c1 10             	test   cl,0x10
1003e760:	74 09                	je     0x1003e76b
1003e762:	83 e1 ef             	and    ecx,0xffffffef
1003e765:	89 8a d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],ecx
1003e76b:	8b ce                	mov    ecx,esi
1003e76d:	e8 ee ed 0d 00       	call   0x1011d560
1003e772:	5f                   	pop    edi
1003e773:	5e                   	pop    esi
1003e774:	5b                   	pop    ebx
1003e775:	8b e5                	mov    esp,ebp
1003e777:	5d                   	pop    ebp
1003e778:	c3                   	ret
