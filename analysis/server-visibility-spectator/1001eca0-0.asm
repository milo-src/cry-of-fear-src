
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001eca0 <.text+0x1dca0>:
1001eca0:	55                   	push   ebp
1001eca1:	8b ec                	mov    ebp,esp
1001eca3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001eca6:	85 c0                	test   eax,eax
1001eca8:	74 0d                	je     0x1001ecb7
1001ecaa:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1001ecad:	85 c9                	test   ecx,ecx
1001ecaf:	74 06                	je     0x1001ecb7
1001ecb1:	5d                   	pop    ebp
1001ecb2:	e9 19 1e 0e 00       	jmp    0x10100ad0
1001ecb7:	5d                   	pop    ebp
1001ecb8:	c3                   	ret
