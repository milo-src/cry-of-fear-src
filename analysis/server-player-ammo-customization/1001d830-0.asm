
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001d830 <.text+0x1c830>:
1001d830:	55                   	push   ebp
1001d831:	8b ec                	mov    ebp,esp
1001d833:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001d836:	83 e8 80             	sub    eax,0xffffff80
1001d839:	56                   	push   esi
1001d83a:	50                   	push   eax
1001d83b:	e8 a0 4d ff ff       	call   0x100125e0
1001d840:	83 c4 04             	add    esp,0x4
1001d843:	8b f0                	mov    esi,eax
1001d845:	8b ce                	mov    ecx,esi
1001d847:	6a ff                	push   0xffffffff
1001d849:	e8 a2 55 0d 00       	call   0x100f2df0
1001d84e:	8b 16                	mov    edx,DWORD PTR [esi]
1001d850:	8b ce                	mov    ecx,esi
1001d852:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
1001d855:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001d858:	5e                   	pop    esi
1001d859:	83 88 18 01 00 00 20 	or     DWORD PTR [eax+0x118],0x20
1001d860:	5d                   	pop    ebp
1001d861:	c3                   	ret
