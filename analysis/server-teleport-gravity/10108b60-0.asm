
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108b60 <.text+0x107b60>:
10108b60:	55                   	push   ebp
10108b61:	8b ec                	mov    ebp,esp
10108b63:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
10108b66:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
10108b6a:	0f 2e 02             	ucomiss xmm0,DWORD PTR [edx]
10108b6d:	9f                   	lahf
10108b6e:	f6 c4 44             	test   ah,0x44
10108b71:	7a 24                	jp     0x10108b97
10108b73:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
10108b78:	0f 2e 42 04          	ucomiss xmm0,DWORD PTR [edx+0x4]
10108b7c:	9f                   	lahf
10108b7d:	f6 c4 44             	test   ah,0x44
10108b80:	7a 15                	jp     0x10108b97
10108b82:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
10108b87:	0f 2e 42 08          	ucomiss xmm0,DWORD PTR [edx+0x8]
10108b8b:	9f                   	lahf
10108b8c:	f6 c4 44             	test   ah,0x44
10108b8f:	7a 06                	jp     0x10108b97
10108b91:	33 c0                	xor    eax,eax
10108b93:	5d                   	pop    ebp
10108b94:	c2 04 00             	ret    0x4
10108b97:	b8 01 00 00 00       	mov    eax,0x1
10108b9c:	5d                   	pop    ebp
10108b9d:	c2 04 00             	ret    0x4
