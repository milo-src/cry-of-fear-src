
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a13e0 <.text+0xa03e0>:
100a13e0:	83 b9 dc 00 00 00 01 	cmp    DWORD PTR [ecx+0xdc],0x1
100a13e7:	75 2a                	jne    0x100a1413
100a13e9:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
100a13ec:	c7 81 dc 00 00 00 02 	mov    DWORD PTR [ecx+0xdc],0x2
100a13f3:	00 00 00 
100a13f6:	f6 82 a4 01 00 00 08 	test   BYTE PTR [edx+0x1a4],0x8
100a13fd:	75 1e                	jne    0x100a141d
100a13ff:	8b 01                	mov    eax,DWORD PTR [ecx]
100a1401:	f3 0f 10 82 e0 01 00 	movss  xmm0,DWORD PTR [edx+0x1e0]
100a1408:	00 
100a1409:	51                   	push   ecx
100a140a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a140f:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a1412:	c3                   	ret
100a1413:	c7 81 dc 00 00 00 00 	mov    DWORD PTR [ecx+0xdc],0x0
100a141a:	00 00 00 
100a141d:	c3                   	ret
