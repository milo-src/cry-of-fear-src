
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1010c169 <.text+0x10b169>:
1010c169:	8b ff                	mov    edi,edi
1010c16b:	55                   	push   ebp
1010c16c:	8b ec                	mov    ebp,esp
1010c16e:	51                   	push   ecx
1010c16f:	83 7d 10 0a          	cmp    DWORD PTR [ebp+0x10],0xa
1010c173:	75 0a                	jne    0x1010c17f
1010c175:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1010c179:	c6 45 fc 01          	mov    BYTE PTR [ebp-0x4],0x1
1010c17d:	7c 04                	jl     0x1010c183
1010c17f:	c6 45 fc 00          	mov    BYTE PTR [ebp-0x4],0x0
1010c183:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
1010c186:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1010c189:	6a ff                	push   0xffffffff
1010c18b:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1010c18e:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1010c191:	e8 13 fa ff ff       	call   0x1010bba9
1010c196:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1010c199:	83 c4 14             	add    esp,0x14
1010c19c:	c9                   	leave
1010c19d:	c3                   	ret
