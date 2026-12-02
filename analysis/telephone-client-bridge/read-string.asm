
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10080a60 <.text+0x7fa60>:
10080a60:	56                   	push   esi
10080a61:	57                   	push   edi
10080a62:	8b 3d b8 40 54 10    	mov    edi,DWORD PTR ds:0x105440b8
10080a68:	33 f6                	xor    esi,esi
10080a6a:	c6 05 c8 40 54 10 00 	mov    BYTE PTR ds:0x105440c8,0x0
10080a71:	a1 bc 40 54 10       	mov    eax,ds:0x105440bc
10080a76:	40                   	inc    eax
10080a77:	3b c7                	cmp    eax,edi
10080a79:	7f 1d                	jg     0x10080a98
10080a7b:	e8 60 fe ff ff       	call   0x100808e0
10080a80:	83 f8 ff             	cmp    eax,0xffffffff
10080a83:	74 13                	je     0x10080a98
10080a85:	85 c0                	test   eax,eax
10080a87:	74 0f                	je     0x10080a98
10080a89:	88 86 c8 40 54 10    	mov    BYTE PTR [esi+0x105440c8],al
10080a8f:	46                   	inc    esi
10080a90:	81 fe ff 07 00 00    	cmp    esi,0x7ff
10080a96:	72 d9                	jb     0x10080a71
10080a98:	81 fe 00 08 00 00    	cmp    esi,0x800
10080a9e:	73 0f                	jae    0x10080aaf
10080aa0:	5f                   	pop    edi
10080aa1:	c6 86 c8 40 54 10 00 	mov    BYTE PTR [esi+0x105440c8],0x0
10080aa8:	b8 c8 40 54 10       	mov    eax,0x105440c8
10080aad:	5e                   	pop    esi
10080aae:	c3                   	ret
10080aaf:	e8 fa 40 03 00       	call   0x100b4bae
