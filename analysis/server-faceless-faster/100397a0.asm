
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100397a0 <.text+0x387a0>:
100397a0:	56                   	push   esi
100397a1:	8b f1                	mov    esi,ecx
100397a3:	e8 d8 60 08 00       	call   0x100bf880
100397a8:	8b d0                	mov    edx,eax
100397aa:	8b 86 14 02 00 00    	mov    eax,DWORD PTR [esi+0x214]
100397b0:	83 f8 1e             	cmp    eax,0x1e
100397b3:	75 1d                	jne    0x100397d2
100397b5:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100397bb:	f3 0f 10 86 68 03 00 	movss  xmm0,DWORD PTR [esi+0x368]
100397c2:	00 
100397c3:	0f 2f 01             	comiss xmm0,DWORD PTR [ecx]
100397c6:	72 36                	jb     0x100397fe
100397c8:	81 ca 00 03 00 00    	or     edx,0x300
100397ce:	8b c2                	mov    eax,edx
100397d0:	5e                   	pop    esi
100397d1:	c3                   	ret
100397d2:	83 f8 1a             	cmp    eax,0x1a
100397d5:	74 05                	je     0x100397dc
100397d7:	83 f8 1b             	cmp    eax,0x1b
100397da:	75 22                	jne    0x100397fe
100397dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100397e1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100397e5:	0f 2f 86 68 03 00 00 	comiss xmm0,DWORD PTR [esi+0x368]
100397ec:	76 10                	jbe    0x100397fe
100397ee:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
100397f5:	10 
100397f6:	f3 0f 11 86 68 03 00 	movss  DWORD PTR [esi+0x368],xmm0
100397fd:	00 
100397fe:	8b c2                	mov    eax,edx
10039800:	5e                   	pop    esi
10039801:	c3                   	ret
