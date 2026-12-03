
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e370 <.text+0x4d370>:
1004e370:	55                   	push   ebp
1004e371:	8b ec                	mov    ebp,esp
1004e373:	83 7d 08 01          	cmp    DWORD PTR [ebp+0x8],0x1
1004e377:	7c 12                	jl     0x1004e38b
1004e379:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
1004e37f:	39 45 08             	cmp    DWORD PTR [ebp+0x8],eax
1004e382:	7f 07                	jg     0x1004e38b
1004e384:	b8 01 00 00 00       	mov    eax,0x1
1004e389:	5d                   	pop    ebp
1004e38a:	c3                   	ret
1004e38b:	33 c0                	xor    eax,eax
1004e38d:	5d                   	pop    ebp
1004e38e:	c3                   	ret
