
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f2df0 <.text+0xf1df0>:
100f2df0:	55                   	push   ebp
100f2df1:	8b ec                	mov    ebp,esp
100f2df3:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100f2df6:	56                   	push   esi
100f2df7:	83 ce ff             	or     esi,0xffffffff
100f2dfa:	8d 42 ff             	lea    eax,[edx-0x1]
100f2dfd:	83 f8 06             	cmp    eax,0x6
100f2e00:	0f 47 d6             	cmova  edx,esi
100f2e03:	89 91 60 26 00 00    	mov    DWORD PTR [ecx+0x2660],edx
100f2e09:	5e                   	pop    esi
100f2e0a:	5d                   	pop    ebp
100f2e0b:	c2 04 00             	ret    0x4
