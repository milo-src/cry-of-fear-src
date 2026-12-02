
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063b40 <.text+0x62b40>:
10063b40:	55                   	push   ebp
10063b41:	8b ec                	mov    ebp,esp
10063b43:	56                   	push   esi
10063b44:	8b f1                	mov    esi,ecx
10063b46:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10063b4c:	85 c9                	test   ecx,ecx
10063b4e:	74 5c                	je     0x10063bac
10063b50:	8b 01                	mov    eax,DWORD PTR [ecx]
10063b52:	ff 50 20             	call   DWORD PTR [eax+0x20]
10063b55:	85 c0                	test   eax,eax
10063b57:	74 53                	je     0x10063bac
10063b59:	6a 00                	push   0x0
10063b5b:	6a 0f                	push   0xf
10063b5d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10063b60:	68 d8 72 1b 10       	push   0x101b72d8
10063b65:	6a 05                	push   0x5
10063b67:	8b 01                	mov    eax,DWORD PTR [ecx]
10063b69:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
10063b6f:	83 f8 ff             	cmp    eax,0xffffffff
10063b72:	74 3e                	je     0x10063bb2
10063b74:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063b77:	6a 64                	push   0x64
10063b79:	6a 00                	push   0x0
10063b7b:	83 ec 08             	sub    esp,0x8
10063b7e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10063b85:	3f 
10063b86:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10063b8d:	68 3c b5 1a 10       	push   0x101ab53c
10063b92:	6a 03                	push   0x3
10063b94:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10063b9a:	e8 51 8e 09 00       	call   0x100fc9f0
10063b9f:	83 c4 1c             	add    esp,0x1c
10063ba2:	b8 01 00 00 00       	mov    eax,0x1
10063ba7:	5e                   	pop    esi
10063ba8:	5d                   	pop    ebp
10063ba9:	c2 04 00             	ret    0x4
10063bac:	6a 00                	push   0x0
10063bae:	6a 32                	push   0x32
10063bb0:	eb ab                	jmp    0x10063b5d
10063bb2:	33 c0                	xor    eax,eax
10063bb4:	5e                   	pop    esi
10063bb5:	5d                   	pop    ebp
10063bb6:	c2 04 00             	ret    0x4
