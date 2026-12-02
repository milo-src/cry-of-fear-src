
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001ecc0 <.text+0x1dcc0>:
1001ecc0:	55                   	push   ebp
1001ecc1:	8b ec                	mov    ebp,esp
1001ecc3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001ecc6:	85 c0                	test   eax,eax
1001ecc8:	74 0d                	je     0x1001ecd7
1001ecca:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1001eccd:	85 c9                	test   ecx,ecx
1001eccf:	74 06                	je     0x1001ecd7
1001ecd1:	5d                   	pop    ebp
1001ecd2:	e9 f9 1e 0e 00       	jmp    0x10100bd0
1001ecd7:	5d                   	pop    ebp
1001ecd8:	c3                   	ret
