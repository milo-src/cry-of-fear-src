
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038f40 <.text+0x37f40>:
10038f40:	55                   	push   ebp
10038f41:	8b ec                	mov    ebp,esp
10038f43:	8b d1                	mov    edx,ecx
10038f45:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10038f48:	85 c9                	test   ecx,ecx
10038f4a:	74 0f                	je     0x10038f5b
10038f4c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10038f4f:	50                   	push   eax
10038f50:	89 82 28 01 00 00    	mov    DWORD PTR [edx+0x128],eax
10038f56:	e8 b5 9e 0b 00       	call   0x100f2e10
10038f5b:	5d                   	pop    ebp
10038f5c:	c2 08 00             	ret    0x8
