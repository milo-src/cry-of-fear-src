
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bc790 <.text+0xbb790>:
100bc790:	56                   	push   esi
100bc791:	8b f1                	mov    esi,ecx
100bc793:	6a 27                	push   0x27
100bc795:	8b 06                	mov    eax,DWORD PTR [esi]
100bc797:	ff 90 8c 01 00 00    	call   DWORD PTR [eax+0x18c]
100bc79d:	85 c0                	test   eax,eax
100bc79f:	74 08                	je     0x100bc7a9
100bc7a1:	50                   	push   eax
100bc7a2:	8b ce                	mov    ecx,esi
100bc7a4:	e8 a7 e2 f4 ff       	call   0x1000aa50
100bc7a9:	5e                   	pop    esi
100bc7aa:	c2 04 00             	ret    0x4
