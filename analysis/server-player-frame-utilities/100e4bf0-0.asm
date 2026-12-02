
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e4bf0 <.text+0xe3bf0>:
100e4bf0:	55                   	push   ebp
100e4bf1:	8b ec                	mov    ebp,esp
100e4bf3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100e4bf6:	48                   	dec    eax
100e4bf7:	83 f8 0c             	cmp    eax,0xc
100e4bfa:	77 14                	ja     0x100e4c10
100e4bfc:	0f b6 80 20 4c 0e 10 	movzx  eax,BYTE PTR [eax+0x100e4c20]
100e4c03:	ff 24 85 18 4c 0e 10 	jmp    DWORD PTR [eax*4+0x100e4c18]
100e4c0a:	b0 01                	mov    al,0x1
100e4c0c:	5d                   	pop    ebp
100e4c0d:	c2 04 00             	ret    0x4
100e4c10:	32 c0                	xor    al,al
100e4c12:	5d                   	pop    ebp
100e4c13:	c2 04 00             	ret    0x4
