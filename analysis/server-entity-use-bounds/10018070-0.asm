
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018070 <.text+0x17070>:
10018070:	55                   	push   ebp
10018071:	8b ec                	mov    ebp,esp
10018073:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10018076:	89 01                	mov    DWORD PTR [ecx],eax
10018078:	85 c0                	test   eax,eax
1001807a:	74 06                	je     0x10018082
1001807c:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
1001807f:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
10018082:	5d                   	pop    ebp
10018083:	c2 04 00             	ret    0x4
