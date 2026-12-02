
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ee00 <.text+0x6de00>:
1006ee00:	55                   	push   ebp
1006ee01:	8b ec                	mov    ebp,esp
1006ee03:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1006ee06:	56                   	push   esi
1006ee07:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006ee0e:	00 
1006ee0f:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1006ee16:	9f                   	lahf
1006ee17:	f6 c4 44             	test   ah,0x44
1006ee1a:	7a 09                	jp     0x1006ee25
1006ee1c:	83 b9 84 03 00 00 03 	cmp    DWORD PTR [ecx+0x384],0x3
1006ee23:	75 51                	jne    0x1006ee76
1006ee25:	f3 0f 10 05 04 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f04
1006ee2c:	10 
1006ee2d:	0f 2f 45 0c          	comiss xmm0,DWORD PTR [ebp+0xc]
1006ee31:	72 43                	jb     0x1006ee76
1006ee33:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1006ee38:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006ee3b:	66 0f 2f 05 58 1e 1a 	comisd xmm0,QWORD PTR ds:0x101a1e58
1006ee42:	10 
1006ee43:	72 31                	jb     0x1006ee76
1006ee45:	8d b1 84 01 00 00    	lea    esi,[ecx+0x184]
1006ee4b:	8b ce                	mov    ecx,esi
1006ee4d:	e8 2e 89 fa ff       	call   0x10017780
1006ee52:	85 c0                	test   eax,eax
1006ee54:	74 20                	je     0x1006ee76
1006ee56:	8b ce                	mov    ecx,esi
1006ee58:	e8 43 89 fa ff       	call   0x100177a0
1006ee5d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006ee60:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
1006ee67:	02 00 00 
1006ee6a:	74 0a                	je     0x1006ee76
1006ee6c:	b8 01 00 00 00       	mov    eax,0x1
1006ee71:	5e                   	pop    esi
1006ee72:	5d                   	pop    ebp
1006ee73:	c2 08 00             	ret    0x8
1006ee76:	33 c0                	xor    eax,eax
1006ee78:	5e                   	pop    esi
1006ee79:	5d                   	pop    ebp
1006ee7a:	c2 08 00             	ret    0x8
