
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065a90 <.text+0x64a90>:
10065a90:	55                   	push   ebp
10065a91:	8b ec                	mov    ebp,esp
10065a93:	83 ec 0c             	sub    esp,0xc
10065a96:	56                   	push   esi
10065a97:	6a 00                	push   0x0
10065a99:	68 ff 00 00 00       	push   0xff
10065a9e:	83 ec 08             	sub    esp,0x8
10065aa1:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10065aa8:	8b f1                	mov    esi,ecx
10065aaa:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10065ab1:	8d 45 f4             	lea    eax,[ebp-0xc]
10065ab4:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
10065abb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10065ac2:	00 
10065ac3:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10065aca:	50                   	push   eax
10065acb:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10065ad1:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10065ad8:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10065adf:	00 00 00 
10065ae2:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10065ae9:	00 00 00 
10065aec:	e8 0f 41 0b 00       	call   0x10119c00
10065af1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065af7:	83 c4 18             	add    esp,0x18
10065afa:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
10065afd:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
10065b04:	00 
10065b05:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
10065b0c:	9f                   	lahf
10065b0d:	f6 c4 44             	test   ah,0x44
10065b10:	7a 0a                	jp     0x10065b1c
10065b12:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
10065b19:	00 00 00 
10065b1c:	8b 06                	mov    eax,DWORD PTR [esi]
10065b1e:	8b ce                	mov    ecx,esi
10065b20:	6a 00                	push   0x0
10065b22:	6a 01                	push   0x1
10065b24:	6a 01                	push   0x1
10065b26:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10065b2c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065b31:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10065b35:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10065b3c:	10 
10065b3d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065b43:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10065b4a:	00 
10065b4b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065b50:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10065b54:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10065b5b:	10 
10065b5c:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10065b63:	00 
10065b64:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10065b6b:	00 
10065b6c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10065b73:	00 
10065b74:	5e                   	pop    esi
10065b75:	8b e5                	mov    esp,ebp
10065b77:	5d                   	pop    ebp
10065b78:	c3                   	ret
