
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002f080 <.text+0x2e080>:
1002f080:	55                   	push   ebp
1002f081:	8b ec                	mov    ebp,esp
1002f083:	56                   	push   esi
1002f084:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002f087:	85 f6                	test   esi,esi
1002f089:	74 20                	je     0x1002f0ab
1002f08b:	8b 06                	mov    eax,DWORD PTR [esi]
1002f08d:	8b ce                	mov    ecx,esi
1002f08f:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002f095:	85 c0                	test   eax,eax
1002f097:	74 12                	je     0x1002f0ab
1002f099:	6a 00                	push   0x0
1002f09b:	6a 02                	push   0x2
1002f09d:	68 f0 d6 1a 10       	push   0x101ad6f0
1002f0a2:	56                   	push   esi
1002f0a3:	e8 68 a7 0e 00       	call   0x10119810
1002f0a8:	83 c4 10             	add    esp,0x10
1002f0ab:	5e                   	pop    esi
1002f0ac:	5d                   	pop    ebp
1002f0ad:	c2 10 00             	ret    0x10
