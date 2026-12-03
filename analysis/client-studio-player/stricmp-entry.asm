
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010b99c <.text+0x10a99c>:
1010b99c:	8b ff                	mov    edi,edi
1010b99e:	55                   	push   ebp
1010b99f:	8b ec                	mov    ebp,esp
1010b9a1:	83 3d e8 aa 55 10 00 	cmp    DWORD PTR ds:0x1055aae8,0x0
1010b9a8:	75 29                	jne    0x1010b9d3
1010b9aa:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1010b9ae:	75 17                	jne    0x1010b9c7
1010b9b0:	e8 65 27 00 00       	call   0x1010e11a
1010b9b5:	c7 00 16 00 00 00    	mov    DWORD PTR [eax],0x16
1010b9bb:	e8 0a fd fe ff       	call   0x100fb6ca
1010b9c0:	b8 ff ff ff 7f       	mov    eax,0x7fffffff
1010b9c5:	5d                   	pop    ebp
1010b9c6:	c3                   	ret
1010b9c7:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
1010b9cb:	74 e3                	je     0x1010b9b0
1010b9cd:	5d                   	pop    ebp
1010b9ce:	e9 90 ff ff ff       	jmp    0x1010b963
1010b9d3:	6a 00                	push   0x0
1010b9d5:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010b9d8:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1010b9db:	e8 05 00 00 00       	call   0x1010b9e5
1010b9e0:	83 c4 0c             	add    esp,0xc
1010b9e3:	5d                   	pop    ebp
1010b9e4:	c3                   	ret
