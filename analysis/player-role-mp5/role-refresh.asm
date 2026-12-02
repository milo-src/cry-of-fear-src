
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006e210 <.text+0x6d210>:
1006e210:	55                   	push   ebp
1006e211:	8b ec                	mov    ebp,esp
1006e213:	83 ec 08             	sub    esp,0x8
1006e216:	c7 05 3c 33 54 10 00 	mov    DWORD PTR ds:0x1054333c,0x0
1006e21d:	00 00 00 
1006e220:	53                   	push   ebx
1006e221:	32 db                	xor    bl,bl
1006e223:	e8 e8 0e 00 00       	call   0x1006f110
1006e228:	85 c0                	test   eax,eax
1006e22a:	0f b6 db             	movzx  ebx,bl
1006e22d:	b9 01 00 00 00       	mov    ecx,0x1
1006e232:	0f 45 d9             	cmovne ebx,ecx
1006e235:	e8 56 0e 00 00       	call   0x1006f090
1006e23a:	85 c0                	test   eax,eax
1006e23c:	75 22                	jne    0x1006e260
1006e23e:	84 db                	test   bl,bl
1006e240:	75 07                	jne    0x1006e249
1006e242:	a3 3c 33 54 10       	mov    ds:0x1054333c,eax
1006e247:	eb 36                	jmp    0x1006e27f
1006e249:	a1 3c 33 54 10       	mov    eax,ds:0x1054333c
1006e24e:	80 fb 01             	cmp    bl,0x1
1006e251:	b9 03 00 00 00       	mov    ecx,0x3
1006e256:	0f 44 c1             	cmove  eax,ecx
1006e259:	a3 3c 33 54 10       	mov    ds:0x1054333c,eax
1006e25e:	eb 1f                	jmp    0x1006e27f
1006e260:	84 db                	test   bl,bl
1006e262:	75 0c                	jne    0x1006e270
1006e264:	c7 05 3c 33 54 10 01 	mov    DWORD PTR ds:0x1054333c,0x1
1006e26b:	00 00 00 
1006e26e:	eb 0f                	jmp    0x1006e27f
1006e270:	80 fb 01             	cmp    bl,0x1
1006e273:	75 0a                	jne    0x1006e27f
1006e275:	c7 05 3c 33 54 10 02 	mov    DWORD PTR ds:0x1054333c,0x2
1006e27c:	00 00 00 
1006e27f:	ff 15 14 a3 13 10    	call   DWORD PTR ds:0x1013a314
1006e285:	5b                   	pop    ebx
1006e286:	85 c0                	test   eax,eax
1006e288:	74 4c                	je     0x1006e2d6
1006e28a:	ff 15 14 a3 13 10    	call   DWORD PTR ds:0x1013a314
1006e290:	8d 4d f8             	lea    ecx,[ebp-0x8]
1006e293:	51                   	push   ecx
1006e294:	8b c8                	mov    ecx,eax
1006e296:	8b 10                	mov    edx,DWORD PTR [eax]
1006e298:	ff 52 08             	call   DWORD PTR [edx+0x8]
1006e29b:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
1006e29e:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
1006e2a1:	e8 ea 6d 04 00       	call   0x100b5090
1006e2a6:	66 0f 2e 05 98 ed 14 	ucomisd xmm0,QWORD PTR ds:0x1014ed98
1006e2ad:	10 
1006e2ae:	9f                   	lahf
1006e2af:	f6 c4 44             	test   ah,0x44
1006e2b2:	7a 0a                	jp     0x1006e2be
1006e2b4:	c7 05 3c 33 54 10 04 	mov    DWORD PTR ds:0x1054333c,0x4
1006e2bb:	00 00 00 
1006e2be:	66 0f 2e 05 a0 ed 14 	ucomisd xmm0,QWORD PTR ds:0x1014eda0
1006e2c5:	10 
1006e2c6:	9f                   	lahf
1006e2c7:	f6 c4 44             	test   ah,0x44
1006e2ca:	7a 0a                	jp     0x1006e2d6
1006e2cc:	c7 05 3c 33 54 10 04 	mov    DWORD PTR ds:0x1054333c,0x4
1006e2d3:	00 00 00 
1006e2d6:	8b e5                	mov    esp,ebp
1006e2d8:	5d                   	pop    ebp
1006e2d9:	c3                   	ret
