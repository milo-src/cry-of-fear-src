
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100cf190 <.text+0xce190>:
100cf190:	55                   	push   ebp
100cf191:	8b ec                	mov    ebp,esp
100cf193:	83 ec 0c             	sub    esp,0xc
100cf196:	56                   	push   esi
100cf197:	8b f1                	mov    esi,ecx
100cf199:	83 3e 00             	cmp    DWORD PTR [esi],0x0
100cf19c:	0f 84 4a 01 00 00    	je     0x100cf2ec
100cf1a2:	83 7e 04 00          	cmp    DWORD PTR [esi+0x4],0x0
100cf1a6:	0f 84 40 01 00 00    	je     0x100cf2ec
100cf1ac:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100cf1af:	85 c0                	test   eax,eax
100cf1b1:	79 18                	jns    0x100cf1cb
100cf1b3:	50                   	push   eax
100cf1b4:	68 28 68 1d 10       	push   0x101d6828
100cf1b9:	6a 02                	push   0x2
100cf1bb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100cf1c1:	83 c4 0c             	add    esp,0xc
100cf1c4:	5e                   	pop    esi
100cf1c5:	8b e5                	mov    esp,ebp
100cf1c7:	5d                   	pop    ebp
100cf1c8:	c2 04 00             	ret    0x4
100cf1cb:	53                   	push   ebx
100cf1cc:	57                   	push   edi
100cf1cd:	8b 7e 0c             	mov    edi,DWORD PTR [esi+0xc]
100cf1d0:	6b d8 58             	imul   ebx,eax,0x58
100cf1d3:	6a 14                	push   0x14
100cf1d5:	68 ff 00 00 00       	push   0xff
100cf1da:	68 34 2f 22 10       	push   0x10222f34
100cf1df:	03 fb                	add    edi,ebx
100cf1e1:	57                   	push   edi
100cf1e2:	e8 39 a4 04 00       	call   0x10119620
100cf1e7:	8b 47 20             	mov    eax,DWORD PTR [edi+0x20]
100cf1ea:	83 c4 10             	add    esp,0x10
100cf1ed:	85 c0                	test   eax,eax
100cf1ef:	7f 13                	jg     0x100cf204
100cf1f1:	68 4c 68 1d 10       	push   0x101d684c
100cf1f6:	6a 02                	push   0x2
100cf1f8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100cf1fe:	8b 47 20             	mov    eax,DWORD PTR [edi+0x20]
100cf201:	83 c4 08             	add    esp,0x8
100cf204:	33 c9                	xor    ecx,ecx
100cf206:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100cf209:	85 c0                	test   eax,eax
100cf20b:	0f 8e d2 00 00 00    	jle    0x100cf2e3
100cf211:	8b 56 0c             	mov    edx,DWORD PTR [esi+0xc]
100cf214:	6a 00                	push   0x0
100cf216:	6a 00                	push   0x0
100cf218:	6a 17                	push   0x17
100cf21a:	8b 44 1a 24          	mov    eax,DWORD PTR [edx+ebx*1+0x24]
100cf21e:	03 c1                	add    eax,ecx
100cf220:	6a 00                	push   0x0
100cf222:	8d 0c 40             	lea    ecx,[eax+eax*2]
100cf225:	8b 46 10             	mov    eax,DWORD PTR [esi+0x10]
100cf228:	6b 44 c8 04 58       	imul   eax,DWORD PTR [eax+ecx*8+0x4],0x58
100cf22d:	f3 0f 7e 04 10       	movq   xmm0,QWORD PTR [eax+edx*1]
100cf232:	8b 44 10 08          	mov    eax,DWORD PTR [eax+edx*1+0x8]
100cf236:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
100cf23b:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100cf23e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100cf244:	6a 66                	push   0x66
100cf246:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100cf24c:	8b 46 0c             	mov    eax,DWORD PTR [esi+0xc]
100cf24f:	83 c4 10             	add    esp,0x10
100cf252:	f3 0f 10 04 18       	movss  xmm0,DWORD PTR [eax+ebx*1]
100cf257:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf25c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf262:	8b 46 0c             	mov    eax,DWORD PTR [esi+0xc]
100cf265:	f3 0f 10 44 18 04    	movss  xmm0,DWORD PTR [eax+ebx*1+0x4]
100cf26b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf270:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf276:	8b 46 0c             	mov    eax,DWORD PTR [esi+0xc]
100cf279:	f3 0f 10 44 18 08    	movss  xmm0,DWORD PTR [eax+ebx*1+0x8]
100cf27f:	f3 0f 58 05 d8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ed8
100cf286:	10 
100cf287:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf28c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf292:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100cf297:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf29c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf2a2:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100cf2a7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf2ac:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf2b2:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100cf2b7:	f3 0f 58 05 d8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ed8
100cf2be:	10 
100cf2bf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100cf2c4:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100cf2ca:	83 c4 04             	add    esp,0x4
100cf2cd:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100cf2d3:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100cf2d6:	41                   	inc    ecx
100cf2d7:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
100cf2da:	3b 4f 20             	cmp    ecx,DWORD PTR [edi+0x20]
100cf2dd:	0f 8c 2e ff ff ff    	jl     0x100cf211
100cf2e3:	5f                   	pop    edi
100cf2e4:	5b                   	pop    ebx
100cf2e5:	5e                   	pop    esi
100cf2e6:	8b e5                	mov    esp,ebp
100cf2e8:	5d                   	pop    ebp
100cf2e9:	c2 04 00             	ret    0x4
100cf2ec:	68 90 67 1d 10       	push   0x101d6790
100cf2f1:	6a 02                	push   0x2
100cf2f3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100cf2f9:	83 c4 08             	add    esp,0x8
100cf2fc:	5e                   	pop    esi
100cf2fd:	8b e5                	mov    esp,ebp
100cf2ff:	5d                   	pop    ebp
100cf300:	c2 04 00             	ret    0x4
