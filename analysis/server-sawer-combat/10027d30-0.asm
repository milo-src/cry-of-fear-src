
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027d30 <.text+0x26d30>:
10027d30:	55                   	push   ebp
10027d31:	8b ec                	mov    ebp,esp
10027d33:	56                   	push   esi
10027d34:	8b f1                	mov    esi,ecx
10027d36:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
10027d3d:	74 1c                	je     0x10027d5b
10027d3f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10027d42:	e8 29 2f 06 00       	call   0x1008ac70
10027d47:	85 c0                	test   eax,eax
10027d49:	0f 84 6c 01 00 00    	je     0x10027ebb
10027d4f:	8b ce                	mov    ecx,esi
10027d51:	e8 ea fb 05 00       	call   0x10087940
10027d56:	5e                   	pop    esi
10027d57:	5d                   	pop    ebp
10027d58:	c2 08 00             	ret    0x8
10027d5b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10027d5e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10027d64:	85 c0                	test   eax,eax
10027d66:	75 0e                	jne    0x10027d76
10027d68:	50                   	push   eax
10027d69:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10027d6f:	83 c4 04             	add    esp,0x4
10027d72:	85 c0                	test   eax,eax
10027d74:	74 4a                	je     0x10027dc0
10027d76:	57                   	push   edi
10027d77:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
10027d7a:	85 ff                	test   edi,edi
10027d7c:	74 41                	je     0x10027dbf
10027d7e:	8b 07                	mov    eax,DWORD PTR [edi]
10027d80:	8b cf                	mov    ecx,edi
10027d82:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10027d88:	85 c0                	test   eax,eax
10027d8a:	74 33                	je     0x10027dbf
10027d8c:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
10027d93:	00 00 04 
10027d96:	74 08                	je     0x10027da0
10027d98:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
10027d9e:	eb 06                	jmp    0x10027da6
10027da0:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
10027da6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027da9:	57                   	push   edi
10027daa:	8b 08                	mov    ecx,DWORD PTR [eax]
10027dac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027db1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10027db7:	51                   	push   ecx
10027db8:	8b ce                	mov    ecx,esi
10027dba:	e8 01 72 09 00       	call   0x100befc0
10027dbf:	5f                   	pop    edi
10027dc0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027dc3:	6a 64                	push   0x64
10027dc5:	6a 20                	push   0x20
10027dc7:	83 ec 08             	sub    esp,0x8
10027dca:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10027dd1:	00 
10027dd2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10027dd9:	68 00 bf 1a 10       	push   0x101abf00
10027dde:	6a 00                	push   0x0
10027de0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10027de6:	e8 05 4c 0d 00       	call   0x100fc9f0
10027deb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027dee:	83 c4 1c             	add    esp,0x1c
10027df1:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
10027df8:	00 00 00 
10027dfb:	6a 64                	push   0x64
10027dfd:	6a 00                	push   0x0
10027dff:	83 ec 08             	sub    esp,0x8
10027e02:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10027e09:	3f 
10027e0a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10027e11:	68 68 40 1a 10       	push   0x101a4068
10027e16:	6a 01                	push   0x1
10027e18:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10027e1e:	e8 cd 4b 0d 00       	call   0x100fc9f0
10027e23:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027e26:	83 c4 1c             	add    esp,0x1c
10027e29:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
10027e30:	01 00 00 
10027e33:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
10027e3a:	00 00 00 
10027e3d:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
10027e43:	85 c0                	test   eax,eax
10027e45:	75 0e                	jne    0x10027e55
10027e47:	50                   	push   eax
10027e48:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10027e4e:	83 c4 04             	add    esp,0x4
10027e51:	85 c0                	test   eax,eax
10027e53:	74 0f                	je     0x10027e64
10027e55:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
10027e58:	85 c9                	test   ecx,ecx
10027e5a:	74 08                	je     0x10027e64
10027e5c:	8b 01                	mov    eax,DWORD PTR [ecx]
10027e5e:	ff 76 04             	push   DWORD PTR [esi+0x4]
10027e61:	ff 50 54             	call   DWORD PTR [eax+0x54]
10027e64:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10027e67:	8b ce                	mov    ecx,esi
10027e69:	e8 02 2e 06 00       	call   0x1008ac70
10027e6e:	85 c0                	test   eax,eax
10027e70:	0f 85 d9 fe ff ff    	jne    0x10027d4f
10027e76:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027e79:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
10027e80:	74 14                	je     0x10027e96
10027e82:	8b 06                	mov    eax,DWORD PTR [esi]
10027e84:	8b ce                	mov    ecx,esi
10027e86:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
10027e8d:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
10027e93:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027e96:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
10027e9d:	10 
10027e9e:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
10027ea5:	76 0a                	jbe    0x10027eb1
10027ea7:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
10027eae:	00 00 00 
10027eb1:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
10027eb8:	00 00 00 
10027ebb:	5e                   	pop    esi
10027ebc:	5d                   	pop    ebp
10027ebd:	c2 08 00             	ret    0x8
