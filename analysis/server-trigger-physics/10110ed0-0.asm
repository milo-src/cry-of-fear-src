
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110ed0 <.text+0x10fed0>:
10110ed0:	56                   	push   esi
10110ed1:	8b f1                	mov    esi,ecx
10110ed3:	ff 76 04             	push   DWORD PTR [esi+0x4]
10110ed6:	e8 a5 1c ff ff       	call   0x10102b80
10110edb:	83 c4 04             	add    esp,0x4
10110ede:	8b ce                	mov    ecx,esi
10110ee0:	e8 9b ab ff ff       	call   0x1010ba80
10110ee5:	8b ce                	mov    ecx,esi
10110ee7:	e8 e4 6b f0 ff       	call   0x10017ad0
10110eec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110eef:	c7 80 fc 01 00 00 00 	mov    DWORD PTR [eax+0x1fc],0x43480000
10110ef6:	00 48 43 
10110ef9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110efc:	c7 86 50 01 00 00 00 	mov    DWORD PTR [esi+0x150],0x43160000
10110f03:	00 16 43 
10110f06:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
10110f0d:	74 24                	je     0x10110f33
10110f0f:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10110f16:	00 00 00 
10110f19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110f1c:	83 c0 08             	add    eax,0x8
10110f1f:	50                   	push   eax
10110f20:	56                   	push   esi
10110f21:	e8 ba 90 00 00       	call   0x10119fe0
10110f26:	83 c4 08             	add    esp,0x8
10110f29:	c7 86 80 00 00 00 60 	mov    DWORD PTR [esi+0x80],0x10112f60
10110f30:	2f 11 10 
10110f33:	5e                   	pop    esi
10110f34:	c3                   	ret
