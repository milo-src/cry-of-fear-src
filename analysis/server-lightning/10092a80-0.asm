
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092a80 <.text+0x91a80>:
10092a80:	56                   	push   esi
10092a81:	8b f1                	mov    esi,ecx
10092a83:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092a86:	c7 80 10 01 00 00 00 	mov    DWORD PTR [eax+0x110],0x0
10092a8d:	00 00 00 
10092a90:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092a93:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10092a9a:	00 00 00 
10092a9d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092aa0:	c7 80 4c 01 00 00 00 	mov    DWORD PTR [eax+0x14c],0x0
10092aa7:	00 00 00 
10092aaa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092aad:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x20000000
10092ab4:	00 00 20 
10092ab7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10092aba:	8b 86 04 01 00 00    	mov    eax,DWORD PTR [esi+0x104]
10092ac0:	89 81 b8 00 00 00    	mov    DWORD PTR [ecx+0xb8],eax
10092ac6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10092ac9:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10092acf:	89 81 b4 00 00 00    	mov    DWORD PTR [ecx+0xb4],eax
10092ad5:	8b ce                	mov    ecx,esi
10092ad7:	e8 54 fe ff ff       	call   0x10092930
10092adc:	66 0f 6e 86 ec 00 00 	movd   xmm0,DWORD PTR [esi+0xec]
10092ae3:	00 
10092ae4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092ae7:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10092aea:	f3 0f 11 80 48 01 00 	movss  DWORD PTR [eax+0x148],xmm0
10092af1:	00 
10092af2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10092af5:	8b 86 f0 00 00 00    	mov    eax,DWORD PTR [esi+0xf0]
10092afb:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10092b01:	66 0f 6e 86 08 01 00 	movd   xmm0,DWORD PTR [esi+0x108]
10092b08:	00 
10092b09:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092b0c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10092b0f:	f3 0f 11 80 34 01 00 	movss  DWORD PTR [eax+0x134],xmm0
10092b16:	00 
10092b17:	66 0f 6e 86 f8 00 00 	movd   xmm0,DWORD PTR [esi+0xf8]
10092b1e:	00 
10092b1f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10092b22:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10092b25:	f3 0f 11 80 38 01 00 	movss  DWORD PTR [eax+0x138],xmm0
10092b2c:	00 
10092b2d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10092b30:	5e                   	pop    esi
10092b31:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
10092b37:	84 c0                	test   al,al
10092b39:	79 13                	jns    0x10092b4e
10092b3b:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
10092b41:	83 e0 0f             	and    eax,0xf
10092b44:	83 c8 40             	or     eax,0x40
10092b47:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10092b4d:	c3                   	ret
10092b4e:	a9 00 01 00 00       	test   eax,0x100
10092b53:	74 15                	je     0x10092b6a
10092b55:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
10092b5b:	83 e0 0f             	and    eax,0xf
10092b5e:	0d 80 00 00 00       	or     eax,0x80
10092b63:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10092b69:	c3                   	ret
10092b6a:	a9 00 02 00 00       	test   eax,0x200
10092b6f:	74 12                	je     0x10092b83
10092b71:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
10092b77:	83 e0 0f             	and    eax,0xf
10092b7a:	83 c8 20             	or     eax,0x20
10092b7d:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10092b83:	c3                   	ret
