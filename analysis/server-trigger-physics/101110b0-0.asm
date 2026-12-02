
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101110b0 <.text+0x1100b0>:
101110b0:	56                   	push   esi
101110b1:	8b f1                	mov    esi,ecx
101110b3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101110b6:	f3 0f 10 41 50       	movss  xmm0,DWORD PTR [ecx+0x50]
101110bb:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
101110c2:	9f                   	lahf
101110c3:	f6 c4 44             	test   ah,0x44
101110c6:	7a 2b                	jp     0x101110f3
101110c8:	f3 0f 10 41 54       	movss  xmm0,DWORD PTR [ecx+0x54]
101110cd:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
101110d4:	9f                   	lahf
101110d5:	f6 c4 44             	test   ah,0x44
101110d8:	7a 19                	jp     0x101110f3
101110da:	f3 0f 10 41 58       	movss  xmm0,DWORD PTR [ecx+0x58]
101110df:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
101110e6:	9f                   	lahf
101110e7:	f6 c4 44             	test   ah,0x44
101110ea:	7a 07                	jp     0x101110f3
101110ec:	c7 41 54 00 00 b4 43 	mov    DWORD PTR [ecx+0x54],0x43b40000
101110f3:	8b ce                	mov    ecx,esi
101110f5:	e8 86 a9 ff ff       	call   0x1010ba80
101110fa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101110fd:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10111104:	74 0d                	je     0x10111113
10111106:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1011110d:	00 00 00 
10111110:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10111113:	83 c0 08             	add    eax,0x8
10111116:	c7 86 80 00 00 00 60 	mov    DWORD PTR [esi+0x80],0x10112f60
1011111d:	2f 11 10 
10111120:	50                   	push   eax
10111121:	56                   	push   esi
10111122:	e8 b9 8e 00 00       	call   0x10119fe0
10111127:	83 c4 08             	add    esp,0x8
1011112a:	5e                   	pop    esi
1011112b:	c3                   	ret
