
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e250 <.text+0x4d250>:
1004e250:	55                   	push   ebp
1004e251:	8b ec                	mov    ebp,esp
1004e253:	83 ec 0c             	sub    esp,0xc
1004e256:	56                   	push   esi
1004e257:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1004e25a:	57                   	push   edi
1004e25b:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1004e262:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1004e269:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1004e26c:	57                   	push   edi
1004e26d:	c7 45 fc 00 00 e0 41 	mov    DWORD PTR [ebp-0x4],0x41e00000
1004e274:	e8 f7 00 00 00       	call   0x1004e370
1004e279:	83 c4 04             	add    esp,0x4
1004e27c:	85 c0                	test   eax,eax
1004e27e:	74 43                	je     0x1004e2c3
1004e280:	57                   	push   edi
1004e281:	e8 8a 00 00 00       	call   0x1004e310
1004e286:	83 c4 04             	add    esp,0x4
1004e289:	85 c0                	test   eax,eax
1004e28b:	74 71                	je     0x1004e2fe
1004e28d:	a1 b8 93 55 10       	mov    eax,ds:0x105593b8
1004e292:	83 f8 04             	cmp    eax,0x4
1004e295:	74 67                	je     0x1004e2fe
1004e297:	85 c0                	test   eax,eax
1004e299:	74 17                	je     0x1004e2b2
1004e29b:	a1 98 e9 18 10       	mov    eax,ds:0x1018e998
1004e2a0:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1004e2a5:	0f 2e 05 e0 e3 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013e3e0
1004e2ac:	9f                   	lahf
1004e2ad:	f6 c4 44             	test   ah,0x44
1004e2b0:	7b 4c                	jnp    0x1004e2fe
1004e2b2:	8d 45 f4             	lea    eax,[ebp-0xc]
1004e2b5:	50                   	push   eax
1004e2b6:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e2bb:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
1004e2be:	ff d0                	call   eax
1004e2c0:	83 c4 04             	add    esp,0x4
1004e2c3:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1004e2c8:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1004e2cb:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1004e2ce:	5f                   	pop    edi
1004e2cf:	5e                   	pop    esi
1004e2d0:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1004e2d4:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
1004e2d9:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1004e2dd:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1004e2e2:	f3 0f 58 45 f8       	addss  xmm0,DWORD PTR [ebp-0x8]
1004e2e7:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1004e2ec:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1004e2f1:	f3 0f 58 c1          	addss  xmm0,xmm1
1004e2f5:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1004e2fa:	8b e5                	mov    esp,ebp
1004e2fc:	5d                   	pop    ebp
1004e2fd:	c3                   	ret
1004e2fe:	83 7e 2c 01          	cmp    DWORD PTR [esi+0x2c],0x1
1004e302:	75 bf                	jne    0x1004e2c3
1004e304:	f3 0f 10 0d 34 f5 13 	movss  xmm1,DWORD PTR ds:0x1013f534
1004e30b:	10 
1004e30c:	eb ba                	jmp    0x1004e2c8
