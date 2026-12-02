
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f0f60 <.text+0xeff60>:
100f0f60:	55                   	push   ebp
100f0f61:	8b ec                	mov    ebp,esp
100f0f63:	56                   	push   esi
100f0f64:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100f0f67:	57                   	push   edi
100f0f68:	8b f9                	mov    edi,ecx
100f0f6a:	83 fe fd             	cmp    esi,0xfffffffd
100f0f6d:	74 28                	je     0x100f0f97
100f0f6f:	83 fe ff             	cmp    esi,0xffffffff
100f0f72:	74 23                	je     0x100f0f97
100f0f74:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100f0f77:	e8 e4 ee fe ff       	call   0x100dfe60
100f0f7c:	83 c4 04             	add    esp,0x4
100f0f7f:	85 f6                	test   esi,esi
100f0f81:	7e 09                	jle    0x100f0f8c
100f0f83:	29 b4 87 40 25 00 00 	sub    DWORD PTR [edi+eax*4+0x2540],esi
100f0f8a:	79 0b                	jns    0x100f0f97
100f0f8c:	c7 84 87 40 25 00 00 	mov    DWORD PTR [edi+eax*4+0x2540],0x0
100f0f93:	00 00 00 00 
100f0f97:	5f                   	pop    edi
100f0f98:	5e                   	pop    esi
100f0f99:	5d                   	pop    ebp
100f0f9a:	c2 08 00             	ret    0x8
