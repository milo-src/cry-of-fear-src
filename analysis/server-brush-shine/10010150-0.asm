
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010150 <.text+0xf150>:
10010150:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10010153:	83 b9 d8 01 00 00 00 	cmp    DWORD PTR [ecx+0x1d8],0x0
1001015a:	74 35                	je     0x10010191
1001015c:	f3 0f 10 81 50 01 00 	movss  xmm0,DWORD PTR [ecx+0x150]
10010163:	00 
10010164:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1001016b:	9f                   	lahf
1001016c:	f6 c4 44             	test   ah,0x44
1001016f:	7b 20                	jnp    0x10010191
10010171:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10010176:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1001017a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1001017d:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10010184:	10 
10010185:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10010189:	f3 0f 11 81 04 01 00 	movss  DWORD PTR [ecx+0x104],xmm0
10010190:	00 
10010191:	c3                   	ret
