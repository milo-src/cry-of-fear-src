
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001ec80 <.text+0x1dc80>:
1001ec80:	55                   	push   ebp
1001ec81:	8b ec                	mov    ebp,esp
1001ec83:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001ec86:	85 c0                	test   eax,eax
1001ec88:	74 0d                	je     0x1001ec97
1001ec8a:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1001ec8d:	85 c9                	test   ecx,ecx
1001ec8f:	74 06                	je     0x1001ec97
1001ec91:	5d                   	pop    ebp
1001ec92:	e9 09 1e 0e 00       	jmp    0x10100aa0
1001ec97:	5d                   	pop    ebp
1001ec98:	c3                   	ret
