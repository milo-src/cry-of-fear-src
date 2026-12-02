
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100951c0 <.text+0x941c0>:
100951c0:	55                   	push   ebp
100951c1:	8b ec                	mov    ebp,esp
100951c3:	53                   	push   ebx
100951c4:	56                   	push   esi
100951c5:	57                   	push   edi
100951c6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100951c9:	8b d9                	mov    ebx,ecx
100951cb:	be 68 18 1c 10       	mov    esi,0x101c1868
100951d0:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100951d3:	8b c2                	mov    eax,edx
100951d5:	8a 08                	mov    cl,BYTE PTR [eax]
100951d7:	3a 0e                	cmp    cl,BYTE PTR [esi]
100951d9:	75 1a                	jne    0x100951f5
100951db:	84 c9                	test   cl,cl
100951dd:	74 12                	je     0x100951f1
100951df:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100951e2:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
100951e5:	75 0e                	jne    0x100951f5
100951e7:	83 c0 02             	add    eax,0x2
100951ea:	83 c6 02             	add    esi,0x2
100951ed:	84 c9                	test   cl,cl
100951ef:	75 e4                	jne    0x100951d5
100951f1:	33 c0                	xor    eax,eax
100951f3:	eb 05                	jmp    0x100951fa
100951f5:	1b c0                	sbb    eax,eax
100951f7:	83 c8 01             	or     eax,0x1
100951fa:	85 c0                	test   eax,eax
100951fc:	75 43                	jne    0x10095241
100951fe:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095201:	e8 58 63 0d 00       	call   0x1016b55e
10095206:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10095209:	83 c4 04             	add    esp,0x4
1009520c:	83 e8 01             	sub    eax,0x1
1009520f:	74 18                	je     0x10095229
10095211:	c7 81 88 01 00 00 f7 	mov    DWORD PTR [ecx+0x188],0xf7
10095218:	00 00 00 
1009521b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095222:	5f                   	pop    edi
10095223:	5e                   	pop    esi
10095224:	5b                   	pop    ebx
10095225:	5d                   	pop    ebp
10095226:	c2 04 00             	ret    0x4
10095229:	c7 81 88 01 00 00 c3 	mov    DWORD PTR [ecx+0x188],0xc3
10095230:	00 00 00 
10095233:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1009523a:	5f                   	pop    edi
1009523b:	5e                   	pop    esi
1009523c:	5b                   	pop    ebx
1009523d:	5d                   	pop    ebp
1009523e:	c2 04 00             	ret    0x4
10095241:	b8 70 18 1c 10       	mov    eax,0x101c1870
10095246:	8a 0a                	mov    cl,BYTE PTR [edx]
10095248:	3a 08                	cmp    cl,BYTE PTR [eax]
1009524a:	75 1a                	jne    0x10095266
1009524c:	84 c9                	test   cl,cl
1009524e:	74 12                	je     0x10095262
10095250:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
10095253:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10095256:	75 0e                	jne    0x10095266
10095258:	83 c2 02             	add    edx,0x2
1009525b:	83 c0 02             	add    eax,0x2
1009525e:	84 c9                	test   cl,cl
10095260:	75 e4                	jne    0x10095246
10095262:	33 c0                	xor    eax,eax
10095264:	eb 05                	jmp    0x1009526b
10095266:	1b c0                	sbb    eax,eax
10095268:	83 c8 01             	or     eax,0x1
1009526b:	85 c0                	test   eax,eax
1009526d:	75 2c                	jne    0x1009529b
1009526f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095272:	e8 75 a3 0d 00       	call   0x1016f5ec
10095277:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1009527a:	83 c4 04             	add    esp,0x4
1009527d:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10095280:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10095285:	f3 0f 11 80 e4 01 00 	movss  DWORD PTR [eax+0x1e4],xmm0
1009528c:	00 
1009528d:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095294:	5f                   	pop    edi
10095295:	5e                   	pop    esi
10095296:	5b                   	pop    ebx
10095297:	5d                   	pop    ebp
10095298:	c2 04 00             	ret    0x4
1009529b:	57                   	push   edi
1009529c:	8b cb                	mov    ecx,ebx
1009529e:	e8 fd 88 f7 ff       	call   0x1000dba0
100952a3:	5f                   	pop    edi
100952a4:	5e                   	pop    esi
100952a5:	5b                   	pop    ebx
100952a6:	5d                   	pop    ebp
100952a7:	c2 04 00             	ret    0x4
