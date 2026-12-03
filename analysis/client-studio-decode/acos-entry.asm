
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100f7c40 <.text+0xf6c40>:
100f7c40:	83 ec 08             	sub    esp,0x8
100f7c43:	0f ae 5c 24 04       	stmxcsr DWORD PTR [esp+0x4]
100f7c48:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
100f7c4c:	25 80 7f 00 00       	and    eax,0x7f80
100f7c51:	3d 80 1f 00 00       	cmp    eax,0x1f80
100f7c56:	0f 85 ed 04 00 00    	jne    0x100f8149
100f7c5c:	d9 3c 24             	fnstcw WORD PTR [esp]
100f7c5f:	66 8b 04 24          	mov    ax,WORD PTR [esp]
100f7c63:	66 83 e0 7f          	and    ax,0x7f
100f7c67:	66 83 f8 7f          	cmp    ax,0x7f
100f7c6b:	0f 85 d8 04 00 00    	jne    0x100f8149
