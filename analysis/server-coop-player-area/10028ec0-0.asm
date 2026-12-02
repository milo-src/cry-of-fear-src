
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028ec0 <.text+0x27ec0>:
10028ec0:	56                   	push   esi
10028ec1:	8b f1                	mov    esi,ecx
10028ec3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028ec6:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
10028ecd:	00 00 00 
10028ed0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028ed3:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10028eda:	00 00 00 
10028edd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028ee0:	83 c0 08             	add    eax,0x8
10028ee3:	50                   	push   eax
10028ee4:	56                   	push   esi
10028ee5:	e8 f6 10 0f 00       	call   0x10119fe0
10028eea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028eed:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
10028ef3:	50                   	push   eax
10028ef4:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
10028efa:	50                   	push   eax
10028efb:	51                   	push   ecx
10028efc:	e8 2f 11 0f 00       	call   0x1011a030
10028f01:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10028f04:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028f09:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10028f0f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10028f15:	51                   	push   ecx
10028f16:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10028f1c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10028f22:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
10028f29:	00 
10028f2a:	83 c4 1c             	add    esp,0x1c
10028f2d:	0f 57 c9             	xorps  xmm1,xmm1
10028f30:	c7 86 80 01 00 00 00 	mov    DWORD PTR [esi+0x180],0x0
10028f37:	00 00 00 
10028f3a:	0f 2e c1             	ucomiss xmm0,xmm1
10028f3d:	9f                   	lahf
10028f3e:	f6 c4 44             	test   ah,0x44
10028f41:	7a 0a                	jp     0x10028f4d
10028f43:	c7 86 84 01 00 00 00 	mov    DWORD PTR [esi+0x184],0x40000000
10028f4a:	00 00 40 
10028f4d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028f50:	5e                   	pop    esi
10028f51:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10028f58:	00 00 00 
10028f5b:	c3                   	ret
