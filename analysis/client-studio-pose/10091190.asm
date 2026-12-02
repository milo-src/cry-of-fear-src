
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10091190 <.text+0x90190>:
10091190:	55                   	push   ebp
10091191:	8b ec                	mov    ebp,esp
10091193:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10091196:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10091199:	0f 10 01             	movups xmm0,XMMWORD PTR [ecx]
1009119c:	0f 11 00             	movups XMMWORD PTR [eax],xmm0
1009119f:	0f 10 41 10          	movups xmm0,XMMWORD PTR [ecx+0x10]
100911a3:	0f 11 40 10          	movups XMMWORD PTR [eax+0x10],xmm0
100911a7:	0f 10 41 20          	movups xmm0,XMMWORD PTR [ecx+0x20]
100911ab:	0f 11 40 20          	movups XMMWORD PTR [eax+0x20],xmm0
100911af:	5d                   	pop    ebp
100911b0:	c3                   	ret
