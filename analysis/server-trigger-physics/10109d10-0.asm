
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109d10 <.text+0x108d10>:
10109d10:	55                   	push   ebp
10109d11:	8b ec                	mov    ebp,esp
10109d13:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10109d16:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
10109d19:	8b 82 08 01 00 00    	mov    eax,DWORD PTR [edx+0x108]
10109d1f:	83 f8 0b             	cmp    eax,0xb
10109d22:	74 11                	je     0x10109d35
10109d24:	83 f8 0a             	cmp    eax,0xa
10109d27:	74 0c                	je     0x10109d35
10109d29:	8b 81 dc 00 00 00    	mov    eax,DWORD PTR [ecx+0xdc]
10109d2f:	89 82 20 01 00 00    	mov    DWORD PTR [edx+0x120],eax
10109d35:	5d                   	pop    ebp
10109d36:	c2 04 00             	ret    0x4
