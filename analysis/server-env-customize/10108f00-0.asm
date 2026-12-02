
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108f00 <.text+0x107f00>:
10108f00:	55                   	push   ebp
10108f01:	8b ec                	mov    ebp,esp
10108f03:	83 ec 18             	sub    esp,0x18
10108f06:	53                   	push   ebx
10108f07:	56                   	push   esi
10108f08:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108f0b:	57                   	push   edi
10108f0c:	8b f9                	mov    edi,ecx
10108f0e:	8b ce                	mov    ecx,esi
10108f10:	8b 06                	mov    eax,DWORD PTR [esi]
10108f12:	ff 50 78             	call   DWORD PTR [eax+0x78]
10108f15:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10108f18:	8b d8                	mov    ebx,eax
10108f1a:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
10108f20:	a8 01                	test   al,0x1
10108f22:	75 40                	jne    0x10108f64
10108f24:	85 db                	test   ebx,ebx
10108f26:	74 3c                	je     0x10108f64
10108f28:	83 bb 24 02 00 00 08 	cmp    DWORD PTR [ebx+0x224],0x8
10108f2f:	75 33                	jne    0x10108f64
10108f31:	a8 04                	test   al,0x4
10108f33:	0f 84 cb 05 00 00    	je     0x10109504
10108f39:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108f3e:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
10108f44:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10108f4a:	51                   	push   ecx
10108f4b:	68 c0 14 1e 10       	push   0x101e14c0
10108f50:	6a 01                	push   0x1
10108f52:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10108f58:	83 c4 0c             	add    esp,0xc
10108f5b:	5f                   	pop    edi
10108f5c:	5e                   	pop    esi
10108f5d:	5b                   	pop    ebx
10108f5e:	8b e5                	mov    esp,ebp
10108f60:	5d                   	pop    ebp
10108f61:	c2 08 00             	ret    0x8
10108f64:	a8 04                	test   al,0x4
10108f66:	74 38                	je     0x10108fa0
10108f68:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108f6d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10108f70:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
10108f76:	8b 81 d0 01 00 00    	mov    eax,DWORD PTR [ecx+0x1d0]
10108f7c:	03 c2                	add    eax,edx
10108f7e:	50                   	push   eax
10108f7f:	8b 01                	mov    eax,DWORD PTR [ecx]
10108f81:	03 c2                	add    eax,edx
10108f83:	50                   	push   eax
10108f84:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10108f87:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10108f8d:	03 c2                	add    eax,edx
10108f8f:	50                   	push   eax
10108f90:	68 00 15 1e 10       	push   0x101e1500
10108f95:	6a 01                	push   0x1
10108f97:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10108f9d:	83 c4 14             	add    esp,0x14
10108fa0:	8b 97 e0 00 00 00    	mov    edx,DWORD PTR [edi+0xe0]
10108fa6:	85 d2                	test   edx,edx
10108fa8:	0f 84 8a 00 00 00    	je     0x10109038
10108fae:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10108fb1:	f3 0f 7e 81 dc 00 00 	movq   xmm0,QWORD PTR [ecx+0xdc]
10108fb8:	00 
10108fb9:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
10108fbe:	8b 81 e4 00 00 00    	mov    eax,DWORD PTR [ecx+0xe4]
10108fc4:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10108fc7:	f3 0f 7e 81 e8 00 00 	movq   xmm0,QWORD PTR [ecx+0xe8]
10108fce:	00 
10108fcf:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
10108fd4:	8b 81 f0 00 00 00    	mov    eax,DWORD PTR [ecx+0xf0]
10108fda:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10108fdd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108fe2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10108fe8:	03 c2                	add    eax,edx
10108fea:	50                   	push   eax
10108feb:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10108ff1:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10108ff7:	8d 45 f4             	lea    eax,[ebp-0xc]
10108ffa:	50                   	push   eax
10108ffb:	8d 45 e8             	lea    eax,[ebp-0x18]
10108ffe:	50                   	push   eax
10108fff:	ff 76 04             	push   DWORD PTR [esi+0x4]
10109002:	e8 29 10 01 00       	call   0x1011a030
10109007:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010900a:	83 c4 14             	add    esp,0x14
1010900d:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10109014:	74 22                	je     0x10109038
10109016:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010901b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10109021:	03 87 e0 00 00 00    	add    eax,DWORD PTR [edi+0xe0]
10109027:	50                   	push   eax
10109028:	68 30 15 1e 10       	push   0x101e1530
1010902d:	6a 01                	push   0x1
1010902f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109035:	83 c4 0c             	add    esp,0xc
10109038:	f3 0f 10 87 0c 01 00 	movss  xmm0,DWORD PTR [edi+0x10c]
1010903f:	00 
10109040:	56                   	push   esi
10109041:	6a 00                	push   0x0
10109043:	51                   	push   ecx
10109044:	8b cf                	mov    ecx,edi
10109046:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010904b:	e8 40 72 00 00       	call   0x10110290
10109050:	f3 0f 10 87 10 01 00 	movss  xmm0,DWORD PTR [edi+0x110]
10109057:	00 
10109058:	56                   	push   esi
10109059:	6a 01                	push   0x1
1010905b:	51                   	push   ecx
1010905c:	8b cf                	mov    ecx,edi
1010905e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10109063:	e8 28 72 00 00       	call   0x10110290
10109068:	f3 0f 10 87 14 01 00 	movss  xmm0,DWORD PTR [edi+0x114]
1010906f:	00 
10109070:	56                   	push   esi
10109071:	6a 02                	push   0x2
10109073:	51                   	push   ecx
10109074:	8b cf                	mov    ecx,edi
10109076:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010907b:	e8 10 72 00 00       	call   0x10110290
10109080:	f3 0f 10 87 18 01 00 	movss  xmm0,DWORD PTR [edi+0x118]
10109087:	00 
10109088:	56                   	push   esi
10109089:	6a 03                	push   0x3
1010908b:	51                   	push   ecx
1010908c:	8b cf                	mov    ecx,edi
1010908e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10109093:	e8 f8 71 00 00       	call   0x10110290
10109098:	f3 0f 10 87 08 01 00 	movss  xmm0,DWORD PTR [edi+0x108]
1010909f:	00 
101090a0:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
101090a7:	9f                   	lahf
101090a8:	f6 c4 44             	test   ah,0x44
101090ab:	7b 3a                	jnp    0x101090e7
101090ad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101090b0:	f3 0f 11 80 3c 01 00 	movss  DWORD PTR [eax+0x13c],xmm0
101090b7:	00 
101090b8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101090bb:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101090c2:	74 23                	je     0x101090e7
101090c4:	f3 0f 10 87 08 01 00 	movss  xmm0,DWORD PTR [edi+0x108]
101090cb:	00 
101090cc:	83 ec 08             	sub    esp,0x8
101090cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
101090d2:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101090d7:	68 3c 15 1e 10       	push   0x101e153c
101090dc:	6a 01                	push   0x1
101090de:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101090e4:	83 c4 10             	add    esp,0x10
101090e7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101090ea:	8b 88 14 01 00 00    	mov    ecx,DWORD PTR [eax+0x114]
101090f0:	83 f9 ff             	cmp    ecx,0xffffffff
101090f3:	74 2e                	je     0x10109123
101090f5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101090f8:	89 88 14 01 00 00    	mov    DWORD PTR [eax+0x114],ecx
101090fe:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109101:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10109108:	74 19                	je     0x10109123
1010910a:	ff b0 14 01 00 00    	push   DWORD PTR [eax+0x114]
10109110:	68 4c 15 1e 10       	push   0x101e154c
10109115:	6a 01                	push   0x1
10109117:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010911d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109120:	83 c4 0c             	add    esp,0xc
10109123:	8b 88 10 01 00 00    	mov    ecx,DWORD PTR [eax+0x110]
10109129:	83 f9 ff             	cmp    ecx,0xffffffff
1010912c:	0f 84 c0 00 00 00    	je     0x101091f2
10109132:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109135:	83 f9 fe             	cmp    ecx,0xfffffffe
10109138:	75 60                	jne    0x1010919a
1010913a:	83 b8 10 01 00 00 00 	cmp    DWORD PTR [eax+0x110],0x0
10109141:	74 2f                	je     0x10109172
10109143:	c7 80 10 01 00 00 00 	mov    DWORD PTR [eax+0x110],0x0
1010914a:	00 00 00 
1010914d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109150:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10109157:	0f 84 95 00 00 00    	je     0x101091f2
1010915d:	68 58 15 1e 10       	push   0x101e1558
10109162:	6a 01                	push   0x1
10109164:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010916a:	83 c4 08             	add    esp,0x8
1010916d:	e9 80 00 00 00       	jmp    0x101091f2
10109172:	c7 80 10 01 00 00 01 	mov    DWORD PTR [eax+0x110],0x1
10109179:	00 00 00 
1010917c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010917f:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10109186:	74 6a                	je     0x101091f2
10109188:	68 60 15 1e 10       	push   0x101e1560
1010918d:	6a 01                	push   0x1
1010918f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109195:	83 c4 08             	add    esp,0x8
10109198:	eb 58                	jmp    0x101091f2
1010919a:	83 f9 9d             	cmp    ecx,0xffffff9d
1010919d:	75 28                	jne    0x101091c7
1010919f:	c7 80 10 01 00 00 ff 	mov    DWORD PTR [eax+0x110],0xffffffff
101091a6:	ff ff ff 
101091a9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101091ac:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101091b3:	74 3d                	je     0x101091f2
101091b5:	68 68 15 1e 10       	push   0x101e1568
101091ba:	6a 01                	push   0x1
101091bc:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101091c2:	83 c4 08             	add    esp,0x8
101091c5:	eb 2b                	jmp    0x101091f2
101091c7:	89 88 10 01 00 00    	mov    DWORD PTR [eax+0x110],ecx
101091cd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101091d0:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101091d7:	74 19                	je     0x101091f2
101091d9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101091dc:	ff b0 10 01 00 00    	push   DWORD PTR [eax+0x110]
101091e2:	68 74 15 1e 10       	push   0x101e1574
101091e7:	6a 01                	push   0x1
101091e9:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101091ef:	83 c4 0c             	add    esp,0xc
101091f2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101091f5:	8b cf                	mov    ecx,edi
101091f7:	68 80 15 1e 10       	push   0x101e1580
101091fc:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
101091ff:	8b 80 18 01 00 00    	mov    eax,DWORD PTR [eax+0x118]
10109205:	c1 e8 07             	shr    eax,0x7
10109208:	f7 d0                	not    eax
1010920a:	83 e0 01             	and    eax,0x1
1010920d:	50                   	push   eax
1010920e:	ff b7 f4 00 00 00    	push   DWORD PTR [edi+0xf4]
10109214:	e8 87 22 00 00       	call   0x1010b4a0
10109219:	83 e8 01             	sub    eax,0x1
1010921c:	74 14                	je     0x10109232
1010921e:	83 e8 01             	sub    eax,0x1
10109221:	75 1c                	jne    0x1010923f
10109223:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109226:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1010922d:	00 00 00 
10109230:	eb 0d                	jmp    0x1010923f
10109232:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109235:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
1010923c:	ff ff ff 
1010923f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109242:	33 c9                	xor    ecx,ecx
10109244:	68 88 15 1e 10       	push   0x101e1588
10109249:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010924c:	39 88 0c 01 00 00    	cmp    DWORD PTR [eax+0x10c],ecx
10109252:	0f 95 c1             	setne  cl
10109255:	51                   	push   ecx
10109256:	ff b7 f8 00 00 00    	push   DWORD PTR [edi+0xf8]
1010925c:	8b cf                	mov    ecx,edi
1010925e:	e8 3d 22 00 00       	call   0x1010b4a0
10109263:	83 e8 01             	sub    eax,0x1
10109266:	74 14                	je     0x1010927c
10109268:	83 e8 01             	sub    eax,0x1
1010926b:	75 38                	jne    0x101092a5
1010926d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109270:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10109277:	00 00 00 
1010927a:	eb 29                	jmp    0x101092a5
1010927c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10109281:	33 d2                	xor    edx,edx
10109283:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
10109286:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010928c:	8b 86 b8 00 00 00    	mov    eax,DWORD PTR [esi+0xb8]
10109292:	80 3c 08 2a          	cmp    BYTE PTR [eax+ecx*1],0x2a
10109296:	0f 94 c2             	sete   dl
10109299:	83 c2 03             	add    edx,0x3
1010929c:	89 96 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],edx
101092a2:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101092a5:	85 db                	test   ebx,ebx
101092a7:	0f 84 3b 02 00 00    	je     0x101094e8
101092ad:	8b 87 04 01 00 00    	mov    eax,DWORD PTR [edi+0x104]
101092b3:	85 c0                	test   eax,eax
101092b5:	74 28                	je     0x101092df
101092b7:	89 83 1c 03 00 00    	mov    DWORD PTR [ebx+0x31c],eax
101092bd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101092c0:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101092c7:	74 16                	je     0x101092df
101092c9:	ff b7 04 01 00 00    	push   DWORD PTR [edi+0x104]
101092cf:	68 94 15 1e 10       	push   0x101e1594
101092d4:	6a 01                	push   0x1
101092d6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101092dc:	83 c4 0c             	add    esp,0xc
101092df:	8b 87 00 01 00 00    	mov    eax,DWORD PTR [edi+0x100]
101092e5:	85 c0                	test   eax,eax
101092e7:	0f 8e 88 00 00 00    	jle    0x10109375
101092ed:	68 40 f8 1d 10       	push   0x101df840
101092f2:	ff 76 04             	push   DWORD PTR [esi+0x4]
101092f5:	e8 f6 17 f0 ff       	call   0x1000aaf0
101092fa:	83 c4 08             	add    esp,0x8
101092fd:	85 c0                	test   eax,eax
101092ff:	75 46                	jne    0x10109347
10109301:	68 50 f8 1d 10       	push   0x101df850
10109306:	ff 76 04             	push   DWORD PTR [esi+0x4]
10109309:	e8 e2 17 f0 ff       	call   0x1000aaf0
1010930e:	83 c4 08             	add    esp,0x8
10109311:	85 c0                	test   eax,eax
10109313:	75 32                	jne    0x10109347
10109315:	68 64 f8 1d 10       	push   0x101df864
1010931a:	ff 76 04             	push   DWORD PTR [esi+0x4]
1010931d:	e8 ce 17 f0 ff       	call   0x1000aaf0
10109322:	83 c4 08             	add    esp,0x8
10109325:	85 c0                	test   eax,eax
10109327:	75 1e                	jne    0x10109347
10109329:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010932c:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
10109333:	74 40                	je     0x10109375
10109335:	68 bc 15 1e 10       	push   0x101e15bc
1010933a:	6a 01                	push   0x1
1010933c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109342:	83 c4 08             	add    esp,0x8
10109345:	eb 2e                	jmp    0x10109375
10109347:	8b 87 00 01 00 00    	mov    eax,DWORD PTR [edi+0x100]
1010934d:	89 86 70 03 00 00    	mov    DWORD PTR [esi+0x370],eax
10109353:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109356:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1010935d:	74 16                	je     0x10109375
1010935f:	ff b7 00 01 00 00    	push   DWORD PTR [edi+0x100]
10109365:	68 a4 15 1e 10       	push   0x101e15a4
1010936a:	6a 01                	push   0x1
1010936c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109372:	83 c4 0c             	add    esp,0xc
10109375:	8b 87 e4 00 00 00    	mov    eax,DWORD PTR [edi+0xe4]
1010937b:	85 c0                	test   eax,eax
1010937d:	74 4e                	je     0x101093cd
1010937f:	89 83 50 03 00 00    	mov    DWORD PTR [ebx+0x350],eax
10109385:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109388:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1010938f:	74 16                	je     0x101093a7
10109391:	ff b7 e4 00 00 00    	push   DWORD PTR [edi+0xe4]
10109397:	68 d4 15 1e 10       	push   0x101e15d4
1010939c:	6a 01                	push   0x1
1010939e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101093a4:	83 c4 0c             	add    esp,0xc
101093a7:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
101093ad:	e8 ce e3 f0 ff       	call   0x10017780
101093b2:	85 c0                	test   eax,eax
101093b4:	74 17                	je     0x101093cd
101093b6:	6a 00                	push   0x0
101093b8:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
101093be:	e8 7d e3 f0 ff       	call   0x10017740
101093c3:	81 8b 80 01 00 00 00 	or     DWORD PTR [ebx+0x180],0x10000
101093ca:	00 01 00 
101093cd:	8b 87 e8 00 00 00    	mov    eax,DWORD PTR [edi+0xe8]
101093d3:	83 f8 ff             	cmp    eax,0xffffffff
101093d6:	74 28                	je     0x10109400
101093d8:	89 83 54 03 00 00    	mov    DWORD PTR [ebx+0x354],eax
101093de:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101093e1:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101093e8:	74 16                	je     0x10109400
101093ea:	ff b7 e8 00 00 00    	push   DWORD PTR [edi+0xe8]
101093f0:	68 e0 15 1e 10       	push   0x101e15e0
101093f5:	6a 01                	push   0x1
101093f7:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101093fd:	83 c4 0c             	add    esp,0xc
10109400:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10109403:	8b cf                	mov    ecx,edi
10109405:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
10109408:	68 f0 15 1e 10       	push   0x101e15f0
1010940d:	56                   	push   esi
1010940e:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
10109414:	83 e0 10             	and    eax,0x10
10109417:	50                   	push   eax
10109418:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
1010941e:	e8 7d 20 00 00       	call   0x1010b4a0
10109423:	83 e8 01             	sub    eax,0x1
10109426:	74 11                	je     0x10109439
10109428:	83 e8 01             	sub    eax,0x1
1010942b:	75 3c                	jne    0x10109469
1010942d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10109430:	83 a0 a4 01 00 00 ef 	and    DWORD PTR [eax+0x1a4],0xffffffef
10109437:	eb 30                	jmp    0x10109469
10109439:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010943c:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
10109442:	83 88 a4 01 00 00 10 	or     DWORD PTR [eax+0x1a4],0x10
10109449:	e8 32 e3 f0 ff       	call   0x10017780
1010944e:	85 c0                	test   eax,eax
10109450:	74 17                	je     0x10109469
10109452:	6a 00                	push   0x0
10109454:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
1010945a:	e8 e1 e2 f0 ff       	call   0x10017740
1010945f:	81 8b 80 01 00 00 00 	or     DWORD PTR [ebx+0x180],0x10000
10109466:	00 01 00 
10109469:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010946c:	8b cf                	mov    ecx,edi
1010946e:	68 fc 15 1e 10       	push   0x101e15fc
10109473:	56                   	push   esi
10109474:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
1010947a:	25 00 00 80 00       	and    eax,0x800000
1010947f:	50                   	push   eax
10109480:	ff b7 f0 00 00 00    	push   DWORD PTR [edi+0xf0]
10109486:	e8 15 20 00 00       	call   0x1010b4a0
1010948b:	83 e8 01             	sub    eax,0x1
1010948e:	74 14                	je     0x101094a4
10109490:	83 e8 01             	sub    eax,0x1
10109493:	75 1c                	jne    0x101094b1
10109495:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10109498:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xff7fffff
1010949f:	ff 7f ff 
101094a2:	eb 0d                	jmp    0x101094b1
101094a4:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
101094a7:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x800000
101094ae:	00 80 00 
101094b1:	8b 83 ec 02 00 00    	mov    eax,DWORD PTR [ebx+0x2ec]
101094b7:	8b cf                	mov    ecx,edi
101094b9:	68 08 16 1e 10       	push   0x101e1608
101094be:	56                   	push   esi
101094bf:	83 e0 01             	and    eax,0x1
101094c2:	50                   	push   eax
101094c3:	ff b7 fc 00 00 00    	push   DWORD PTR [edi+0xfc]
101094c9:	e8 d2 1f 00 00       	call   0x1010b4a0
101094ce:	83 e8 01             	sub    eax,0x1
101094d1:	74 0e                	je     0x101094e1
101094d3:	83 e8 01             	sub    eax,0x1
101094d6:	75 10                	jne    0x101094e8
101094d8:	83 a3 ec 02 00 00 fe 	and    DWORD PTR [ebx+0x2ec],0xfffffffe
101094df:	eb 07                	jmp    0x101094e8
101094e1:	83 8b ec 02 00 00 01 	or     DWORD PTR [ebx+0x2ec],0x1
101094e8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101094eb:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
101094f2:	74 10                	je     0x10109504
101094f4:	68 90 15 1e 10       	push   0x101e1590
101094f9:	6a 01                	push   0x1
101094fb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109501:	83 c4 08             	add    esp,0x8
10109504:	5f                   	pop    edi
10109505:	5e                   	pop    esi
10109506:	5b                   	pop    ebx
10109507:	8b e5                	mov    esp,ebp
10109509:	5d                   	pop    ebp
1010950a:	c2 08 00             	ret    0x8
