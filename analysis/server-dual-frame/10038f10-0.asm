
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038f10 <.text+0x37f10>:
10038f10:	55                   	push   ebp
10038f11:	8b ec                	mov    ebp,esp
10038f13:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10038f16:	85 c9                	test   ecx,ecx
10038f18:	74 0f                	je     0x10038f29
10038f1a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10038f1d:	50                   	push   eax
10038f1e:	89 81 18 04 00 00    	mov    DWORD PTR [ecx+0x418],eax
10038f24:	e8 97 5f 0a 00       	call   0x100deec0
10038f29:	5d                   	pop    ebp
10038f2a:	c2 08 00             	ret    0x8
