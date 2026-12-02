
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100b44cb <.text+0xb34cb>:
100b44cb:	55                   	push   ebp
100b44cc:	8b ec                	mov    ebp,esp
100b44ce:	eb 0d                	jmp    0x100b44dd
100b44d0:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b44d3:	e8 53 50 05 00       	call   0x1010952b
100b44d8:	59                   	pop    ecx
100b44d9:	85 c0                	test   eax,eax
100b44db:	74 0f                	je     0x100b44ec
100b44dd:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b44e0:	e8 1a 37 04 00       	call   0x100f7bff
100b44e5:	59                   	pop    ecx
100b44e6:	85 c0                	test   eax,eax
100b44e8:	74 e6                	je     0x100b44d0
100b44ea:	5d                   	pop    ebp
100b44eb:	c3                   	ret
100b44ec:	83 7d 08 ff          	cmp    DWORD PTR [ebp+0x8],0xffffffff
100b44f0:	0f 84 5b 13 00 00    	je     0x100b5851
100b44f6:	e9 39 13 00 00       	jmp    0x100b5834
