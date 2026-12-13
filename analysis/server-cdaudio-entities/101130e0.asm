
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101130e0 <.text+0x1120e0>:
101130e0:	55                   	push   ebp
101130e1:	8b ec                	mov    ebp,esp
101130e3:	56                   	push   esi
101130e4:	8b f1                	mov    esi,ecx
101130e6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
101130e9:	8b 01                	mov    eax,DWORD PTR [ecx]
101130eb:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
101130f1:	85 c0                	test   eax,eax
101130f3:	74 07                	je     0x101130fc
101130f5:	8b ce                	mov    ecx,esi
101130f7:	e8 64 ba ff ff       	call   0x1010eb60
101130fc:	5e                   	pop    esi
101130fd:	5d                   	pop    ebp
101130fe:	c2 04 00             	ret    0x4
