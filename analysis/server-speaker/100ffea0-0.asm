
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ffea0 <.text+0xfeea0>:
100ffea0:	55                   	push   ebp
100ffea1:	8b ec                	mov    ebp,esp
100ffea3:	f3 0f 10 41 58       	movss  xmm0,DWORD PTR [ecx+0x58]
100ffea8:	33 d2                	xor    edx,edx
100ffeaa:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
100ffeb1:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100ffeb4:	0f 97 c2             	seta   dl
100ffeb7:	83 f8 03             	cmp    eax,0x3
100ffeba:	74 0d                	je     0x100ffec9
100ffebc:	85 d2                	test   edx,edx
100ffebe:	74 16                	je     0x100ffed6
100ffec0:	83 f8 01             	cmp    eax,0x1
100ffec3:	74 22                	je     0x100ffee7
100ffec5:	85 c0                	test   eax,eax
100ffec7:	74 04                	je     0x100ffecd
100ffec9:	85 d2                	test   edx,edx
100ffecb:	74 0d                	je     0x100ffeda
100ffecd:	e8 fe 7b f1 ff       	call   0x10017ad0
100ffed2:	5d                   	pop    ebp
100ffed3:	c2 10 00             	ret    0x10
100ffed6:	85 c0                	test   eax,eax
100ffed8:	74 0d                	je     0x100ffee7
100ffeda:	8b 01                	mov    eax,DWORD PTR [ecx]
100ffedc:	51                   	push   ecx
100ffedd:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ffee4:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ffee7:	5d                   	pop    ebp
100ffee8:	c2 10 00             	ret    0x10
