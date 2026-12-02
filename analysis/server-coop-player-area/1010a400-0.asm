
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010a400 <.text+0x109400>:
1010a400:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010a405:	53                   	push   ebx
1010a406:	56                   	push   esi
1010a407:	be 01 00 00 00       	mov    esi,0x1
1010a40c:	33 db                	xor    ebx,ebx
1010a40e:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
1010a414:	7c 46                	jl     0x1010a45c
1010a416:	57                   	push   edi
1010a417:	56                   	push   esi
1010a418:	e8 63 f2 00 00       	call   0x10119680
1010a41d:	8b f8                	mov    edi,eax
1010a41f:	83 c4 04             	add    esp,0x4
1010a422:	85 ff                	test   edi,edi
1010a424:	74 26                	je     0x1010a44c
1010a426:	8b 07                	mov    eax,DWORD PTR [edi]
1010a428:	8b cf                	mov    ecx,edi
1010a42a:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1010a430:	85 c0                	test   eax,eax
1010a432:	74 18                	je     0x1010a44c
1010a434:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010a437:	0f 57 c9             	xorps  xmm1,xmm1
1010a43a:	f3 0f 10 80 64 02 00 	movss  xmm0,DWORD PTR [eax+0x264]
1010a441:	00 
1010a442:	0f 2e c1             	ucomiss xmm0,xmm1
1010a445:	9f                   	lahf
1010a446:	f6 c4 44             	test   ah,0x44
1010a449:	7a 01                	jp     0x1010a44c
1010a44b:	43                   	inc    ebx
1010a44c:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1010a452:	46                   	inc    esi
1010a453:	3b b1 90 00 00 00    	cmp    esi,DWORD PTR [ecx+0x90]
1010a459:	7e bc                	jle    0x1010a417
1010a45b:	5f                   	pop    edi
1010a45c:	5e                   	pop    esi
1010a45d:	8b c3                	mov    eax,ebx
1010a45f:	5b                   	pop    ebx
1010a460:	c3                   	ret
