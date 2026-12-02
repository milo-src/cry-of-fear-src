
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038fc0 <.text+0x37fc0>:
10038fc0:	55                   	push   ebp
10038fc1:	8b ec                	mov    ebp,esp
10038fc3:	56                   	push   esi
10038fc4:	8b f1                	mov    esi,ecx
10038fc6:	57                   	push   edi
10038fc7:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10038fca:	89 be e8 00 00 00    	mov    DWORD PTR [esi+0xe8],edi
10038fd0:	85 ff                	test   edi,edi
10038fd2:	74 24                	je     0x10038ff8
10038fd4:	8b 87 2c 25 00 00    	mov    eax,DWORD PTR [edi+0x252c]
10038fda:	85 c0                	test   eax,eax
10038fdc:	74 1a                	je     0x10038ff8
10038fde:	83 b8 68 01 00 00 0f 	cmp    DWORD PTR [eax+0x168],0xf
10038fe5:	74 11                	je     0x10038ff8
10038fe7:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10038fee:	74 08                	je     0x10038ff8
10038ff0:	6a 00                	push   0x0
10038ff2:	57                   	push   edi
10038ff3:	e8 48 ff ff ff       	call   0x10038f40
10038ff8:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10038ffe:	85 c9                	test   ecx,ecx
10039000:	0f 8e 79 01 00 00    	jle    0x1003917f
10039006:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003900b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003900f:	0f 2f 86 1c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x11c]
10039016:	0f 86 63 01 00 00    	jbe    0x1003917f
1003901c:	49                   	dec    ecx
1003901d:	83 f9 0a             	cmp    ecx,0xa
10039020:	0f 87 4f 01 00 00    	ja     0x10039175
10039026:	ff 24 8d 7c 93 03 10 	jmp    DWORD PTR [ecx*4+0x1003937c]
1003902d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039033:	e8 b8 ea 0a 00       	call   0x100e7af0
10039038:	e9 38 01 00 00       	jmp    0x10039175
1003903d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039043:	e8 88 f7 0a 00       	call   0x100e87d0
10039048:	e9 28 01 00 00       	jmp    0x10039175
1003904d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039053:	e8 58 f0 0a 00       	call   0x100e80b0
10039058:	e9 18 01 00 00       	jmp    0x10039175
1003905d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039063:	e8 d8 f3 0a 00       	call   0x100e8440
10039068:	e9 08 01 00 00       	jmp    0x10039175
1003906d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039073:	e8 48 e7 0a 00       	call   0x100e77c0
10039078:	e9 f8 00 00 00       	jmp    0x10039175
1003907d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039083:	e8 b8 e0 0a 00       	call   0x100e7140
10039088:	e9 e8 00 00 00       	jmp    0x10039175
1003908d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039093:	e8 f8 e3 0a 00       	call   0x100e7490
10039098:	e9 d8 00 00 00       	jmp    0x10039175
1003909d:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390a3:	83 b8 14 1f 00 00 00 	cmp    DWORD PTR [eax+0x1f14],0x0
100390aa:	75 34                	jne    0x100390e0
100390ac:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390b2:	f6 c1 01             	test   cl,0x1
100390b5:	75 0f                	jne    0x100390c6
100390b7:	83 c9 01             	or     ecx,0x1
100390ba:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
100390c0:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390c6:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390cc:	f6 c1 02             	test   cl,0x2
100390cf:	74 0f                	je     0x100390e0
100390d1:	83 e1 fd             	and    ecx,0xfffffffd
100390d4:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
100390da:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390e0:	c7 80 98 1e 00 00 01 	mov    DWORD PTR [eax+0x1e98],0x1
100390e7:	00 00 00 
100390ea:	e9 86 00 00 00       	jmp    0x10039175
100390ef:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390f5:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390fb:	f6 c1 01             	test   cl,0x1
100390fe:	74 0f                	je     0x1003910f
10039100:	83 e1 fe             	and    ecx,0xfffffffe
10039103:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
10039109:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
1003910f:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
10039115:	f6 c1 02             	test   cl,0x2
10039118:	74 0f                	je     0x10039129
1003911a:	83 e1 fd             	and    ecx,0xfffffffd
1003911d:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
10039123:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10039129:	c7 80 98 1e 00 00 00 	mov    DWORD PTR [eax+0x1e98],0x0
10039130:	00 00 00 
10039133:	eb 40                	jmp    0x10039175
10039135:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
1003913b:	e8 50 dd 0a 00       	call   0x100e6e90
10039140:	eb 33                	jmp    0x10039175
10039142:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10039148:	85 c0                	test   eax,eax
1003914a:	74 29                	je     0x10039175
1003914c:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
10039152:	85 c0                	test   eax,eax
10039154:	74 1f                	je     0x10039175
10039156:	83 b8 68 01 00 00 0f 	cmp    DWORD PTR [eax+0x168],0xf
1003915d:	75 16                	jne    0x10039175
1003915f:	ff 70 04             	push   DWORD PTR [eax+0x4]
10039162:	e8 19 60 ff ff       	call   0x1002f180
10039167:	83 c4 04             	add    esp,0x4
1003916a:	85 c0                	test   eax,eax
1003916c:	74 07                	je     0x10039175
1003916e:	8b c8                	mov    ecx,eax
10039170:	e8 ab d4 ff ff       	call   0x10036620
10039175:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
1003917c:	00 00 00 
1003917f:	80 be 0c 01 00 00 00 	cmp    BYTE PTR [esi+0x10c],0x0
10039186:	0f 84 b4 00 00 00    	je     0x10039240
1003918c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003918f:	f6 80 84 01 00 00 01 	test   BYTE PTR [eax+0x184],0x1
10039196:	74 1f                	je     0x100391b7
10039198:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1003919f:	75 16                	jne    0x100391b7
100391a1:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
100391a7:	8b 01                	mov    eax,DWORD PTR [ecx]
100391a9:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
100391af:	85 c0                	test   eax,eax
100391b1:	0f 85 89 00 00 00    	jne    0x10039240
100391b7:	8b 8e 04 01 00 00    	mov    ecx,DWORD PTR [esi+0x104]
100391bd:	c6 86 0c 01 00 00 00 	mov    BYTE PTR [esi+0x10c],0x0
100391c4:	85 c9                	test   ecx,ecx
100391c6:	74 37                	je     0x100391ff
100391c8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100391cd:	6a 64                	push   0x64
100391cf:	6a 20                	push   0x20
100391d1:	83 ec 08             	sub    esp,0x8
100391d4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100391da:	03 c1                	add    eax,ecx
100391dc:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100391e3:	00 
100391e4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100391eb:	50                   	push   eax
100391ec:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100391ef:	6a 00                	push   0x0
100391f1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100391f7:	e8 f4 37 0c 00       	call   0x100fc9f0
100391fc:	83 c4 1c             	add    esp,0x1c
100391ff:	8b 8e 08 01 00 00    	mov    ecx,DWORD PTR [esi+0x108]
10039205:	85 c9                	test   ecx,ecx
10039207:	74 37                	je     0x10039240
10039209:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003920e:	6a 64                	push   0x64
10039210:	6a 00                	push   0x0
10039212:	83 ec 08             	sub    esp,0x8
10039215:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003921b:	03 c1                	add    eax,ecx
1003921d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10039224:	3f 
10039225:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003922c:	50                   	push   eax
1003922d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10039230:	6a 00                	push   0x0
10039232:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10039238:	e8 b3 37 0c 00       	call   0x100fc9f0
1003923d:	83 c4 1c             	add    esp,0x1c
10039240:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10039247:	0f 85 26 01 00 00    	jne    0x10039373
1003924d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039252:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10039256:	0f 2f 86 f0 00 00 00 	comiss xmm0,DWORD PTR [esi+0xf0]
1003925d:	0f 86 10 01 00 00    	jbe    0x10039373
10039263:	0f 2f 86 fc 00 00 00 	comiss xmm0,DWORD PTR [esi+0xfc]
1003926a:	0f 86 03 01 00 00    	jbe    0x10039373
10039270:	0f 2f 86 00 01 00 00 	comiss xmm0,DWORD PTR [esi+0x100]
10039277:	0f 86 f6 00 00 00    	jbe    0x10039373
1003927d:	8b 86 e4 00 00 00    	mov    eax,DWORD PTR [esi+0xe4]
10039283:	48                   	dec    eax
10039284:	83 f8 12             	cmp    eax,0x12
10039287:	0f 87 e6 00 00 00    	ja     0x10039373
1003928d:	0f b6 80 bc 93 03 10 	movzx  eax,BYTE PTR [eax+0x100393bc]
10039294:	ff 24 85 a8 93 03 10 	jmp    DWORD PTR [eax*4+0x100393a8]
1003929b:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100392a1:	83 b8 98 1e 00 00 00 	cmp    DWORD PTR [eax+0x1e98],0x0
100392a8:	75 2d                	jne    0x100392d7
100392aa:	ff b6 2c 01 00 00    	push   DWORD PTR [esi+0x12c]
100392b0:	8b ce                	mov    ecx,esi
100392b2:	57                   	push   edi
100392b3:	e8 58 fc ff ff       	call   0x10038f10
100392b8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100392bd:	f3 0f 10 86 20 01 00 	movss  xmm0,DWORD PTR [esi+0x120]
100392c4:	00 
100392c5:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100392c9:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100392cf:	f3 0f 11 86 f0 00 00 	movss  DWORD PTR [esi+0xf0],xmm0
100392d6:	00 
100392d7:	83 b8 98 1e 00 00 01 	cmp    DWORD PTR [eax+0x1e98],0x1
100392de:	0f 85 8f 00 00 00    	jne    0x10039373
100392e4:	ff b6 30 01 00 00    	push   DWORD PTR [esi+0x130]
100392ea:	8b ce                	mov    ecx,esi
100392ec:	57                   	push   edi
100392ed:	e8 1e fc ff ff       	call   0x10038f10
100392f2:	f3 0f 10 86 24 01 00 	movss  xmm0,DWORD PTR [esi+0x124]
100392f9:	00 
100392fa:	eb 66                	jmp    0x10039362
100392fc:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10039302:	8b ce                	mov    ecx,esi
10039304:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
1003930b:	74 04                	je     0x10039311
1003930d:	6a 00                	push   0x0
1003930f:	eb 43                	jmp    0x10039354
10039311:	6a 01                	push   0x1
10039313:	57                   	push   edi
10039314:	e8 f7 fb ff ff       	call   0x10038f10
10039319:	f3 0f 10 86 24 01 00 	movss  xmm0,DWORD PTR [esi+0x124]
10039320:	00 
10039321:	eb 3f                	jmp    0x10039362
10039323:	6a 00                	push   0x0
10039325:	57                   	push   edi
10039326:	8b ce                	mov    ecx,esi
10039328:	e8 e3 fb ff ff       	call   0x10038f10
1003932d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039332:	5f                   	pop    edi
10039333:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10039337:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003933e:	10 
1003933f:	f3 0f 11 86 f0 00 00 	movss  DWORD PTR [esi+0xf0],xmm0
10039346:	00 
10039347:	5e                   	pop    esi
10039348:	5d                   	pop    ebp
10039349:	c2 04 00             	ret    0x4
1003934c:	ff b6 2c 01 00 00    	push   DWORD PTR [esi+0x12c]
10039352:	8b ce                	mov    ecx,esi
10039354:	57                   	push   edi
10039355:	e8 b6 fb ff ff       	call   0x10038f10
1003935a:	f3 0f 10 86 20 01 00 	movss  xmm0,DWORD PTR [esi+0x120]
10039361:	00 
10039362:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039367:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003936b:	f3 0f 11 86 f0 00 00 	movss  DWORD PTR [esi+0xf0],xmm0
10039372:	00 
10039373:	5f                   	pop    edi
10039374:	5e                   	pop    esi
10039375:	5d                   	pop    ebp
10039376:	c2 04 00             	ret    0x4
