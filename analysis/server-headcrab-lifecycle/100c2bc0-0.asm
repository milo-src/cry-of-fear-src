
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2bc0 <.text+0xc1bc0>:
100c2bc0:	55                   	push   ebp
100c2bc1:	8b ec                	mov    ebp,esp
100c2bc3:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100c2bc6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100c2bc9:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
100c2bce:	f3 0f 58 05 1c 5e 1a 	addss  xmm0,DWORD PTR ds:0x101a5e1c
100c2bd5:	10 
100c2bd6:	8b 4a 08             	mov    ecx,DWORD PTR [edx+0x8]
100c2bd9:	89 08                	mov    DWORD PTR [eax],ecx
100c2bdb:	8b 4a 0c             	mov    ecx,DWORD PTR [edx+0xc]
100c2bde:	89 48 04             	mov    DWORD PTR [eax+0x4],ecx
100c2be1:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100c2be6:	5d                   	pop    ebp
100c2be7:	c2 04 00             	ret    0x4
