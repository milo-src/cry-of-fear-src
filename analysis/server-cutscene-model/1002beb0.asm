
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002beb0 <.text+0x2aeb0>:
1002beb0:	55                   	push   ebp
1002beb1:	8b ec                	mov    ebp,esp
1002beb3:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1002beb7:	56                   	push   esi
1002beb8:	8b f1                	mov    esi,ecx
1002beba:	74 14                	je     0x1002bed0
1002bebc:	8b 06                	mov    eax,DWORD PTR [esi]
1002bebe:	51                   	push   ecx
1002bebf:	c7 04 24 cd cc 4c 3d 	mov    DWORD PTR [esp],0x3d4ccccd
1002bec6:	ff 50 08             	call   DWORD PTR [eax+0x8]
1002bec9:	c7 46 78 00 c1 02 10 	mov    DWORD PTR [esi+0x78],0x1002c100
1002bed0:	5e                   	pop    esi
1002bed1:	5d                   	pop    ebp
1002bed2:	c2 10 00             	ret    0x10
