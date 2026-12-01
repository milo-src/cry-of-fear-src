
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008b0b0 <.text+0x8a0b0>:
1008b0b0:	55                   	push   ebp
1008b0b1:	8b ec                	mov    ebp,esp
1008b0b3:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
1008b0ba:	b9 70 ec 1b 10       	mov    ecx,0x101bec70
1008b0bf:	b8 58 ec 1b 10       	mov    eax,0x101bec58
1008b0c4:	0f 45 c1             	cmovne eax,ecx
1008b0c7:	50                   	push   eax
1008b0c8:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1008b0cb:	e8 10 00 00 00       	call   0x1008b0e0
1008b0d0:	83 c4 08             	add    esp,0x8
1008b0d3:	5d                   	pop    ebp
1008b0d4:	c3                   	ret
