
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3290 <.text+0xc2290>:
100c3290:	55                   	push   ebp
100c3291:	8b ec                	mov    ebp,esp
100c3293:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100c3296:	8b 02                	mov    eax,DWORD PTR [edx]
100c3298:	83 c0 dc             	add    eax,0xffffffdc
100c329b:	83 f8 01             	cmp    eax,0x1
100c329e:	77 34                	ja     0x100c32d4
100c32a0:	83 b9 f8 00 00 00 00 	cmp    DWORD PTR [ecx+0xf8],0x0
100c32a7:	74 27                	je     0x100c32d0
100c32a9:	f7 81 80 01 00 00 00 	test   DWORD PTR [ecx+0x180],0x40000000
100c32b0:	00 00 40 
100c32b3:	75 0a                	jne    0x100c32bf
100c32b5:	c7 81 2c 02 00 00 04 	mov    DWORD PTR [ecx+0x22c],0x4
100c32bc:	00 00 00 
100c32bf:	c7 41 7c 00 00 00 00 	mov    DWORD PTR [ecx+0x7c],0x0
100c32c6:	c7 81 18 02 00 00 01 	mov    DWORD PTR [ecx+0x218],0x1
100c32cd:	00 00 00 
100c32d0:	5d                   	pop    ebp
100c32d1:	c2 04 00             	ret    0x4
100c32d4:	89 55 08             	mov    DWORD PTR [ebp+0x8],edx
100c32d7:	5d                   	pop    ebp
100c32d8:	e9 13 80 f4 ff       	jmp    0x1000b2f0
