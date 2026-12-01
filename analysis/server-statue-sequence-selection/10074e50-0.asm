
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074e50 <.text+0x73e50>:
10074e50:	56                   	push   esi
10074e51:	8b f1                	mov    esi,ecx
10074e53:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074e59:	83 f8 01             	cmp    eax,0x1
10074e5c:	0f 84 af 00 00 00    	je     0x10074f11
10074e62:	83 f8 02             	cmp    eax,0x2
10074e65:	0f 84 a6 00 00 00    	je     0x10074f11
10074e6b:	83 f8 03             	cmp    eax,0x3
10074e6e:	0f 84 9d 00 00 00    	je     0x10074f11
10074e74:	85 c0                	test   eax,eax
10074e76:	74 51                	je     0x10074ec9
10074e78:	83 f8 04             	cmp    eax,0x4
10074e7b:	0f 85 8a 00 00 00    	jne    0x10074f0b
10074e81:	68 90 a9 1b 10       	push   0x101ba990
10074e86:	e8 a5 05 00 00       	call   0x10075430
10074e8b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074e8e:	6a 64                	push   0x64
10074e90:	6a 00                	push   0x0
10074e92:	83 ec 08             	sub    esp,0x8
10074e95:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074e9c:	3f 
10074e9d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074ea4:	68 10 a9 1b 10       	push   0x101ba910
10074ea9:	6a 04                	push   0x4
10074eab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074eb1:	e8 3a 7b 08 00       	call   0x100fc9f0
10074eb6:	83 c4 1c             	add    esp,0x1c
10074eb9:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074ec0:	00 00 00 
10074ec3:	5e                   	pop    esi
10074ec4:	e9 67 f1 ff ff       	jmp    0x10074030
10074ec9:	68 40 a9 1b 10       	push   0x101ba940
10074ece:	e8 5d 05 00 00       	call   0x10075430
10074ed3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074ed6:	6a 64                	push   0x64
10074ed8:	6a 00                	push   0x0
10074eda:	83 ec 08             	sub    esp,0x8
10074edd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074ee4:	3f 
10074ee5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074eec:	68 10 a9 1b 10       	push   0x101ba910
10074ef1:	6a 04                	push   0x4
10074ef3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074ef9:	e8 f2 7a 08 00       	call   0x100fc9f0
10074efe:	c7 86 00 01 00 00 02 	mov    DWORD PTR [esi+0x100],0x2
10074f05:	00 00 00 
10074f08:	83 c4 1c             	add    esp,0x1c
10074f0b:	5e                   	pop    esi
10074f0c:	e9 1f f1 ff ff       	jmp    0x10074030
10074f11:	5e                   	pop    esi
10074f12:	c3                   	ret
