
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010d190 <.text+0x10c190>:
1010d190:	55                   	push   ebp
1010d191:	8b ec                	mov    ebp,esp
1010d193:	53                   	push   ebx
1010d194:	56                   	push   esi
1010d195:	57                   	push   edi
1010d196:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010d199:	8b d9                	mov    ebx,ecx
1010d19b:	be 58 00 1e 10       	mov    esi,0x101e0058
1010d1a0:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1010d1a3:	8b c2                	mov    eax,edx
1010d1a5:	8a 08                	mov    cl,BYTE PTR [eax]
1010d1a7:	3a 0e                	cmp    cl,BYTE PTR [esi]
1010d1a9:	75 1a                	jne    0x1010d1c5
1010d1ab:	84 c9                	test   cl,cl
1010d1ad:	74 12                	je     0x1010d1c1
1010d1af:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010d1b2:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
1010d1b5:	75 0e                	jne    0x1010d1c5
1010d1b7:	83 c0 02             	add    eax,0x2
1010d1ba:	83 c6 02             	add    esi,0x2
1010d1bd:	84 c9                	test   cl,cl
1010d1bf:	75 e4                	jne    0x1010d1a5
1010d1c1:	33 c0                	xor    eax,eax
1010d1c3:	eb 05                	jmp    0x1010d1ca
1010d1c5:	1b c0                	sbb    eax,eax
1010d1c7:	83 c8 01             	or     eax,0x1
1010d1ca:	85 c0                	test   eax,eax
1010d1cc:	75 20                	jne    0x1010d1ee
1010d1ce:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010d1d1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d1d7:	83 c4 04             	add    esp,0x4
1010d1da:	89 83 80 01 00 00    	mov    DWORD PTR [ebx+0x180],eax
1010d1e0:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010d1e7:	5f                   	pop    edi
1010d1e8:	5e                   	pop    esi
1010d1e9:	5b                   	pop    ebx
1010d1ea:	5d                   	pop    ebp
1010d1eb:	c2 04 00             	ret    0x4
1010d1ee:	b8 a0 fd 1d 10       	mov    eax,0x101dfda0
1010d1f3:	8a 0a                	mov    cl,BYTE PTR [edx]
1010d1f5:	3a 08                	cmp    cl,BYTE PTR [eax]
1010d1f7:	75 1a                	jne    0x1010d213
1010d1f9:	84 c9                	test   cl,cl
1010d1fb:	74 12                	je     0x1010d20f
1010d1fd:	8a 4a 01             	mov    cl,BYTE PTR [edx+0x1]
1010d200:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
1010d203:	75 0e                	jne    0x1010d213
1010d205:	83 c2 02             	add    edx,0x2
1010d208:	83 c0 02             	add    eax,0x2
1010d20b:	84 c9                	test   cl,cl
1010d20d:	75 e4                	jne    0x1010d1f3
1010d20f:	33 c0                	xor    eax,eax
1010d211:	eb 05                	jmp    0x1010d218
1010d213:	1b c0                	sbb    eax,eax
1010d215:	83 c8 01             	or     eax,0x1
1010d218:	85 c0                	test   eax,eax
1010d21a:	75 20                	jne    0x1010d23c
1010d21c:	ff 77 08             	push   DWORD PTR [edi+0x8]
1010d21f:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010d225:	83 c4 04             	add    esp,0x4
1010d228:	89 83 84 01 00 00    	mov    DWORD PTR [ebx+0x184],eax
1010d22e:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1010d235:	5f                   	pop    edi
1010d236:	5e                   	pop    esi
1010d237:	5b                   	pop    ebx
1010d238:	5d                   	pop    ebp
1010d239:	c2 04 00             	ret    0x4
1010d23c:	57                   	push   edi
1010d23d:	8b cb                	mov    ecx,ebx
1010d23f:	e8 3c 52 ff ff       	call   0x10102480
1010d244:	5f                   	pop    edi
1010d245:	5e                   	pop    esi
1010d246:	5b                   	pop    ebx
1010d247:	5d                   	pop    ebp
1010d248:	c2 04 00             	ret    0x4
