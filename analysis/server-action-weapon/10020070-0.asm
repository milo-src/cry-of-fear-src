
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10020070 <.text+0x1f070>:
10020070:	56                   	push   esi
10020071:	8b f1                	mov    esi,ecx
10020073:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10020076:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1002007d:	00 
1002007e:	0f 2e 05 a0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10020085:	9f                   	lahf
10020086:	f6 c4 44             	test   ah,0x44
10020089:	7a 31                	jp     0x100200bc
1002008b:	83 3d 10 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f10,0x0
10020092:	6a 00                	push   0x0
10020094:	6a 00                	push   0x0
10020096:	68 48 9b 1a 10       	push   0x101a9b48
1002009b:	6a 03                	push   0x3
1002009d:	68 f4 9a 1a 10       	push   0x101a9af4
100200a2:	74 0c                	je     0x100200b0
100200a4:	68 04 9b 1a 10       	push   0x101a9b04
100200a9:	e8 f2 c0 0f 00       	call   0x1011c1a0
100200ae:	5e                   	pop    esi
100200af:	c3                   	ret
100200b0:	68 28 9b 1a 10       	push   0x101a9b28
100200b5:	e8 e6 c0 0f 00       	call   0x1011c1a0
100200ba:	5e                   	pop    esi
100200bb:	c3                   	ret
100200bc:	83 3d 10 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f10,0x0
100200c3:	b9 04 9b 1a 10       	mov    ecx,0x101a9b04
100200c8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100200cd:	75 05                	jne    0x100200d4
100200cf:	b9 28 9b 1a 10       	mov    ecx,0x101a9b28
100200d4:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100200da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100200e0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100200e3:	89 88 bc 00 00 00    	mov    DWORD PTR [eax+0xbc],ecx
100200e9:	b9 f4 9a 1a 10       	mov    ecx,0x101a9af4
100200ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100200f3:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100200f9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100200ff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10020102:	89 88 c0 00 00 00    	mov    DWORD PTR [eax+0xc0],ecx
10020108:	83 3d 10 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f10,0x0
1002010f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10020112:	74 07                	je     0x1002011b
10020114:	68 04 9b 1a 10       	push   0x101a9b04
10020119:	eb 05                	jmp    0x10020120
1002011b:	68 28 9b 1a 10       	push   0x101a9b28
10020120:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10020126:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002012c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10020132:	83 c4 08             	add    esp,0x8
10020135:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10020138:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002013e:	6a 00                	push   0x0
10020140:	ff 35 64 66 22 10    	push   DWORD PTR ds:0x10226664
10020146:	6a 08                	push   0x8
10020148:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002014e:	83 c4 10             	add    esp,0x10
10020151:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10020157:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002015a:	8b ce                	mov    ecx,esi
1002015c:	8b 16                	mov    edx,DWORD PTR [esi]
1002015e:	ff b0 14 01 00 00    	push   DWORD PTR [eax+0x114]
10020164:	6a 00                	push   0x0
10020166:	6a 00                	push   0x0
10020168:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1002016e:	b8 01 00 00 00       	mov    eax,0x1
10020173:	5e                   	pop    esi
10020174:	c3                   	ret
