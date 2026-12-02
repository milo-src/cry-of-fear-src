
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a8140 <.text+0xa7140>:
100a8140:	55                   	push   ebp
100a8141:	8b ec                	mov    ebp,esp
100a8143:	56                   	push   esi
100a8144:	57                   	push   edi
100a8145:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100a8148:	8b f1                	mov    esi,ecx
100a814a:	85 ff                	test   edi,edi
100a814c:	0f 84 46 01 00 00    	je     0x100a8298
100a8152:	8b 07                	mov    eax,DWORD PTR [edi]
100a8154:	8b cf                	mov    ecx,edi
100a8156:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a815c:	85 c0                	test   eax,eax
100a815e:	0f 84 34 01 00 00    	je     0x100a8298
100a8164:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a8167:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
100a816e:	75 42                	jne    0x100a81b2
100a8170:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100a8175:	83 ec 18             	sub    esp,0x18
100a8178:	0f 5a c0             	cvtps2pd xmm0,xmm0
100a817b:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
100a8181:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100a8186:	0f 5a c0             	cvtps2pd xmm0,xmm0
100a8189:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
100a818f:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100a8194:	0f 5a c0             	cvtps2pd xmm0,xmm0
100a8197:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
100a819c:	68 70 61 1c 10       	push   0x101c6170
100a81a1:	6a 01                	push   0x1
100a81a3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100a81a9:	83 c4 20             	add    esp,0x20
100a81ac:	5f                   	pop    edi
100a81ad:	5e                   	pop    esi
100a81ae:	5d                   	pop    ebp
100a81af:	c2 10 00             	ret    0x10
100a81b2:	ff 77 04             	push   DWORD PTR [edi+0x4]
100a81b5:	e8 26 a4 f6 ff       	call   0x100125e0
100a81ba:	8b f8                	mov    edi,eax
100a81bc:	83 c4 04             	add    esp,0x4
100a81bf:	85 ff                	test   edi,edi
100a81c1:	0f 84 d1 00 00 00    	je     0x100a8298
100a81c7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a81ca:	ba a0 61 1c 10       	mov    edx,0x101c61a0
100a81cf:	53                   	push   ebx
100a81d0:	8b 1d 88 31 22 10    	mov    ebx,DWORD PTR ds:0x10223188
100a81d6:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
100a81dc:	03 8b 98 00 00 00    	add    ecx,DWORD PTR [ebx+0x98]
100a81e2:	8a 01                	mov    al,BYTE PTR [ecx]
100a81e4:	3a 02                	cmp    al,BYTE PTR [edx]
100a81e6:	75 1a                	jne    0x100a8202
100a81e8:	84 c0                	test   al,al
100a81ea:	74 12                	je     0x100a81fe
100a81ec:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a81ef:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a81f2:	75 0e                	jne    0x100a8202
100a81f4:	83 c1 02             	add    ecx,0x2
100a81f7:	83 c2 02             	add    edx,0x2
100a81fa:	84 c0                	test   al,al
100a81fc:	75 e4                	jne    0x100a81e2
100a81fe:	33 c0                	xor    eax,eax
100a8200:	eb 05                	jmp    0x100a8207
100a8202:	1b c0                	sbb    eax,eax
100a8204:	83 c8 01             	or     eax,0x1
100a8207:	85 c0                	test   eax,eax
100a8209:	75 27                	jne    0x100a8232
100a820b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a820e:	c7 40 20 00 00 00 00 	mov    DWORD PTR [eax+0x20],0x0
100a8215:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a8218:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
100a821f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a8222:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x3f800000
100a8229:	00 80 3f 
100a822c:	8b 1d 88 31 22 10    	mov    ebx,DWORD PTR ds:0x10223188
100a8232:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a8238:	85 c9                	test   ecx,ecx
100a823a:	75 62                	jne    0x100a829e
100a823c:	39 8e e0 00 00 00    	cmp    DWORD PTR [esi+0xe0],ecx
100a8242:	75 74                	jne    0x100a82b8
100a8244:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a8247:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a824d:	6a 00                	push   0x0
100a824f:	ff 35 c4 65 22 10    	push   DWORD PTR ds:0x102265c4
100a8255:	6a 01                	push   0x1
100a8257:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a825d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a8260:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100a8266:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a826b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a8271:	51                   	push   ecx
100a8272:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a8278:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a827b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a8281:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a8287:	50                   	push   eax
100a8288:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a828e:	83 c4 1c             	add    esp,0x1c
100a8291:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a8297:	5b                   	pop    ebx
100a8298:	5f                   	pop    edi
100a8299:	5e                   	pop    esi
100a829a:	5d                   	pop    ebp
100a829b:	c2 10 00             	ret    0x10
100a829e:	8b 83 98 00 00 00    	mov    eax,DWORD PTR [ebx+0x98]
100a82a4:	03 c1                	add    eax,ecx
100a82a6:	8b cf                	mov    ecx,edi
100a82a8:	50                   	push   eax
100a82a9:	e8 d2 a0 03 00       	call   0x100e2380
100a82ae:	85 c0                	test   eax,eax
100a82b0:	74 2a                	je     0x100a82dc
100a82b2:	8b 1d 88 31 22 10    	mov    ebx,DWORD PTR ds:0x10223188
100a82b8:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a82be:	85 c9                	test   ecx,ecx
100a82c0:	74 82                	je     0x100a8244
100a82c2:	8b 83 98 00 00 00    	mov    eax,DWORD PTR [ebx+0x98]
100a82c8:	03 c1                	add    eax,ecx
100a82ca:	8b cf                	mov    ecx,edi
100a82cc:	6a 00                	push   0x0
100a82ce:	50                   	push   eax
100a82cf:	e8 6c 9f 03 00       	call   0x100e2240
100a82d4:	85 c0                	test   eax,eax
100a82d6:	0f 85 68 ff ff ff    	jne    0x100a8244
100a82dc:	8b 8e e4 00 00 00    	mov    ecx,DWORD PTR [esi+0xe4]
100a82e2:	85 c9                	test   ecx,ecx
100a82e4:	74 b1                	je     0x100a8297
100a82e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a82eb:	6a 00                	push   0x0
100a82ed:	6a 05                	push   0x5
100a82ef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a82f5:	03 c1                	add    eax,ecx
100a82f7:	50                   	push   eax
100a82f8:	57                   	push   edi
100a82f9:	e8 12 15 07 00       	call   0x10119810
100a82fe:	83 c4 10             	add    esp,0x10
100a8301:	5b                   	pop    ebx
100a8302:	5f                   	pop    edi
100a8303:	5e                   	pop    esi
100a8304:	5d                   	pop    ebp
100a8305:	c2 10 00             	ret    0x10
