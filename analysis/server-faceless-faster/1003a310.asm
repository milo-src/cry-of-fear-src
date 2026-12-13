
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a310 <.text+0x39310>:
1003a310:	56                   	push   esi
1003a311:	8b f1                	mov    esi,ecx
1003a313:	e8 68 55 08 00       	call   0x100bf880
1003a318:	8b d0                	mov    edx,eax
1003a31a:	8b 86 14 02 00 00    	mov    eax,DWORD PTR [esi+0x214]
1003a320:	83 f8 1e             	cmp    eax,0x1e
1003a323:	75 1d                	jne    0x1003a342
1003a325:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1003a32b:	f3 0f 10 86 68 03 00 	movss  xmm0,DWORD PTR [esi+0x368]
1003a332:	00 
1003a333:	0f 2f 01             	comiss xmm0,DWORD PTR [ecx]
1003a336:	72 36                	jb     0x1003a36e
1003a338:	81 ca 00 03 00 00    	or     edx,0x300
1003a33e:	8b c2                	mov    eax,edx
1003a340:	5e                   	pop    esi
1003a341:	c3                   	ret
1003a342:	83 f8 1a             	cmp    eax,0x1a
1003a345:	74 05                	je     0x1003a34c
1003a347:	83 f8 1b             	cmp    eax,0x1b
1003a34a:	75 22                	jne    0x1003a36e
1003a34c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a351:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003a355:	0f 2f 86 68 03 00 00 	comiss xmm0,DWORD PTR [esi+0x368]
1003a35c:	76 10                	jbe    0x1003a36e
1003a35e:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
1003a365:	10 
1003a366:	f3 0f 11 86 68 03 00 	movss  DWORD PTR [esi+0x368],xmm0
1003a36d:	00 
1003a36e:	8b c2                	mov    eax,edx
1003a370:	5e                   	pop    esi
1003a371:	c3                   	ret
