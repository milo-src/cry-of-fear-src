
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e310 <.text+0x4d310>:
1004e310:	55                   	push   ebp
1004e311:	8b ec                	mov    ebp,esp
1004e313:	a1 b8 93 55 10       	mov    eax,ds:0x105593b8
1004e318:	83 f8 04             	cmp    eax,0x4
1004e31b:	74 35                	je     0x1004e352
1004e31d:	85 c0                	test   eax,eax
1004e31f:	74 17                	je     0x1004e338
1004e321:	a1 98 e9 18 10       	mov    eax,ds:0x1018e998
1004e326:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1004e32b:	0f 2e 05 e0 e3 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013e3e0
1004e332:	9f                   	lahf
1004e333:	f6 c4 44             	test   ah,0x44
1004e336:	7b 1a                	jnp    0x1004e352
1004e338:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1004e33b:	48                   	dec    eax
1004e33c:	50                   	push   eax
1004e33d:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e342:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
1004e345:	ff d0                	call   eax
1004e347:	83 c4 04             	add    esp,0x4
1004e34a:	f7 d8                	neg    eax
1004e34c:	1b c0                	sbb    eax,eax
1004e34e:	f7 d8                	neg    eax
1004e350:	5d                   	pop    ebp
1004e351:	c3                   	ret
1004e352:	8b 0d bc 93 55 10    	mov    ecx,DWORD PTR ds:0x105593bc
1004e358:	33 c0                	xor    eax,eax
1004e35a:	3b 4d 08             	cmp    ecx,DWORD PTR [ebp+0x8]
1004e35d:	0f 94 c0             	sete   al
1004e360:	5d                   	pop    ebp
1004e361:	c3                   	ret
