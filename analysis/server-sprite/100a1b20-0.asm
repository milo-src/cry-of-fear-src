
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1b20 <.text+0xa0b20>:
100a1b20:	56                   	push   esi
100a1b21:	8b f1                	mov    esi,ecx
100a1b23:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1b26:	8b 91 d8 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d8]
100a1b2c:	85 d2                	test   edx,edx
100a1b2e:	74 71                	je     0x100a1ba1
100a1b30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a1b35:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a1b3b:	03 c2                	add    eax,edx
100a1b3d:	50                   	push   eax
100a1b3e:	6a 00                	push   0x0
100a1b40:	e8 4b 6a 07 00       	call   0x10118590
100a1b45:	83 c4 08             	add    esp,0x8
100a1b48:	85 c0                	test   eax,eax
100a1b4a:	0f 84 bc 00 00 00    	je     0x100a1c0c
100a1b50:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a1b53:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1b56:	53                   	push   ebx
100a1b57:	57                   	push   edi
100a1b58:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
100a1b5e:	f3 0f 2c 99 68 01 00 	cvttss2si ebx,DWORD PTR [ecx+0x168]
100a1b65:	00 
100a1b66:	85 ff                	test   edi,edi
100a1b68:	74 35                	je     0x100a1b9f
100a1b6a:	57                   	push   edi
100a1b6b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a1b71:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1b74:	83 c4 04             	add    esp,0x4
100a1b77:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
100a1b7d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1b80:	89 98 14 01 00 00    	mov    DWORD PTR [eax+0x114],ebx
100a1b86:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1b89:	89 b8 98 01 00 00    	mov    DWORD PTR [eax+0x198],edi
100a1b8f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1b92:	c7 80 08 01 00 00 0c 	mov    DWORD PTR [eax+0x108],0xc
100a1b99:	00 00 00 
100a1b9c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1b9f:	5f                   	pop    edi
100a1ba0:	5b                   	pop    ebx
100a1ba1:	c7 81 18 01 00 00 00 	mov    DWORD PTR [ecx+0x118],0x0
100a1ba8:	00 00 00 
100a1bab:	0f 57 c0             	xorps  xmm0,xmm0
100a1bae:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1bb1:	f3 0f 10 89 3c 01 00 	movss  xmm1,DWORD PTR [ecx+0x13c]
100a1bb8:	00 
100a1bb9:	0f 2e c8             	ucomiss xmm1,xmm0
100a1bbc:	9f                   	lahf
100a1bbd:	f6 c4 44             	test   ah,0x44
100a1bc0:	7b 11                	jnp    0x100a1bd3
100a1bc2:	f3 0f 10 86 e0 00 00 	movss  xmm0,DWORD PTR [esi+0xe0]
100a1bc9:	00 
100a1bca:	0f 2f 05 90 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1390
100a1bd1:	77 09                	ja     0x100a1bdc
100a1bd3:	f6 81 a4 01 00 00 02 	test   BYTE PTR [ecx+0x1a4],0x2
100a1bda:	74 26                	je     0x100a1c02
100a1bdc:	8b 06                	mov    eax,DWORD PTR [esi]
100a1bde:	51                   	push   ecx
100a1bdf:	8b ce                	mov    ecx,esi
100a1be1:	c7 46 78 10 26 09 10 	mov    DWORD PTR [esi+0x78],0x10092610
100a1be8:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a1bef:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a1bf2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a1bf7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1bfa:	8b 00                	mov    eax,DWORD PTR [eax]
100a1bfc:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
100a1c02:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
100a1c09:	00 00 00 
100a1c0c:	5e                   	pop    esi
100a1c0d:	c3                   	ret
