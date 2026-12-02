
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10012d30 <.text+0x11d30>:
10012d30:	55                   	push   ebp
10012d31:	8b ec                	mov    ebp,esp
10012d33:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10012d36:	85 c9                	test   ecx,ecx
10012d38:	78 1c                	js     0x10012d56
10012d3a:	8b 15 e8 d6 1a 10    	mov    edx,DWORD PTR ds:0x101ad6e8
10012d40:	3b 8a 4c 02 00 00    	cmp    ecx,DWORD PTR [edx+0x24c]
10012d46:	7f 0e                	jg     0x10012d56
10012d48:	83 c1 03             	add    ecx,0x3
10012d4b:	69 c1 e0 00 00 00    	imul   eax,ecx,0xe0
10012d51:	8b 04 10             	mov    eax,DWORD PTR [eax+edx*1]
10012d54:	5d                   	pop    ebp
10012d55:	c3                   	ret
10012d56:	83 c8 ff             	or     eax,0xffffffff
10012d59:	5d                   	pop    ebp
10012d5a:	c3                   	ret
