
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006cd40 <.text+0x6bd40>:
1006cd40:	55                   	push   ebp
1006cd41:	8b ec                	mov    ebp,esp
1006cd43:	83 ec 0c             	sub    esp,0xc
1006cd46:	56                   	push   esi
1006cd47:	8b f1                	mov    esi,ecx
1006cd49:	6a 00                	push   0x0
1006cd4b:	6a 01                	push   0x1
1006cd4d:	6a 07                	push   0x7
1006cd4f:	8b 06                	mov    eax,DWORD PTR [esi]
1006cd51:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006cd57:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006cd5c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006cd60:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006cd66:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006cd69:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1006cd70:	10 
1006cd71:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006cd75:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1006cd7c:	00 
1006cd7d:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006cd84:	0f 84 83 00 00 00    	je     0x1006ce0d
1006cd8a:	6a 00                	push   0x0
1006cd8c:	68 ff 00 00 00       	push   0xff
1006cd91:	83 ec 08             	sub    esp,0x8
1006cd94:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1006cd9b:	8d 45 f4             	lea    eax,[ebp-0xc]
1006cd9e:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1006cda5:	00 00 00 
1006cda8:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
1006cdaf:	00 00 00 
1006cdb2:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
1006cdb9:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1006cdc0:	00 
1006cdc1:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1006cdc8:	50                   	push   eax
1006cdc9:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006cdcf:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
1006cdd6:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1006cddd:	e8 1e ce 0a 00       	call   0x10119c00
1006cde2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006cde8:	83 c4 18             	add    esp,0x18
1006cdeb:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1006cdee:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
1006cdf5:	00 
1006cdf6:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1006cdfd:	9f                   	lahf
1006cdfe:	f6 c4 44             	test   ah,0x44
1006ce01:	7a 0a                	jp     0x1006ce0d
1006ce03:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
1006ce0a:	00 00 00 
1006ce0d:	5e                   	pop    esi
1006ce0e:	8b e5                	mov    esp,ebp
1006ce10:	5d                   	pop    ebp
1006ce11:	c3                   	ret
