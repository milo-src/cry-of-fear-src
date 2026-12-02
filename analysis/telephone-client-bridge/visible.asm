
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10033b50 <.text+0x32b50>:
10033b50:	55                   	push   ebp
10033b51:	8b ec                	mov    ebp,esp
10033b53:	56                   	push   esi
10033b54:	57                   	push   edi
10033b55:	8b f9                	mov    edi,ecx
10033b57:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
10033b5d:	6a 10                	push   0x10
10033b5f:	8d 97 dc 00 00 00    	lea    edx,[edi+0xdc]
10033b65:	8b f0                	mov    esi,eax
10033b67:	68 08 b1 13 10       	push   0x1013b108
10033b6c:	52                   	push   edx
10033b6d:	e8 8e ac 0c 00       	call   0x100fe800
10033b72:	83 c4 0c             	add    esp,0xc
10033b75:	80 7d 08 00          	cmp    BYTE PTR [ebp+0x8],0x0
10033b79:	74 3e                	je     0x10033bb9
10033b7b:	85 f6                	test   esi,esi
10033b7d:	74 33                	je     0x10033bb2
10033b7f:	6a 64                	push   0x64
10033b81:	6a 00                	push   0x0
10033b83:	83 ec 08             	sub    esp,0x8
10033b86:	8d 86 c0 02 00 00    	lea    eax,[esi+0x2c0]
10033b8c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10033b93:	00 
10033b94:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10033b9b:	68 5c 49 14 10       	push   0x1014495c
10033ba0:	6a 03                	push   0x3
10033ba2:	50                   	push   eax
10033ba3:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
10033ba8:	6a ff                	push   0xffffffff
10033baa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033bad:	ff d0                	call   eax
10033baf:	83 c4 20             	add    esp,0x20
10033bb2:	68 60 37 14 10       	push   0x10143760
10033bb7:	eb 1f                	jmp    0x10033bd8
10033bb9:	85 f6                	test   esi,esi
10033bbb:	74 16                	je     0x10033bd3
10033bbd:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
10033bc2:	68 5c 49 14 10       	push   0x1014495c
10033bc7:	6a 03                	push   0x3
10033bc9:	6a ff                	push   0xffffffff
10033bcb:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10033bce:	ff d0                	call   eax
10033bd0:	83 c4 0c             	add    esp,0xc
10033bd3:	68 48 43 14 10       	push   0x10144348
10033bd8:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10033bde:	83 c4 04             	add    esp,0x4
10033be1:	8b cf                	mov    ecx,edi
10033be3:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10033be6:	e8 b5 f8 07 00       	call   0x100b34a0
10033beb:	5f                   	pop    edi
10033bec:	5e                   	pop    esi
10033bed:	5d                   	pop    ebp
10033bee:	c2 04 00             	ret    0x4
