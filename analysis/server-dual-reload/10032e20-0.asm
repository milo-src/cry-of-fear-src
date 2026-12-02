
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032e20 <.text+0x31e20>:
10032e20:	55                   	push   ebp
10032e21:	8b ec                	mov    ebp,esp
10032e23:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10032e26:	48                   	dec    eax
10032e27:	83 f8 14             	cmp    eax,0x14
10032e2a:	77 12                	ja     0x10032e3e
10032e2c:	0f b6 80 50 2e 03 10 	movzx  eax,BYTE PTR [eax+0x10032e50]
10032e33:	ff 24 85 44 2e 03 10 	jmp    DWORD PTR [eax*4+0x10032e44]
10032e3a:	b0 01                	mov    al,0x1
10032e3c:	5d                   	pop    ebp
10032e3d:	c3                   	ret
10032e3e:	32 c0                	xor    al,al
10032e40:	5d                   	pop    ebp
10032e41:	c3                   	ret
