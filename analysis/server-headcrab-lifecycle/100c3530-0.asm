
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3530 <.text+0xc2530>:
100c3530:	55                   	push   ebp
100c3531:	8b ec                	mov    ebp,esp
100c3533:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
100c3536:	a9 00 00 10 00       	test   eax,0x100000
100c353b:	74 05                	je     0x100c3542
100c353d:	0f 57 c0             	xorps  xmm0,xmm0
100c3540:	eb 05                	jmp    0x100c3547
100c3542:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100c3547:	50                   	push   eax
100c3548:	51                   	push   ecx
100c3549:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100c354e:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100c3551:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100c3554:	e8 f7 86 fc ff       	call   0x1008bc50
100c3559:	5d                   	pop    ebp
100c355a:	c2 10 00             	ret    0x10
