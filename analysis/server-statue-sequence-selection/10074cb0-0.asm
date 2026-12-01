
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074cb0 <.text+0x73cb0>:
10074cb0:	56                   	push   esi
10074cb1:	8b f1                	mov    esi,ecx
10074cb3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074cb9:	83 f8 01             	cmp    eax,0x1
10074cbc:	0f 84 af 00 00 00    	je     0x10074d71
10074cc2:	83 f8 02             	cmp    eax,0x2
10074cc5:	0f 84 a6 00 00 00    	je     0x10074d71
10074ccb:	83 f8 03             	cmp    eax,0x3
10074cce:	0f 84 9d 00 00 00    	je     0x10074d71
10074cd4:	85 c0                	test   eax,eax
10074cd6:	74 51                	je     0x10074d29
10074cd8:	83 f8 04             	cmp    eax,0x4
10074cdb:	0f 85 8a 00 00 00    	jne    0x10074d6b
10074ce1:	68 90 a9 1b 10       	push   0x101ba990
10074ce6:	e8 45 06 00 00       	call   0x10075330
10074ceb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074cee:	6a 64                	push   0x64
10074cf0:	6a 00                	push   0x0
10074cf2:	83 ec 08             	sub    esp,0x8
10074cf5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074cfc:	3f 
10074cfd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074d04:	68 10 a9 1b 10       	push   0x101ba910
10074d09:	6a 04                	push   0x4
10074d0b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074d11:	e8 da 7c 08 00       	call   0x100fc9f0
10074d16:	83 c4 1c             	add    esp,0x1c
10074d19:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074d20:	00 00 00 
10074d23:	5e                   	pop    esi
10074d24:	e9 07 f3 ff ff       	jmp    0x10074030
10074d29:	68 40 a9 1b 10       	push   0x101ba940
10074d2e:	e8 fd 05 00 00       	call   0x10075330
10074d33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074d36:	6a 64                	push   0x64
10074d38:	6a 00                	push   0x0
10074d3a:	83 ec 08             	sub    esp,0x8
10074d3d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074d44:	3f 
10074d45:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074d4c:	68 10 a9 1b 10       	push   0x101ba910
10074d51:	6a 04                	push   0x4
10074d53:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074d59:	e8 92 7c 08 00       	call   0x100fc9f0
10074d5e:	c7 86 00 01 00 00 02 	mov    DWORD PTR [esi+0x100],0x2
10074d65:	00 00 00 
10074d68:	83 c4 1c             	add    esp,0x1c
10074d6b:	5e                   	pop    esi
10074d6c:	e9 bf f2 ff ff       	jmp    0x10074030
10074d71:	5e                   	pop    esi
10074d72:	c3                   	ret
