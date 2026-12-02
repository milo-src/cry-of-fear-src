
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032e70 <.text+0x31e70>:
10032e70:	53                   	push   ebx
10032e71:	8b dc                	mov    ebx,esp
10032e73:	83 ec 08             	sub    esp,0x8
10032e76:	83 e4 f0             	and    esp,0xfffffff0
10032e79:	83 c4 04             	add    esp,0x4
10032e7c:	55                   	push   ebp
10032e7d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
10032e80:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
10032e84:	8b ec                	mov    ebp,esp
10032e86:	83 ec 28             	sub    esp,0x28
10032e89:	56                   	push   esi
10032e8a:	8b f1                	mov    esi,ecx
10032e8c:	57                   	push   edi
10032e8d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032e93:	85 c9                	test   ecx,ecx
10032e95:	0f 84 00 01 00 00    	je     0x10032f9b
10032e9b:	ff b1 70 1e 00 00    	push   DWORD PTR [ecx+0x1e70]
10032ea1:	e8 6a d4 0a 00       	call   0x100e0310
10032ea6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032eac:	8b f8                	mov    edi,eax
10032eae:	ff b1 74 1e 00 00    	push   DWORD PTR [ecx+0x1e74]
10032eb4:	e8 57 d4 0a 00       	call   0x100e0310
10032eb9:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10032ebf:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10032ec4:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10032ec7:	e8 f4 5e 00 00       	call   0x10038dc0
10032ecc:	84 c0                	test   al,al
10032ece:	74 28                	je     0x10032ef8
10032ed0:	83 3d a8 19 21 10 00 	cmp    DWORD PTR ds:0x102119a8,0x0
10032ed7:	75 0f                	jne    0x10032ee8
10032ed9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032edf:	a3 a8 19 21 10       	mov    ds:0x102119a8,eax
10032ee4:	85 c0                	test   eax,eax
10032ee6:	74 10                	je     0x10032ef8
10032ee8:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10032eee:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10032ef3:	e8 c8 60 00 00       	call   0x10038fc0
10032ef8:	85 ff                	test   edi,edi
10032efa:	74 0a                	je     0x10032f06
10032efc:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
10032f00:	0f 85 95 00 00 00    	jne    0x10032f9b
10032f06:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032f0c:	85 c0                	test   eax,eax
10032f0e:	74 2d                	je     0x10032f3d
10032f10:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
10032f13:	8b 86 68 01 00 00    	mov    eax,DWORD PTR [esi+0x168]
10032f19:	56                   	push   esi
10032f1a:	8b 8a 6c 01 00 00    	mov    ecx,DWORD PTR [edx+0x16c]
10032f20:	0f b3 c1             	btr    ecx,eax
10032f23:	89 8a 6c 01 00 00    	mov    DWORD PTR [edx+0x16c],ecx
10032f29:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032f2f:	8b 01                	mov    eax,DWORD PTR [ecx]
10032f31:	ff 90 90 00 00 00    	call   DWORD PTR [eax+0x90]
10032f37:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032f3d:	c7 80 24 06 00 00 00 	mov    DWORD PTR [eax+0x624],0x0
10032f44:	00 00 00 
10032f47:	8b ce                	mov    ecx,esi
10032f49:	8b 06                	mov    eax,DWORD PTR [esi]
10032f4b:	ff 90 60 01 00 00    	call   DWORD PTR [eax+0x160]
10032f51:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
10032f55:	74 2c                	je     0x10032f83
10032f57:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
10032f5a:	8b 07                	mov    eax,DWORD PTR [edi]
10032f5c:	8b cf                	mov    ecx,edi
10032f5e:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
10032f64:	8b 07                	mov    eax,DWORD PTR [edi]
10032f66:	8b cf                	mov    ecx,edi
10032f68:	ff 90 50 01 00 00    	call   DWORD PTR [eax+0x150]
10032f6e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032f74:	89 b8 2c 25 00 00    	mov    DWORD PTR [eax+0x252c],edi
10032f7a:	5f                   	pop    edi
10032f7b:	5e                   	pop    esi
10032f7c:	8b e5                	mov    esp,ebp
10032f7e:	5d                   	pop    ebp
10032f7f:	8b e3                	mov    esp,ebx
10032f81:	5b                   	pop    ebx
10032f82:	c3                   	ret
10032f83:	85 ff                	test   edi,edi
10032f85:	75 d3                	jne    0x10032f5a
10032f87:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032f8d:	e8 5e ee 0b 00       	call   0x100f1df0
10032f92:	5f                   	pop    edi
10032f93:	5e                   	pop    esi
10032f94:	8b e5                	mov    esp,ebp
10032f96:	5d                   	pop    ebp
10032f97:	8b e3                	mov    esp,ebx
10032f99:	5b                   	pop    ebx
10032f9a:	c3                   	ret
10032f9b:	83 be 00 02 00 00 0d 	cmp    DWORD PTR [esi+0x200],0xd
10032fa2:	0f 57 c0             	xorps  xmm0,xmm0
10032fa5:	0f 29 45 e0          	movaps XMMWORD PTR [ebp-0x20],xmm0
10032fa9:	0f 85 3d 02 00 00    	jne    0x100331ec
10032faf:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032fb5:	85 c9                	test   ecx,ecx
10032fb7:	0f 84 2f 02 00 00    	je     0x100331ec
10032fbd:	6a 0d                	push   0xd
10032fbf:	e8 4c d3 0a 00       	call   0x100e0310
10032fc4:	8b f8                	mov    edi,eax
10032fc6:	85 ff                	test   edi,edi
10032fc8:	0f 84 1e 02 00 00    	je     0x100331ec
10032fce:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10032fd4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10032fd7:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
10032fdb:	0f 2f 80 08 02 00 00 	comiss xmm0,DWORD PTR [eax+0x208]
10032fe2:	0f 86 68 01 00 00    	jbe    0x10033150
10032fe8:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10032fef:	0f 85 5b 01 00 00    	jne    0x10033150
10032ff5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032ffb:	6a 64                	push   0x64
10032ffd:	6a 20                	push   0x20
10032fff:	83 ec 08             	sub    esp,0x8
10033002:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
10033009:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003300c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10033013:	00 
10033014:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003301b:	c7 80 48 02 00 00 02 	mov    DWORD PTR [eax+0x248],0x2
10033022:	00 00 00 
10033025:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10033028:	68 c8 8a 1a 10       	push   0x101a8ac8
1003302d:	6a 01                	push   0x1
1003302f:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
10033036:	00 00 00 
10033039:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003303f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033042:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10033048:	e8 a3 99 0c 00       	call   0x100fc9f0
1003304d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033053:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033056:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003305c:	6a 00                	push   0x0
1003305e:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10033064:	6a 08                	push   0x8
10033066:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003306c:	6a 00                	push   0x0
1003306e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10033074:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003307a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033080:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033083:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10033089:	6a 00                	push   0x0
1003308b:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10033091:	6a 01                	push   0x1
10033093:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10033099:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003309c:	83 c4 40             	add    esp,0x40
1003309f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100330a5:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100330ab:	50                   	push   eax
100330ac:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100330b2:	68 08 e0 1a 10       	push   0x101ae008
100330b7:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100330bd:	6a 01                	push   0x1
100330bf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100330c5:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
100330cb:	83 c4 10             	add    esp,0x10
100330ce:	85 c9                	test   ecx,ecx
100330d0:	74 10                	je     0x100330e2
100330d2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100330d7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100330dd:	03 c1                	add    eax,ecx
100330df:	50                   	push   eax
100330e0:	eb 05                	jmp    0x100330e7
100330e2:	68 cc dc 1a 10       	push   0x101adccc
100330e7:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100330ed:	83 c4 04             	add    esp,0x4
100330f0:	6a 00                	push   0x0
100330f2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100330f8:	83 c4 04             	add    esp,0x4
100330fb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10033101:	80 bf f8 01 00 00 00 	cmp    BYTE PTR [edi+0x1f8],0x0
10033108:	75 46                	jne    0x10033150
1003310a:	8b 06                	mov    eax,DWORD PTR [esi]
1003310c:	8b ce                	mov    ecx,esi
1003310e:	6a 00                	push   0x0
10033110:	6a 01                	push   0x1
10033112:	6a 04                	push   0x4
10033114:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003311a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003311f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033123:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033129:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003312c:	f2 0f 58 05 30 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e30
10033133:	10 
10033134:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033138:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003313f:	00 
10033140:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10033147:	00 
10033148:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003314f:	00 
10033150:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10033153:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10033159:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10033160:	8b 8a d0 05 00 00    	mov    ecx,DWORD PTR [edx+0x5d0]
10033166:	75 76                	jne    0x100331de
10033168:	f6 c1 10             	test   cl,0x10
1003316b:	75 09                	jne    0x10033176
1003316d:	83 c9 10             	or     ecx,0x10
10033170:	89 8a d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],ecx
10033176:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003317b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003317f:	0f 2f 87 fc 01 00 00 	comiss xmm0,DWORD PTR [edi+0x1fc]
10033186:	76 64                	jbe    0x100331ec
10033188:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003318e:	6a 64                	push   0x64
10033190:	6a 00                	push   0x0
10033192:	83 ec 08             	sub    esp,0x8
10033195:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033198:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003319f:	3f 
100331a0:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
100331a7:	68 c8 8a 1a 10       	push   0x101a8ac8
100331ac:	6a 01                	push   0x1
100331ae:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100331b4:	e8 37 98 0c 00       	call   0x100fc9f0
100331b9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100331be:	83 c4 1c             	add    esp,0x1c
100331c1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100331c5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100331c8:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
100331cf:	10 
100331d0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100331d4:	f3 0f 11 87 fc 01 00 	movss  DWORD PTR [edi+0x1fc],xmm0
100331db:	00 
100331dc:	eb 0e                	jmp    0x100331ec
100331de:	f6 c1 10             	test   cl,0x10
100331e1:	74 09                	je     0x100331ec
100331e3:	83 e1 ef             	and    ecx,0xffffffef
100331e6:	89 8a d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],ecx
100331ec:	83 be 04 02 00 00 02 	cmp    DWORD PTR [esi+0x204],0x2
100331f3:	74 12                	je     0x10033207
100331f5:	83 be 00 02 00 00 02 	cmp    DWORD PTR [esi+0x200],0x2
100331fc:	0f 85 78 01 00 00    	jne    0x1003337a
10033202:	e9 8f 00 00 00       	jmp    0x10033296
10033207:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003320d:	8b 80 cc 05 00 00    	mov    eax,DWORD PTR [eax+0x5cc]
10033213:	39 05 a0 19 21 10    	cmp    DWORD PTR ds:0x102119a0,eax
10033219:	74 7b                	je     0x10033296
1003321b:	a3 a0 19 21 10       	mov    ds:0x102119a0,eax
10033220:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033226:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033229:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003322f:	6a 00                	push   0x0
10033231:	ff 35 0c 66 22 10    	push   DWORD PTR ds:0x1022660c
10033237:	6a 01                	push   0x1
10033239:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003323f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033245:	8b 88 24 06 00 00    	mov    ecx,DWORD PTR [eax+0x624]
1003324b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033250:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10033256:	51                   	push   ecx
10033257:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003325d:	ff 35 a0 19 21 10    	push   DWORD PTR ds:0x102119a0
10033263:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10033269:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003326f:	ff b0 70 1e 00 00    	push   DWORD PTR [eax+0x1e70]
10033275:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003327b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033281:	ff b0 74 1e 00 00    	push   DWORD PTR [eax+0x1e74]
10033287:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003328d:	83 c4 20             	add    esp,0x20
10033290:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10033296:	83 be 00 02 00 00 02 	cmp    DWORD PTR [esi+0x200],0x2
1003329d:	75 36                	jne    0x100332d5
1003329f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100332a5:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100332a8:	8b 80 cc 05 00 00    	mov    eax,DWORD PTR [eax+0x5cc]
100332ae:	39 81 14 01 00 00    	cmp    DWORD PTR [ecx+0x114],eax
100332b4:	74 1f                	je     0x100332d5
100332b6:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
100332bc:	8b ce                	mov    ecx,esi
100332be:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100332c1:	8b 16                	mov    edx,DWORD PTR [esi]
100332c3:	ff b0 14 01 00 00    	push   DWORD PTR [eax+0x114]
100332c9:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100332cf:	ff 92 9c 01 00 00    	call   DWORD PTR [edx+0x19c]
100332d5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100332db:	80 b9 c0 1e 00 00 01 	cmp    BYTE PTR [ecx+0x1ec0],0x1
100332e2:	0f 85 92 00 00 00    	jne    0x1003337a
100332e8:	e8 13 1b 0b 00       	call   0x100e4e00
100332ed:	84 c0                	test   al,al
100332ef:	0f 85 85 00 00 00    	jne    0x1003337a
100332f5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100332fb:	6a 02                	push   0x2
100332fd:	e8 0e d0 0a 00       	call   0x100e0310
10033302:	85 c0                	test   eax,eax
10033304:	74 74                	je     0x1003337a
10033306:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003330c:	80 b8 1c 1f 00 00 00 	cmp    BYTE PTR [eax+0x1f1c],0x0
10033313:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10033316:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1003331c:	6a 00                	push   0x0
1003331e:	ff 35 78 65 22 10    	push   DWORD PTR ds:0x10226578
10033324:	6a 01                	push   0x1
10033326:	74 12                	je     0x1003333a
10033328:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003332e:	6a 00                	push   0x0
10033330:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10033336:	6a 01                	push   0x1
10033338:	eb 10                	jmp    0x1003334a
1003333a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10033340:	6a 00                	push   0x0
10033342:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10033348:	6a 00                	push   0x0
1003334a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10033350:	83 c4 18             	add    esp,0x18
10033353:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10033359:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003335f:	ff b0 cc 05 00 00    	push   DWORD PTR [eax+0x5cc]
10033365:	e8 86 01 00 00       	call   0x100334f0
1003336a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033370:	83 c4 04             	add    esp,0x4
10033373:	c6 80 c0 1e 00 00 00 	mov    BYTE PTR [eax+0x1ec0],0x0
1003337a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003337f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033383:	0f 2f 86 00 01 00 00 	comiss xmm0,DWORD PTR [esi+0x100]
1003338a:	76 72                	jbe    0x100333fe
1003338c:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10033393:	76 49                	jbe    0x100333de
10033395:	0f 2f 86 d0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d0]
1003339c:	76 40                	jbe    0x100333de
1003339e:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
100333a5:	76 37                	jbe    0x100333de
100333a7:	f3 0f 10 86 18 01 00 	movss  xmm0,DWORD PTR [esi+0x118]
100333ae:	00 
100333af:	0f 28 4d e0          	movaps xmm1,XMMWORD PTR [ebp-0x20]
100333b3:	0f 2f c1             	comiss xmm0,xmm1
100333b6:	76 17                	jbe    0x100333cf
100333b8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100333bb:	f2 0f 5c 05 60 1e 1a 	subsd  xmm0,QWORD PTR ds:0x101a1e60
100333c2:	10 
100333c3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100333c7:	f3 0f 11 86 18 01 00 	movss  DWORD PTR [esi+0x118],xmm0
100333ce:	00 
100333cf:	0f 2f c8             	comiss xmm1,xmm0
100333d2:	76 0a                	jbe    0x100333de
100333d4:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
100333db:	00 00 00 
100333de:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100333e3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100333e7:	0f 5a c0             	cvtps2pd xmm0,xmm0
100333ea:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100333f1:	10 
100333f2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100333f6:	f3 0f 11 86 00 01 00 	movss  DWORD PTR [esi+0x100],xmm0
100333fd:	00 
100333fe:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10033405:	75 1d                	jne    0x10033424
10033407:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1003340e:	75 14                	jne    0x10033424
10033410:	c7 05 d0 19 21 10 00 	mov    DWORD PTR ds:0x102119d0,0x0
10033417:	00 00 00 
1003341a:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10033421:	00 00 00 
10033424:	f3 0f 10 86 18 01 00 	movss  xmm0,DWORD PTR [esi+0x118]
1003342b:	00 
1003342c:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10033433:	10 
10033434:	0f 2f c8             	comiss xmm1,xmm0
10033437:	77 7f                	ja     0x100334b8
10033439:	0f 2f c1             	comiss xmm0,xmm1
1003343c:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
10033443:	10 
10033444:	72 16                	jb     0x1003345c
10033446:	0f 2f c8             	comiss xmm1,xmm0
10033449:	76 11                	jbe    0x1003345c
1003344b:	f3 0f 10 05 5c b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab65c
10033452:	10 
10033453:	c7 45 f8 46 08 0f 3c 	mov    DWORD PTR [ebp-0x8],0x3c0f0846
1003345a:	eb 67                	jmp    0x100334c3
1003345c:	0f 2f c1             	comiss xmm0,xmm1
1003345f:	f3 0f 10 0d a0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ea0
10033466:	10 
10033467:	72 16                	jb     0x1003347f
10033469:	0f 2f c8             	comiss xmm1,xmm0
1003346c:	76 11                	jbe    0x1003347f
1003346e:	f3 0f 10 05 60 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab660
10033475:	10 
10033476:	c7 45 f8 70 77 d6 3c 	mov    DWORD PTR [ebp-0x8],0x3cd67770
1003347d:	eb 44                	jmp    0x100334c3
1003347f:	0f 2f c1             	comiss xmm0,xmm1
10033482:	f3 0f 10 0d b8 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1eb8
10033489:	10 
1003348a:	72 16                	jb     0x100334a2
1003348c:	0f 2f c8             	comiss xmm1,xmm0
1003348f:	76 11                	jbe    0x100334a2
10033491:	f3 0f 10 05 68 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab668
10033498:	10 
10033499:	c7 45 f8 78 62 56 3d 	mov    DWORD PTR [ebp-0x8],0x3d566278
100334a0:	eb 21                	jmp    0x100334c3
100334a2:	0f 2f c1             	comiss xmm0,xmm1
100334a5:	72 11                	jb     0x100334b8
100334a7:	f3 0f 10 05 6c b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab66c
100334ae:	10 
100334af:	c7 45 f8 f1 80 b2 3d 	mov    DWORD PTR [ebp-0x8],0x3db280f1
100334b6:	eb 0b                	jmp    0x100334c3
100334b8:	0f 28 45 e0          	movaps xmm0,XMMWORD PTR [ebp-0x20]
100334bc:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100334c3:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100334c6:	8b ce                	mov    ecx,esi
100334c8:	0f 14 c0             	unpcklps xmm0,xmm0
100334cb:	66 0f d6 86 8c 01 00 	movq   QWORD PTR [esi+0x18c],xmm0
100334d2:	00 
100334d3:	89 86 94 01 00 00    	mov    DWORD PTR [esi+0x194],eax
100334d9:	e8 82 a0 0e 00       	call   0x1011d560
100334de:	5f                   	pop    edi
100334df:	5e                   	pop    esi
100334e0:	8b e5                	mov    esp,ebp
100334e2:	5d                   	pop    ebp
100334e3:	8b e3                	mov    esp,ebx
100334e5:	5b                   	pop    ebx
100334e6:	c3                   	ret
