
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011d260 <.text+0x11c260>:
1011d260:	55                   	push   ebp
1011d261:	8b ec                	mov    ebp,esp
1011d263:	51                   	push   ecx
1011d264:	53                   	push   ebx
1011d265:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1011d268:	56                   	push   esi
1011d269:	57                   	push   edi
1011d26a:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1011d26d:	8d b9 fc 00 00 00    	lea    edi,[ecx+0xfc]
1011d273:	be 01 00 00 00       	mov    esi,0x1
1011d278:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1011d27f:	00 
1011d280:	8b 17                	mov    edx,DWORD PTR [edi]
1011d282:	85 d2                	test   edx,edx
1011d284:	0f 84 89 00 00 00    	je     0x1011d313
1011d28a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011d28f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011d295:	03 c2                	add    eax,edx
1011d297:	50                   	push   eax
1011d298:	53                   	push   ebx
1011d299:	e8 1d ea 05 00       	call   0x1017bcbb
1011d29e:	83 c4 08             	add    esp,0x8
1011d2a1:	85 c0                	test   eax,eax
1011d2a3:	74 24                	je     0x1011d2c9
1011d2a5:	46                   	inc    esi
1011d2a6:	83 c7 04             	add    edi,0x4
1011d2a9:	83 fe 20             	cmp    esi,0x20
1011d2ac:	7c d2                	jl     0x1011d280
1011d2ae:	68 28 67 1e 10       	push   0x101e6728
1011d2b3:	6a 01                	push   0x1
1011d2b5:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011d2bb:	83 c4 08             	add    esp,0x8
1011d2be:	8b c6                	mov    eax,esi
1011d2c0:	5f                   	pop    edi
1011d2c1:	5e                   	pop    esi
1011d2c2:	5b                   	pop    ebx
1011d2c3:	8b e5                	mov    esp,ebp
1011d2c5:	5d                   	pop    ebp
1011d2c6:	c2 10 00             	ret    0x10
1011d2c9:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1011d2cc:	85 c0                	test   eax,eax
1011d2ce:	74 02                	je     0x1011d2d2
1011d2d0:	89 30                	mov    DWORD PTR [eax],esi
1011d2d2:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011d2d5:	8b bc b1 78 01 00 00 	mov    edi,DWORD PTR [ecx+esi*4+0x178]
1011d2dc:	8d 14 b1             	lea    edx,[ecx+esi*4]
1011d2df:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1011d2e2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1011d2e5:	2b cf                	sub    ecx,edi
1011d2e7:	3b c1                	cmp    eax,ecx
1011d2e9:	0f 4c c8             	cmovl  ecx,eax
1011d2ec:	85 c0                	test   eax,eax
1011d2ee:	74 10                	je     0x1011d300
1011d2f0:	85 c9                	test   ecx,ecx
1011d2f2:	7f 0c                	jg     0x1011d300
1011d2f4:	5f                   	pop    edi
1011d2f5:	5e                   	pop    esi
1011d2f6:	83 c8 ff             	or     eax,0xffffffff
1011d2f9:	5b                   	pop    ebx
1011d2fa:	8b e5                	mov    esp,ebp
1011d2fc:	5d                   	pop    ebp
1011d2fd:	c2 10 00             	ret    0x10
1011d300:	03 cf                	add    ecx,edi
1011d302:	8b c6                	mov    eax,esi
1011d304:	5f                   	pop    edi
1011d305:	5e                   	pop    esi
1011d306:	89 8a 78 01 00 00    	mov    DWORD PTR [edx+0x178],ecx
1011d30c:	5b                   	pop    ebx
1011d30d:	8b e5                	mov    esp,ebp
1011d30f:	5d                   	pop    ebp
1011d310:	c2 10 00             	ret    0x10
1011d313:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1011d316:	85 c0                	test   eax,eax
1011d318:	74 02                	je     0x1011d31c
1011d31a:	89 30                	mov    DWORD PTR [eax],esi
1011d31c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011d321:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011d324:	5f                   	pop    edi
1011d325:	2b 98 98 00 00 00    	sub    ebx,DWORD PTR [eax+0x98]
1011d32b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1011d32e:	89 84 b1 78 01 00 00 	mov    DWORD PTR [ecx+esi*4+0x178],eax
1011d335:	8b c6                	mov    eax,esi
1011d337:	89 9c b1 f8 00 00 00 	mov    DWORD PTR [ecx+esi*4+0xf8],ebx
1011d33e:	5e                   	pop    esi
1011d33f:	5b                   	pop    ebx
1011d340:	8b e5                	mov    esp,ebp
1011d342:	5d                   	pop    ebp
1011d343:	c2 10 00             	ret    0x10
