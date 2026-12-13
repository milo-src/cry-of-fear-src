
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006ebc0 <.text+0x6dbc0>:
1006ebc0:	55                   	push   ebp
1006ebc1:	8b ec                	mov    ebp,esp
1006ebc3:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
1006ebc9:	85 c9                	test   ecx,ecx
1006ebcb:	74 10                	je     0x1006ebdd
1006ebcd:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1006ebd0:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1006ebd3:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1006ebd6:	e8 a5 b2 03 00       	call   0x100a9e80
1006ebdb:	5d                   	pop    ebp
1006ebdc:	c3                   	ret
1006ebdd:	33 c0                	xor    eax,eax
1006ebdf:	5d                   	pop    ebp
1006ebe0:	c3                   	ret
