
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009f460 <.text+0x9e460>:
1009f460:	55                   	push   ebp
1009f461:	8b ec                	mov    ebp,esp
1009f463:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009f468:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
1009f46b:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1009f471:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1009f474:	89 90 b8 00 00 00    	mov    DWORD PTR [eax+0xb8],edx
1009f47a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1009f47d:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1009f480:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1009f484:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
1009f489:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1009f48c:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
1009f48f:	8b 01                	mov    eax,DWORD PTR [ecx]
1009f491:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
1009f494:	5d                   	pop    ebp
1009f495:	c2 08 00             	ret    0x8
