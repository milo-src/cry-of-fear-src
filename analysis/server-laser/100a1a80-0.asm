
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1a80 <.text+0xa0a80>:
100a1a80:	56                   	push   esi
100a1a81:	8b f1                	mov    esi,ecx
100a1a83:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1a86:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100a1a8d:	ff ff ff 
100a1a90:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a1a96:	85 c9                	test   ecx,ecx
100a1a98:	74 05                	je     0x100a1a9f
100a1a9a:	e8 81 00 00 00       	call   0x100a1b20
100a1a9f:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a1aa5:	85 c9                	test   ecx,ecx
100a1aa7:	74 05                	je     0x100a1aae
100a1aa9:	e8 72 00 00 00       	call   0x100a1b20
100a1aae:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a1ab3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1ab6:	8b 00                	mov    eax,DWORD PTR [eax]
100a1ab8:	89 81 e8 01 00 00    	mov    DWORD PTR [ecx+0x1e8],eax
100a1abe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1ac1:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
100a1ac7:	84 c0                	test   al,al
100a1ac9:	79 0e                	jns    0x100a1ad9
100a1acb:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
100a1ad1:	83 e0 0f             	and    eax,0xf
100a1ad4:	83 c8 40             	or     eax,0x40
100a1ad7:	eb 2a                	jmp    0x100a1b03
100a1ad9:	a9 00 01 00 00       	test   eax,0x100
100a1ade:	74 10                	je     0x100a1af0
100a1ae0:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
100a1ae6:	83 e0 0f             	and    eax,0xf
100a1ae9:	0d 80 00 00 00       	or     eax,0x80
100a1aee:	eb 13                	jmp    0x100a1b03
100a1af0:	a9 00 02 00 00       	test   eax,0x200
100a1af5:	74 12                	je     0x100a1b09
100a1af7:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
100a1afd:	83 e0 0f             	and    eax,0xf
100a1b00:	83 c8 20             	or     eax,0x20
100a1b03:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
100a1b09:	8b 06                	mov    eax,DWORD PTR [esi]
100a1b0b:	51                   	push   ecx
100a1b0c:	8b ce                	mov    ecx,esi
100a1b0e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a1b15:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a1b18:	5e                   	pop    esi
100a1b19:	c3                   	ret
