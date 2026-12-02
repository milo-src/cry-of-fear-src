
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ef7b2 <.text+0xee7b2>:
100ef7b2:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
100ef7b8:	85 c9                	test   ecx,ecx
100ef7ba:	74 05                	je     0x100ef7c1
100ef7bc:	e8 8f c3 02 00       	call   0x1011bb50
100ef7c1:	8a 86 78 22 00 00    	mov    al,BYTE PTR [esi+0x2278]
100ef7c7:	3a 05 89 64 22 10    	cmp    al,BYTE PTR ds:0x10226489
100ef7cd:	74 0b                	je     0x100ef7da
100ef7cf:	a2 89 64 22 10       	mov    ds:0x10226489,al
100ef7d4:	8a 86 78 22 00 00    	mov    al,BYTE PTR [esi+0x2278]
100ef7da:	84 c0                	test   al,al
100ef7dc:	74 22                	je     0x100ef800
100ef7de:	80 be 80 22 00 00 00 	cmp    BYTE PTR [esi+0x2280],0x0
100ef7e5:	75 19                	jne    0x100ef800
100ef7e7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ef7ec:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100ef7f0:	0f 2f 86 70 22 00 00 	comiss xmm0,DWORD PTR [esi+0x2270]
100ef7f7:	76 07                	jbe    0x100ef800
100ef7f9:	8b ce                	mov    ecx,esi
100ef7fb:	e8 a0 9a 00 00       	call   0x100f92a0
