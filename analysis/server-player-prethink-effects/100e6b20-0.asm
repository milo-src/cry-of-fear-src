
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e6b20 <.text+0xe5b20>:
100e6b20:	56                   	push   esi
100e6b21:	8b f1                	mov    esi,ecx
100e6b23:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e6b29:	85 c9                	test   ecx,ecx
100e6b2b:	74 1c                	je     0x100e6b49
100e6b2d:	8b 01                	mov    eax,DWORD PTR [ecx]
100e6b2f:	ff 50 20             	call   DWORD PTR [eax+0x20]
100e6b32:	85 c0                	test   eax,eax
100e6b34:	74 13                	je     0x100e6b49
100e6b36:	6a 03                	push   0x3
100e6b38:	6a 00                	push   0x0
100e6b3a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e6b40:	8b 0c 85 5c 7f 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217f5c]
100e6b47:	eb 38                	jmp    0x100e6b81
100e6b49:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6b4c:	6a 04                	push   0x4
100e6b4e:	6a 00                	push   0x0
100e6b50:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
100e6b57:	00 
100e6b58:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100e6b5f:	9f                   	lahf
100e6b60:	f6 c4 44             	test   ah,0x44
100e6b63:	7b 0f                	jnp    0x100e6b74
100e6b65:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e6b6b:	8b 0c 85 d0 7f 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217fd0]
100e6b72:	eb 0d                	jmp    0x100e6b81
100e6b74:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e6b7a:	8b 0c 85 e4 7e 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217ee4]
100e6b81:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6b84:	83 c4 08             	add    esp,0x8
100e6b87:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e6b8d:	6a 64                	push   0x64
100e6b8f:	6a 00                	push   0x0
100e6b91:	83 ec 08             	sub    esp,0x8
100e6b94:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e6b9b:	3f 
100e6b9c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e6ba3:	51                   	push   ecx
100e6ba4:	6a 02                	push   0x2
100e6ba6:	50                   	push   eax
100e6ba7:	e8 44 5e 01 00       	call   0x100fc9f0
100e6bac:	83 c4 1c             	add    esp,0x1c
100e6baf:	5e                   	pop    esi
100e6bb0:	c3                   	ret
