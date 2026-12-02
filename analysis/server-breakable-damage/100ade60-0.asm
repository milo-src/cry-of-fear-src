
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ade60 <.text+0xace60>:
100ade60:	55                   	push   ebp
100ade61:	8b ec                	mov    ebp,esp
100ade63:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100ade66:	f6 80 a4 01 00 00 80 	test   BYTE PTR [eax+0x1a4],0x80
100ade6d:	74 1d                	je     0x100ade8c
100ade6f:	ff 75 14             	push   DWORD PTR [ebp+0x14]
100ade72:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100ade77:	51                   	push   ecx
100ade78:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ade7d:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100ade80:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100ade83:	e8 68 fd ff ff       	call   0x100adbf0
100ade88:	5d                   	pop    ebp
100ade89:	c2 10 00             	ret    0x10
100ade8c:	b8 01 00 00 00       	mov    eax,0x1
100ade91:	5d                   	pop    ebp
100ade92:	c2 10 00             	ret    0x10
