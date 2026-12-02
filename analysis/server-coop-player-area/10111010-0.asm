
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10111010 <.text+0x110010>:
10111010:	56                   	push   esi
10111011:	8b f1                	mov    esi,ecx
10111013:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10111016:	f3 0f 10 42 50       	movss  xmm0,DWORD PTR [edx+0x50]
1011101b:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
10111022:	9f                   	lahf
10111023:	f6 c4 44             	test   ah,0x44
10111026:	7a 24                	jp     0x1011104c
10111028:	f3 0f 10 42 54       	movss  xmm0,DWORD PTR [edx+0x54]
1011102d:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
10111034:	9f                   	lahf
10111035:	f6 c4 44             	test   ah,0x44
10111038:	7a 12                	jp     0x1011104c
1011103a:	f3 0f 10 42 58       	movss  xmm0,DWORD PTR [edx+0x58]
1011103f:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
10111046:	9f                   	lahf
10111047:	f6 c4 44             	test   ah,0x44
1011104a:	7b 0c                	jnp    0x10111058
1011104c:	52                   	push   edx
1011104d:	e8 2e 1b ff ff       	call   0x10102b80
10111052:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10111055:	83 c4 04             	add    esp,0x4
10111058:	c7 82 0c 01 00 00 01 	mov    DWORD PTR [edx+0x10c],0x1
1011105f:	00 00 00 
10111062:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10111065:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1011106c:	00 00 00 
1011106f:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10111072:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111077:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
1011107d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10111083:	51                   	push   ecx
10111084:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1011108a:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10111090:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10111093:	83 c0 08             	add    eax,0x8
10111096:	50                   	push   eax
10111097:	56                   	push   esi
10111098:	e8 43 8f 00 00       	call   0x10119fe0
1011109d:	83 c4 10             	add    esp,0x10
101110a0:	5e                   	pop    esi
101110a1:	c3                   	ret
