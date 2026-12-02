
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10012370 <.text+0x11370>:
10012370:	55                   	push   ebp
10012371:	8b ec                	mov    ebp,esp
10012373:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
10012377:	56                   	push   esi
10012378:	8b f1                	mov    esi,ecx
1001237a:	74 14                	je     0x10012390
1001237c:	8b 06                	mov    eax,DWORD PTR [esi]
1001237e:	51                   	push   ecx
1001237f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10012386:	ff 50 08             	call   DWORD PTR [eax+0x8]
10012389:	c7 46 78 c0 0c 01 10 	mov    DWORD PTR [esi+0x78],0x10010cc0
10012390:	5e                   	pop    esi
10012391:	5d                   	pop    ebp
10012392:	c2 10 00             	ret    0x10
