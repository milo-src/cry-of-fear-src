
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006a1f0 <.text+0x691f0>:
1006a1f0:	55                   	push   ebp
1006a1f1:	8b ec                	mov    ebp,esp
1006a1f3:	53                   	push   ebx
1006a1f4:	56                   	push   esi
1006a1f5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1006a1f8:	57                   	push   edi
1006a1f9:	33 ff                	xor    edi,edi
1006a1fb:	39 3d 54 81 4e 10    	cmp    DWORD PTR ds:0x104e8154,edi
1006a201:	0f 8e 84 00 00 00    	jle    0x1006a28b
1006a207:	bb 58 81 4e 10       	mov    ebx,0x104e8158
1006a20c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1006a210:	8b c6                	mov    eax,esi
1006a212:	8b cb                	mov    ecx,ebx
1006a214:	8a 11                	mov    dl,BYTE PTR [ecx]
1006a216:	3a 10                	cmp    dl,BYTE PTR [eax]
1006a218:	75 1a                	jne    0x1006a234
1006a21a:	84 d2                	test   dl,dl
1006a21c:	74 12                	je     0x1006a230
1006a21e:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1006a221:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
1006a224:	75 0e                	jne    0x1006a234
1006a226:	83 c1 02             	add    ecx,0x2
1006a229:	83 c0 02             	add    eax,0x2
1006a22c:	84 d2                	test   dl,dl
1006a22e:	75 e4                	jne    0x1006a214
1006a230:	33 c0                	xor    eax,eax
1006a232:	eb 05                	jmp    0x1006a239
1006a234:	1b c0                	sbb    eax,eax
1006a236:	83 c8 01             	or     eax,0x1
1006a239:	85 c0                	test   eax,eax
1006a23b:	74 3b                	je     0x1006a278
1006a23d:	47                   	inc    edi
1006a23e:	83 c3 44             	add    ebx,0x44
1006a241:	3b 3d 54 81 4e 10    	cmp    edi,DWORD PTR ds:0x104e8154
1006a247:	7c c7                	jl     0x1006a210
1006a249:	81 ff 00 01 00 00    	cmp    edi,0x100
1006a24f:	75 3a                	jne    0x1006a28b
1006a251:	83 3d 58 c5 4e 10 00 	cmp    DWORD PTR ds:0x104ec558,0x0
1006a258:	75 59                	jne    0x1006a2b3
1006a25a:	68 18 e3 14 10       	push   0x1014e318
1006a25f:	e8 9c 31 01 00       	call   0x1007d400
1006a264:	83 c4 04             	add    esp,0x4
1006a267:	c7 05 58 c5 4e 10 01 	mov    DWORD PTR ds:0x104ec558,0x1
1006a26e:	00 00 00 
1006a271:	33 c0                	xor    eax,eax
1006a273:	5f                   	pop    edi
1006a274:	5e                   	pop    esi
1006a275:	5b                   	pop    ebx
1006a276:	5d                   	pop    ebp
1006a277:	c3                   	ret
1006a278:	8b c7                	mov    eax,edi
1006a27a:	c1 e0 04             	shl    eax,0x4
1006a27d:	03 c7                	add    eax,edi
1006a27f:	5f                   	pop    edi
1006a280:	5e                   	pop    esi
1006a281:	5b                   	pop    ebx
1006a282:	8b 04 85 98 81 4e 10 	mov    eax,DWORD PTR [eax*4+0x104e8198]
1006a289:	5d                   	pop    ebp
1006a28a:	c3                   	ret
1006a28b:	6a 00                	push   0x0
1006a28d:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1006a290:	56                   	push   esi
1006a291:	e8 9a f3 ff ff       	call   0x10069630
1006a296:	8b cf                	mov    ecx,edi
1006a298:	83 c4 0c             	add    esp,0xc
1006a29b:	c1 e1 04             	shl    ecx,0x4
1006a29e:	03 cf                	add    ecx,edi
1006a2a0:	c1 e1 02             	shl    ecx,0x2
1006a2a3:	89 81 98 81 4e 10    	mov    DWORD PTR [ecx+0x104e8198],eax
1006a2a9:	8d b9 98 81 4e 10    	lea    edi,[ecx+0x104e8198]
1006a2af:	85 c0                	test   eax,eax
1006a2b1:	75 07                	jne    0x1006a2ba
1006a2b3:	5f                   	pop    edi
1006a2b4:	5e                   	pop    esi
1006a2b5:	33 c0                	xor    eax,eax
1006a2b7:	5b                   	pop    ebx
1006a2b8:	5d                   	pop    ebp
1006a2b9:	c3                   	ret
1006a2ba:	2b ce                	sub    ecx,esi
1006a2bc:	8d 89 58 81 4e 10    	lea    ecx,[ecx+0x104e8158]
1006a2c2:	8a 06                	mov    al,BYTE PTR [esi]
1006a2c4:	8d 76 01             	lea    esi,[esi+0x1]
1006a2c7:	88 44 31 ff          	mov    BYTE PTR [ecx+esi*1-0x1],al
1006a2cb:	84 c0                	test   al,al
1006a2cd:	75 f3                	jne    0x1006a2c2
1006a2cf:	ff 05 54 81 4e 10    	inc    DWORD PTR ds:0x104e8154
1006a2d5:	83 7d 10 00          	cmp    DWORD PTR [ebp+0x10],0x0
1006a2d9:	74 2a                	je     0x1006a305
1006a2db:	68 00 29 00 00       	push   0x2900
1006a2e0:	68 02 28 00 00       	push   0x2802
1006a2e5:	68 e1 0d 00 00       	push   0xde1
1006a2ea:	ff 15 38 e7 1b 10    	call   DWORD PTR ds:0x101be738
1006a2f0:	68 00 29 00 00       	push   0x2900
1006a2f5:	68 03 28 00 00       	push   0x2803
1006a2fa:	68 e1 0d 00 00       	push   0xde1
1006a2ff:	ff 15 38 e7 1b 10    	call   DWORD PTR ds:0x101be738
1006a305:	8b 07                	mov    eax,DWORD PTR [edi]
1006a307:	5f                   	pop    edi
1006a308:	5e                   	pop    esi
1006a309:	5b                   	pop    ebx
1006a30a:	5d                   	pop    ebp
1006a30b:	c3                   	ret
