
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ed60 <.text+0x10dd60>:
1010ed60:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010ed63:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
1010ed6a:	75 14                	jne    0x1010ed80
1010ed6c:	8b 01                	mov    eax,DWORD PTR [ecx]
1010ed6e:	51                   	push   ecx
1010ed6f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010ed76:	6a 01                	push   0x1
1010ed78:	51                   	push   ecx
1010ed79:	51                   	push   ecx
1010ed7a:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
1010ed80:	c3                   	ret
