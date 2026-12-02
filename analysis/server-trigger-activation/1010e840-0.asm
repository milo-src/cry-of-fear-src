
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010e840 <.text+0x10d840>:
1010e840:	55                   	push   ebp
1010e841:	8b ec                	mov    ebp,esp
1010e843:	56                   	push   esi
1010e844:	57                   	push   edi
1010e845:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010e848:	8b f1                	mov    esi,ecx
1010e84a:	ff 77 04             	push   DWORD PTR [edi+0x4]
1010e84d:	e8 ee b3 ff ff       	call   0x10109c40
1010e852:	85 c0                	test   eax,eax
1010e854:	74 08                	je     0x1010e85e
1010e856:	57                   	push   edi
1010e857:	8b ce                	mov    ecx,esi
1010e859:	e8 62 a3 ff ff       	call   0x10108bc0
1010e85e:	5f                   	pop    edi
1010e85f:	5e                   	pop    esi
1010e860:	5d                   	pop    ebp
1010e861:	c2 04 00             	ret    0x4
