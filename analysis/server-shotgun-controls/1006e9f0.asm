
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006e9f0 <.text+0x6d9f0>:
1006e9f0:	55                   	push   ebp
1006e9f1:	8b ec                	mov    ebp,esp
1006e9f3:	83 ec 0c             	sub    esp,0xc
1006e9f6:	56                   	push   esi
1006e9f7:	6a 00                	push   0x0
1006e9f9:	68 ff 00 00 00       	push   0xff
1006e9fe:	83 ec 08             	sub    esp,0x8
1006ea01:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
1006ea08:	8b f1                	mov    esi,ecx
1006ea0a:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
1006ea11:	8d 45 f4             	lea    eax,[ebp-0xc]
1006ea14:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1006ea1b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1006ea22:	00 
1006ea23:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1006ea2a:	50                   	push   eax
1006ea2b:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006ea31:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1006ea38:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1006ea3f:	00 00 00 
1006ea42:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
1006ea49:	00 00 00 
1006ea4c:	e8 af b1 0a 00       	call   0x10119c00
1006ea51:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006ea57:	83 c4 18             	add    esp,0x18
1006ea5a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1006ea5d:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
1006ea64:	00 
1006ea65:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1006ea6c:	9f                   	lahf
1006ea6d:	f6 c4 44             	test   ah,0x44
1006ea70:	7a 0a                	jp     0x1006ea7c
1006ea72:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
1006ea79:	00 00 00 
1006ea7c:	8b 06                	mov    eax,DWORD PTR [esi]
1006ea7e:	8b ce                	mov    ecx,esi
1006ea80:	6a 00                	push   0x0
1006ea82:	6a 01                	push   0x1
1006ea84:	6a 06                	push   0x6
1006ea86:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006ea8c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006ea91:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006ea95:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006ea9c:	10 
1006ea9d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006eaa3:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1006eaaa:	00 
1006eaab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006eab0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006eab4:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1006eabb:	10 
1006eabc:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1006eac3:	00 
1006eac4:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1006eacb:	00 
1006eacc:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1006ead3:	00 
1006ead4:	5e                   	pop    esi
1006ead5:	8b e5                	mov    esp,ebp
1006ead7:	5d                   	pop    ebp
1006ead8:	c3                   	ret
