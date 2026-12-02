
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001f0a0 <.text+0x1e0a0>:
1001f0a0:	55                   	push   ebp
1001f0a1:	8b ec                	mov    ebp,esp
1001f0a3:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1001f0a9:	0f 57 c9             	xorps  xmm1,xmm1
1001f0ac:	f3 0f 10 41 18       	movss  xmm0,DWORD PTR [ecx+0x18]
1001f0b1:	0f 2e c1             	ucomiss xmm0,xmm1
1001f0b4:	9f                   	lahf
1001f0b5:	f6 c4 44             	test   ah,0x44
1001f0b8:	7a 1e                	jp     0x1001f0d8
1001f0ba:	f3 0f 10 41 14       	movss  xmm0,DWORD PTR [ecx+0x14]
1001f0bf:	0f 2e c1             	ucomiss xmm0,xmm1
1001f0c2:	9f                   	lahf
1001f0c3:	f6 c4 44             	test   ah,0x44
1001f0c6:	7a 10                	jp     0x1001f0d8
1001f0c8:	68 90 84 1a 10       	push   0x101a8490
1001f0cd:	ff 15 e4 2f 22 10    	call   DWORD PTR ds:0x10222fe4
1001f0d3:	83 c4 04             	add    esp,0x4
1001f0d6:	5d                   	pop    ebp
1001f0d7:	c3                   	ret
1001f0d8:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1001f0db:	e8 00 35 ff ff       	call   0x100125e0
1001f0e0:	83 c4 04             	add    esp,0x4
1001f0e3:	8b c8                	mov    ecx,eax
1001f0e5:	8b 10                	mov    edx,DWORD PTR [eax]
1001f0e7:	5d                   	pop    ebp
1001f0e8:	ff 62 2c             	jmp    DWORD PTR [edx+0x2c]
