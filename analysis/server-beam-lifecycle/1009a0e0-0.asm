
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009a0e0 <.text+0x990e0>:
1009a0e0:	55                   	push   ebp
1009a0e1:	8b ec                	mov    ebp,esp
1009a0e3:	83 ec 0c             	sub    esp,0xc
1009a0e6:	56                   	push   esi
1009a0e7:	57                   	push   edi
1009a0e8:	8b f9                	mov    edi,ecx
1009a0ea:	e8 21 aa ff ff       	call   0x10094b10
1009a0ef:	8b cf                	mov    ecx,edi
1009a0f1:	8b f0                	mov    esi,eax
1009a0f3:	e8 c8 a9 ff ff       	call   0x10094ac0
1009a0f8:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1009a0fc:	8b d0                	mov    edx,eax
1009a0fe:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009a101:	f3 0f 5d 02          	minss  xmm0,DWORD PTR [edx]
1009a105:	f3 0f 11 81 dc 00 00 	movss  DWORD PTR [ecx+0xdc],xmm0
1009a10c:	00 
1009a10d:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1009a112:	f3 0f 5d 42 04       	minss  xmm0,DWORD PTR [edx+0x4]
1009a117:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a11a:	f3 0f 11 80 e0 00 00 	movss  DWORD PTR [eax+0xe0],xmm0
1009a121:	00 
1009a122:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1009a127:	f3 0f 5d 42 08       	minss  xmm0,DWORD PTR [edx+0x8]
1009a12c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a12f:	f3 0f 11 80 e4 00 00 	movss  DWORD PTR [eax+0xe4],xmm0
1009a136:	00 
1009a137:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1009a13b:	f3 0f 5f 02          	maxss  xmm0,DWORD PTR [edx]
1009a13f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a142:	f3 0f 11 80 e8 00 00 	movss  DWORD PTR [eax+0xe8],xmm0
1009a149:	00 
1009a14a:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1009a14f:	f3 0f 5f 42 04       	maxss  xmm0,DWORD PTR [edx+0x4]
1009a154:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a157:	f3 0f 11 80 ec 00 00 	movss  DWORD PTR [eax+0xec],xmm0
1009a15e:	00 
1009a15f:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
1009a164:	f3 0f 5f 42 08       	maxss  xmm0,DWORD PTR [edx+0x8]
1009a169:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a16c:	f3 0f 11 80 f0 00 00 	movss  DWORD PTR [eax+0xf0],xmm0
1009a173:	00 
1009a174:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009a177:	f3 0f 10 91 dc 00 00 	movss  xmm2,DWORD PTR [ecx+0xdc]
1009a17e:	00 
1009a17f:	f3 0f 5c 51 08       	subss  xmm2,DWORD PTR [ecx+0x8]
1009a184:	f3 0f 10 89 e0 00 00 	movss  xmm1,DWORD PTR [ecx+0xe0]
1009a18b:	00 
1009a18c:	f3 0f 5c 49 0c       	subss  xmm1,DWORD PTR [ecx+0xc]
1009a191:	f3 0f 10 81 e4 00 00 	movss  xmm0,DWORD PTR [ecx+0xe4]
1009a198:	00 
1009a199:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
1009a19e:	0f 14 d1             	unpcklps xmm2,xmm1
1009a1a1:	66 0f d6 91 dc 00 00 	movq   QWORD PTR [ecx+0xdc],xmm2
1009a1a8:	00 
1009a1a9:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1009a1ae:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1009a1b1:	89 81 e4 00 00 00    	mov    DWORD PTR [ecx+0xe4],eax
1009a1b7:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009a1ba:	f3 0f 10 91 e8 00 00 	movss  xmm2,DWORD PTR [ecx+0xe8]
1009a1c1:	00 
1009a1c2:	f3 0f 10 89 ec 00 00 	movss  xmm1,DWORD PTR [ecx+0xec]
1009a1c9:	00 
1009a1ca:	f3 0f 10 81 f0 00 00 	movss  xmm0,DWORD PTR [ecx+0xf0]
1009a1d1:	00 
1009a1d2:	f3 0f 5c 51 08       	subss  xmm2,DWORD PTR [ecx+0x8]
1009a1d7:	f3 0f 5c 49 0c       	subss  xmm1,DWORD PTR [ecx+0xc]
1009a1dc:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
1009a1e1:	0f 14 d1             	unpcklps xmm2,xmm1
1009a1e4:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1009a1e9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1009a1ec:	66 0f d6 91 e8 00 00 	movq   QWORD PTR [ecx+0xe8],xmm2
1009a1f3:	00 
1009a1f4:	89 81 f0 00 00 00    	mov    DWORD PTR [ecx+0xf0],eax
1009a1fa:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009a1fd:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
1009a203:	50                   	push   eax
1009a204:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
1009a20a:	50                   	push   eax
1009a20b:	51                   	push   ecx
1009a20c:	e8 1f fe 07 00       	call   0x1011a030
1009a211:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009a214:	83 c0 08             	add    eax,0x8
1009a217:	50                   	push   eax
1009a218:	57                   	push   edi
1009a219:	e8 c2 fd 07 00       	call   0x10119fe0
1009a21e:	83 c4 14             	add    esp,0x14
1009a221:	5f                   	pop    edi
1009a222:	5e                   	pop    esi
1009a223:	8b e5                	mov    esp,ebp
1009a225:	5d                   	pop    ebp
1009a226:	c3                   	ret
