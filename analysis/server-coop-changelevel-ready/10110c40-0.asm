
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110c40 <.text+0x10fc40>:
10110c40:	56                   	push   esi
10110c41:	8b f1                	mov    esi,ecx
10110c43:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10110c46:	f3 0f 10 42 50       	movss  xmm0,DWORD PTR [edx+0x50]
10110c4b:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
10110c52:	9f                   	lahf
10110c53:	f6 c4 44             	test   ah,0x44
10110c56:	7a 24                	jp     0x10110c7c
10110c58:	f3 0f 10 42 54       	movss  xmm0,DWORD PTR [edx+0x54]
10110c5d:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
10110c64:	9f                   	lahf
10110c65:	f6 c4 44             	test   ah,0x44
10110c68:	7a 12                	jp     0x10110c7c
10110c6a:	f3 0f 10 42 58       	movss  xmm0,DWORD PTR [edx+0x58]
10110c6f:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
10110c76:	9f                   	lahf
10110c77:	f6 c4 44             	test   ah,0x44
10110c7a:	7b 0c                	jnp    0x10110c88
10110c7c:	52                   	push   edx
10110c7d:	e8 fe 1e ff ff       	call   0x10102b80
10110c82:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10110c85:	83 c4 04             	add    esp,0x4
10110c88:	c7 82 0c 01 00 00 01 	mov    DWORD PTR [edx+0x10c],0x1
10110c8f:	00 00 00 
10110c92:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110c95:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
10110c9c:	00 00 00 
10110c9f:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10110ca2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110ca7:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10110cad:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10110cb3:	51                   	push   ecx
10110cb4:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10110cba:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10110cc0:	8b 06                	mov    eax,DWORD PTR [esi]
10110cc2:	83 c4 04             	add    esp,0x4
10110cc5:	8b ce                	mov    ecx,esi
10110cc7:	c7 46 78 40 bb 10 10 	mov    DWORD PTR [esi+0x78],0x1010bb40
10110cce:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10110cd5:	ff 50 08             	call   DWORD PTR [eax+0x8]
10110cd8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110cdb:	83 c0 08             	add    eax,0x8
10110cde:	50                   	push   eax
10110cdf:	56                   	push   esi
10110ce0:	e8 fb 92 00 00       	call   0x10119fe0
10110ce5:	83 c4 08             	add    esp,0x8
10110ce8:	5e                   	pop    esi
10110ce9:	c3                   	ret
