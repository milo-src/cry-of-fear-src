
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028b90 <.text+0x27b90>:
10028b90:	56                   	push   esi
10028b91:	8b f1                	mov    esi,ecx
10028b93:	8b 06                	mov    eax,DWORD PTR [esi]
10028b95:	ff 50 30             	call   DWORD PTR [eax+0x30]
10028b98:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028b9b:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
10028ba2:	00 00 00 
10028ba5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028ba8:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10028baf:	00 00 00 
10028bb2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028bb5:	83 c0 08             	add    eax,0x8
10028bb8:	50                   	push   eax
10028bb9:	56                   	push   esi
10028bba:	e8 21 14 0f 00       	call   0x10119fe0
10028bbf:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028bc2:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
10028bc8:	50                   	push   eax
10028bc9:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
10028bcf:	50                   	push   eax
10028bd0:	51                   	push   ecx
10028bd1:	e8 5a 14 0f 00       	call   0x1011a030
10028bd6:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10028bd9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028bde:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10028be4:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10028bea:	51                   	push   ecx
10028beb:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10028bf1:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10028bf7:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
10028bfe:	00 
10028bff:	83 c4 1c             	add    esp,0x1c
10028c02:	0f 57 c9             	xorps  xmm1,xmm1
10028c05:	c7 86 80 01 00 00 00 	mov    DWORD PTR [esi+0x180],0x0
10028c0c:	00 00 00 
10028c0f:	0f 2e c1             	ucomiss xmm0,xmm1
10028c12:	9f                   	lahf
10028c13:	f6 c4 44             	test   ah,0x44
10028c16:	7a 0a                	jp     0x10028c22
10028c18:	c7 86 84 01 00 00 00 	mov    DWORD PTR [esi+0x184],0x40000000
10028c1f:	00 00 40 
10028c22:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028c25:	5e                   	pop    esi
10028c26:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10028c2d:	00 00 00 
10028c30:	c3                   	ret
