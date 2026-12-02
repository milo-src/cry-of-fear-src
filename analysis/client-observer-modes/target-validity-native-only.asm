
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10076e40 <.text+0x75e40>:
10076e40:	55                   	push   ebp
10076e41:	8b ec                	mov    ebp,esp
10076e43:	56                   	push   esi
10076e44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10076e47:	85 f6                	test   esi,esi
10076e49:	74 30                	je     0x10076e7b
10076e4b:	83 7e 04 00          	cmp    DWORD PTR [esi+0x4],0x0
10076e4f:	74 2a                	je     0x10076e7b
10076e51:	66 83 be ea 02 00 00 	cmp    WORD PTR [esi+0x2ea],0x0
10076e58:	00 
10076e59:	74 20                	je     0x10076e7b
10076e5b:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
10076e61:	3b f0                	cmp    esi,eax
10076e63:	74 16                	je     0x10076e7b
10076e65:	8b 06                	mov    eax,DWORD PTR [esi]
10076e67:	8d 04 80             	lea    eax,[eax+eax*4]
10076e6a:	83 3c 85 b0 6c 55 10 	cmp    DWORD PTR [eax*4+0x10556cb0],0x0
10076e71:	00 
10076e72:	74 07                	je     0x10076e7b
10076e74:	b0 01                	mov    al,0x1
10076e76:	5e                   	pop    esi
10076e77:	5d                   	pop    ebp
10076e78:	c2 04 00             	ret    0x4
10076e7b:	32 c0                	xor    al,al
10076e7d:	5e                   	pop    esi
10076e7e:	5d                   	pop    ebp
10076e7f:	c2 04 00             	ret    0x4
