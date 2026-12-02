
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10077b40 <.text+0x76b40>:
10077b40:	55                   	push   ebp
10077b41:	8b ec                	mov    ebp,esp
10077b43:	8b 81 10 0f 00 00    	mov    eax,DWORD PTR [ecx+0xf10]
10077b49:	f3 0f 2c 40 0c       	cvttss2si eax,DWORD PTR [eax+0xc]
10077b4e:	40                   	inc    eax
10077b4f:	83 3d b8 93 55 10 05 	cmp    DWORD PTR ds:0x105593b8,0x5
10077b56:	7d 24                	jge    0x10077b7c
10077b58:	83 f8 04             	cmp    eax,0x4
10077b5b:	7e 11                	jle    0x10077b6e
10077b5d:	33 c9                	xor    ecx,ecx
10077b5f:	b8 03 00 00 00       	mov    eax,0x3
10077b64:	38 4d 08             	cmp    BYTE PTR [ebp+0x8],cl
10077b67:	0f 45 c1             	cmovne eax,ecx
10077b6a:	5d                   	pop    ebp
10077b6b:	c2 04 00             	ret    0x4
10077b6e:	83 f8 01             	cmp    eax,0x1
10077b71:	75 16                	jne    0x10077b89
10077b73:	b8 03 00 00 00       	mov    eax,0x3
10077b78:	5d                   	pop    ebp
10077b79:	c2 04 00             	ret    0x4
10077b7c:	83 f8 02             	cmp    eax,0x2
10077b7f:	7e 08                	jle    0x10077b89
10077b81:	33 c0                	xor    eax,eax
10077b83:	38 45 08             	cmp    BYTE PTR [ebp+0x8],al
10077b86:	0f 94 c0             	sete   al
10077b89:	5d                   	pop    ebp
10077b8a:	c2 04 00             	ret    0x4
