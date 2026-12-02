
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027cc0 <.text+0x26cc0>:
10027cc0:	56                   	push   esi
10027cc1:	8b f1                	mov    esi,ecx
10027cc3:	e8 b8 7b 09 00       	call   0x100bf880
10027cc8:	8b d0                	mov    edx,eax
10027cca:	8b 86 14 02 00 00    	mov    eax,DWORD PTR [esi+0x214]
10027cd0:	83 f8 1e             	cmp    eax,0x1e
10027cd3:	75 1d                	jne    0x10027cf2
10027cd5:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10027cdb:	f3 0f 10 86 78 03 00 	movss  xmm0,DWORD PTR [esi+0x378]
10027ce2:	00 
10027ce3:	0f 2f 01             	comiss xmm0,DWORD PTR [ecx]
10027ce6:	72 06                	jb     0x10027cee
10027ce8:	81 ca 00 03 00 00    	or     edx,0x300
10027cee:	8b c2                	mov    eax,edx
10027cf0:	5e                   	pop    esi
10027cf1:	c3                   	ret
10027cf2:	83 f8 1a             	cmp    eax,0x1a
10027cf5:	75 f7                	jne    0x10027cee
10027cf7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027cfc:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10027d00:	8b c2                	mov    eax,edx
10027d02:	0f 2f 86 78 03 00 00 	comiss xmm0,DWORD PTR [esi+0x378]
10027d09:	76 e5                	jbe    0x10027cf0
10027d0b:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10027d12:	10 
10027d13:	f3 0f 11 86 78 03 00 	movss  DWORD PTR [esi+0x378],xmm0
10027d1a:	00 
10027d1b:	5e                   	pop    esi
10027d1c:	c3                   	ret
