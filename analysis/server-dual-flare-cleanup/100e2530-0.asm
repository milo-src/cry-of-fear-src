
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e2530 <.text+0xe1530>:
100e2530:	33 c0                	xor    eax,eax
100e2532:	81 c1 14 25 00 00    	add    ecx,0x2514
100e2538:	8b 11                	mov    edx,DWORD PTR [ecx]
100e253a:	85 d2                	test   edx,edx
100e253c:	74 09                	je     0x100e2547
100e253e:	83 ba 68 01 00 00 11 	cmp    DWORD PTR [edx+0x168],0x11
100e2545:	75 0c                	jne    0x100e2553
100e2547:	40                   	inc    eax
100e2548:	83 c1 04             	add    ecx,0x4
100e254b:	83 f8 06             	cmp    eax,0x6
100e254e:	7c e8                	jl     0x100e2538
100e2550:	33 c0                	xor    eax,eax
100e2552:	c3                   	ret
100e2553:	b8 01 00 00 00       	mov    eax,0x1
100e2558:	c3                   	ret
