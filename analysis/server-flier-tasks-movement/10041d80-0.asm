
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041d80 <.text+0x40d80>:
10041d80:	55                   	push   ebp
10041d81:	8b ec                	mov    ebp,esp
10041d83:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
10041d8a:	10 
10041d8b:	33 c0                	xor    eax,eax
10041d8d:	0f 2f 45 08          	comiss xmm0,DWORD PTR [ebp+0x8]
10041d91:	0f 93 c0             	setae  al
10041d94:	5d                   	pop    ebp
10041d95:	c2 04 00             	ret    0x4
