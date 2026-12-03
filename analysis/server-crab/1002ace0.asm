
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ace0 <.text+0x29ce0>:
1002ace0:	56                   	push   esi
1002ace1:	8b f1                	mov    esi,ecx
1002ace3:	e8 98 4b 09 00       	call   0x100bf880
1002ace8:	8b d0                	mov    edx,eax
1002acea:	8b 86 14 02 00 00    	mov    eax,DWORD PTR [esi+0x214]
1002acf0:	83 f8 1e             	cmp    eax,0x1e
1002acf3:	75 1d                	jne    0x1002ad12
1002acf5:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1002acfb:	f3 0f 10 86 68 03 00 	movss  xmm0,DWORD PTR [esi+0x368]
1002ad02:	00 
1002ad03:	0f 2f 01             	comiss xmm0,DWORD PTR [ecx]
1002ad06:	72 36                	jb     0x1002ad3e
1002ad08:	81 ca 00 03 00 00    	or     edx,0x300
1002ad0e:	8b c2                	mov    eax,edx
1002ad10:	5e                   	pop    esi
1002ad11:	c3                   	ret
1002ad12:	83 f8 1a             	cmp    eax,0x1a
1002ad15:	74 05                	je     0x1002ad1c
1002ad17:	83 f8 1b             	cmp    eax,0x1b
1002ad1a:	75 22                	jne    0x1002ad3e
1002ad1c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ad21:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002ad25:	0f 2f 86 68 03 00 00 	comiss xmm0,DWORD PTR [esi+0x368]
1002ad2c:	76 10                	jbe    0x1002ad3e
1002ad2e:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
1002ad35:	10 
1002ad36:	f3 0f 11 86 68 03 00 	movss  DWORD PTR [esi+0x368],xmm0
1002ad3d:	00 
1002ad3e:	8b c2                	mov    eax,edx
1002ad40:	5e                   	pop    esi
1002ad41:	c3                   	ret
