
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1016d8cb <.text+0x16c8cb>:
1016d8cb:	8b ff                	mov    edi,edi
1016d8cd:	55                   	push   ebp
1016d8ce:	8b ec                	mov    ebp,esp
1016d8d0:	83 3d 78 2e 23 10 00 	cmp    DWORD PTR ds:0x10232e78,0x0
1016d8d7:	74 10                	je     0x1016d8e9
1016d8d9:	6a 00                	push   0x0
1016d8db:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1016d8de:	e8 b9 fd ff ff       	call   0x1016d69c
1016d8e3:	59                   	pop    ecx
1016d8e4:	59                   	pop    ecx
1016d8e5:	8b c8                	mov    ecx,eax
1016d8e7:	eb 0e                	jmp    0x1016d8f7
1016d8e9:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1016d8ec:	8d 41 bf             	lea    eax,[ecx-0x41]
1016d8ef:	83 f8 19             	cmp    eax,0x19
1016d8f2:	77 03                	ja     0x1016d8f7
1016d8f4:	83 c1 20             	add    ecx,0x20
1016d8f7:	8b c1                	mov    eax,ecx
1016d8f9:	5d                   	pop    ebp
1016d8fa:	c3                   	ret
