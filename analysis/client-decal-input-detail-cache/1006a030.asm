
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006a030 <.text+0x69030>:
1006a030:	55                   	push   ebp
1006a031:	8b ec                	mov    ebp,esp
1006a033:	81 ec 10 01 00 00    	sub    esp,0x110
1006a039:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1006a03e:	33 c5                	xor    eax,ebp
1006a040:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1006a043:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1006a046:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1006a049:	53                   	push   ebx
1006a04a:	56                   	push   esi
1006a04b:	c7 01 00 00 00 00    	mov    DWORD PTR [ecx],0x0
1006a051:	33 f6                	xor    esi,esi
1006a053:	8b 1d 50 81 4e 10    	mov    ebx,DWORD PTR ds:0x104e8150
1006a059:	89 85 f0 fe ff ff    	mov    DWORD PTR [ebp-0x110],eax
1006a05f:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1006a062:	89 8d f8 fe ff ff    	mov    DWORD PTR [ebp-0x108],ecx
1006a068:	89 85 f4 fe ff ff    	mov    DWORD PTR [ebp-0x10c],eax
1006a06e:	57                   	push   edi
1006a06f:	85 db                	test   ebx,ebx
1006a071:	7e 3e                	jle    0x1006a0b1
1006a073:	bf 50 11 4e 10       	mov    edi,0x104e1150
1006a078:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1006a07b:	8b c7                	mov    eax,edi
1006a07d:	0f 1f 00             	nop    DWORD PTR [eax]
1006a080:	8a 10                	mov    dl,BYTE PTR [eax]
1006a082:	3a 11                	cmp    dl,BYTE PTR [ecx]
1006a084:	75 1a                	jne    0x1006a0a0
1006a086:	84 d2                	test   dl,dl
1006a088:	74 12                	je     0x1006a09c
1006a08a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1006a08d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1006a090:	75 0e                	jne    0x1006a0a0
1006a092:	83 c0 02             	add    eax,0x2
1006a095:	83 c1 02             	add    ecx,0x2
1006a098:	84 d2                	test   dl,dl
1006a09a:	75 e4                	jne    0x1006a080
1006a09c:	33 c0                	xor    eax,eax
1006a09e:	eb 05                	jmp    0x1006a0a5
1006a0a0:	1b c0                	sbb    eax,eax
1006a0a2:	83 c8 01             	or     eax,0x1
1006a0a5:	85 c0                	test   eax,eax
1006a0a7:	74 1b                	je     0x1006a0c4
1006a0a9:	46                   	inc    esi
1006a0aa:	83 c7 38             	add    edi,0x38
1006a0ad:	3b f3                	cmp    esi,ebx
1006a0af:	7c c7                	jl     0x1006a078
1006a0b1:	5f                   	pop    edi
1006a0b2:	5e                   	pop    esi
1006a0b3:	33 c0                	xor    eax,eax
1006a0b5:	5b                   	pop    ebx
1006a0b6:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a0b9:	33 cd                	xor    ecx,ebp
1006a0bb:	e8 00 a2 04 00       	call   0x100b42c0
1006a0c0:	8b e5                	mov    esp,ebp
1006a0c2:	5d                   	pop    ebp
1006a0c3:	c3                   	ret
1006a0c4:	8d 04 f5 00 00 00 00 	lea    eax,[esi*8+0x0]
1006a0cb:	2b c6                	sub    eax,esi
1006a0cd:	8d 0c c5 50 11 4e 10 	lea    ecx,[eax*8+0x104e1150]
1006a0d4:	85 c9                	test   ecx,ecx
1006a0d6:	74 d9                	je     0x1006a0b1
1006a0d8:	8b 95 f0 fe ff ff    	mov    edx,DWORD PTR [ebp-0x110]
1006a0de:	8d 79 10             	lea    edi,[ecx+0x10]
1006a0e1:	8b 41 30             	mov    eax,DWORD PTR [ecx+0x30]
1006a0e4:	89 02                	mov    DWORD PTR [edx],eax
1006a0e6:	8b 95 f4 fe ff ff    	mov    edx,DWORD PTR [ebp-0x10c]
1006a0ec:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
1006a0ef:	89 02                	mov    DWORD PTR [edx],eax
1006a0f1:	8b 35 48 11 4e 10    	mov    esi,DWORD PTR ds:0x104e1148
1006a0f7:	85 f6                	test   esi,esi
1006a0f9:	74 39                	je     0x1006a134
1006a0fb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1006a100:	8b c7                	mov    eax,edi
1006a102:	8b ce                	mov    ecx,esi
1006a104:	8a 11                	mov    dl,BYTE PTR [ecx]
1006a106:	3a 10                	cmp    dl,BYTE PTR [eax]
1006a108:	75 1a                	jne    0x1006a124
1006a10a:	84 d2                	test   dl,dl
1006a10c:	74 12                	je     0x1006a120
1006a10e:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
1006a111:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
1006a114:	75 0e                	jne    0x1006a124
1006a116:	83 c1 02             	add    ecx,0x2
1006a119:	83 c0 02             	add    eax,0x2
1006a11c:	84 d2                	test   dl,dl
1006a11e:	75 e4                	jne    0x1006a104
1006a120:	33 c0                	xor    eax,eax
1006a122:	eb 05                	jmp    0x1006a129
1006a124:	1b c0                	sbb    eax,eax
1006a126:	83 c8 01             	or     eax,0x1
1006a129:	85 c0                	test   eax,eax
1006a12b:	74 5f                	je     0x1006a18c
1006a12d:	8b 76 24             	mov    esi,DWORD PTR [esi+0x24]
1006a130:	85 f6                	test   esi,esi
1006a132:	75 cc                	jne    0x1006a100
1006a134:	57                   	push   edi
1006a135:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1006a13b:	68 ec e1 14 10       	push   0x1014e1ec
1006a140:	50                   	push   eax
1006a141:	e8 ba 27 fa ff       	call   0x1000c900
1006a146:	6a 00                	push   0x0
1006a148:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1006a14e:	6a 01                	push   0x1
1006a150:	50                   	push   eax
1006a151:	e8 da f4 ff ff       	call   0x10069630
1006a156:	8b b5 f8 fe ff ff    	mov    esi,DWORD PTR [ebp-0x108]
1006a15c:	83 c4 18             	add    esp,0x18
1006a15f:	89 06                	mov    DWORD PTR [esi],eax
1006a161:	85 c0                	test   eax,eax
1006a163:	75 48                	jne    0x1006a1ad
1006a165:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1006a16b:	50                   	push   eax
1006a16c:	68 f8 e1 14 10       	push   0x1014e1f8
1006a171:	e8 8a 32 01 00       	call   0x1007d400
1006a176:	83 c4 08             	add    esp,0x8
1006a179:	33 c0                	xor    eax,eax
1006a17b:	5f                   	pop    edi
1006a17c:	5e                   	pop    esi
1006a17d:	5b                   	pop    ebx
1006a17e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a181:	33 cd                	xor    ecx,ebp
1006a183:	e8 38 a1 04 00       	call   0x100b42c0
1006a188:	8b e5                	mov    esp,ebp
1006a18a:	5d                   	pop    ebp
1006a18b:	c3                   	ret
1006a18c:	8b 46 20             	mov    eax,DWORD PTR [esi+0x20]
1006a18f:	8b b5 f8 fe ff ff    	mov    esi,DWORD PTR [ebp-0x108]
1006a195:	5f                   	pop    edi
1006a196:	89 06                	mov    DWORD PTR [esi],eax
1006a198:	b8 01 00 00 00       	mov    eax,0x1
1006a19d:	5e                   	pop    esi
1006a19e:	5b                   	pop    ebx
1006a19f:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a1a2:	33 cd                	xor    ecx,ebp
1006a1a4:	e8 17 a1 04 00       	call   0x100b42c0
1006a1a9:	8b e5                	mov    esp,ebp
1006a1ab:	5d                   	pop    ebp
1006a1ac:	c3                   	ret
1006a1ad:	6a 28                	push   0x28
1006a1af:	e8 17 a3 04 00       	call   0x100b44cb
1006a1b4:	83 c4 04             	add    esp,0x4
1006a1b7:	89 85 f4 fe ff ff    	mov    DWORD PTR [ebp-0x10c],eax
1006a1bd:	85 c0                	test   eax,eax
1006a1bf:	74 0a                	je     0x1006a1cb
1006a1c1:	ff 36                	push   DWORD PTR [esi]
1006a1c3:	8b c8                	mov    ecx,eax
1006a1c5:	57                   	push   edi
1006a1c6:	e8 45 f0 ff ff       	call   0x10069210
1006a1cb:	57                   	push   edi
1006a1cc:	68 18 e2 14 10       	push   0x1014e218
1006a1d1:	e8 fa 32 01 00       	call   0x1007d4d0
1006a1d6:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1006a1d9:	83 c4 08             	add    esp,0x8
1006a1dc:	33 cd                	xor    ecx,ebp
1006a1de:	b8 01 00 00 00       	mov    eax,0x1
1006a1e3:	5f                   	pop    edi
1006a1e4:	5e                   	pop    esi
1006a1e5:	5b                   	pop    ebx
1006a1e6:	e8 d5 a0 04 00       	call   0x100b42c0
1006a1eb:	8b e5                	mov    esp,ebp
1006a1ed:	5d                   	pop    ebp
1006a1ee:	c3                   	ret
