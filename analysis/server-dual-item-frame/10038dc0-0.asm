
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038dc0 <.text+0x37dc0>:
10038dc0:	55                   	push   ebp
10038dc1:	8b ec                	mov    ebp,esp
10038dc3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10038dc6:	85 c0                	test   eax,eax
10038dc8:	74 0f                	je     0x10038dd9
10038dca:	83 b8 24 06 00 00 00 	cmp    DWORD PTR [eax+0x624],0x0
10038dd1:	74 06                	je     0x10038dd9
10038dd3:	b0 01                	mov    al,0x1
10038dd5:	5d                   	pop    ebp
10038dd6:	c2 04 00             	ret    0x4
10038dd9:	32 c0                	xor    al,al
10038ddb:	5d                   	pop    ebp
10038ddc:	c2 04 00             	ret    0x4
