
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074f20 <.text+0x73f20>:
10074f20:	56                   	push   esi
10074f21:	8b f1                	mov    esi,ecx
10074f23:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074f29:	83 f8 01             	cmp    eax,0x1
10074f2c:	0f 84 af 00 00 00    	je     0x10074fe1
10074f32:	83 f8 02             	cmp    eax,0x2
10074f35:	0f 84 a6 00 00 00    	je     0x10074fe1
10074f3b:	83 f8 03             	cmp    eax,0x3
10074f3e:	0f 84 9d 00 00 00    	je     0x10074fe1
10074f44:	85 c0                	test   eax,eax
10074f46:	74 51                	je     0x10074f99
10074f48:	83 f8 04             	cmp    eax,0x4
10074f4b:	0f 85 8a 00 00 00    	jne    0x10074fdb
10074f51:	68 90 a9 1b 10       	push   0x101ba990
10074f56:	e8 55 05 00 00       	call   0x100754b0
10074f5b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074f5e:	6a 64                	push   0x64
10074f60:	6a 00                	push   0x0
10074f62:	83 ec 08             	sub    esp,0x8
10074f65:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074f6c:	3f 
10074f6d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074f74:	68 10 a9 1b 10       	push   0x101ba910
10074f79:	6a 04                	push   0x4
10074f7b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074f81:	e8 6a 7a 08 00       	call   0x100fc9f0
10074f86:	83 c4 1c             	add    esp,0x1c
10074f89:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074f90:	00 00 00 
10074f93:	5e                   	pop    esi
10074f94:	e9 97 f0 ff ff       	jmp    0x10074030
10074f99:	68 40 a9 1b 10       	push   0x101ba940
10074f9e:	e8 0d 05 00 00       	call   0x100754b0
10074fa3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074fa6:	6a 64                	push   0x64
10074fa8:	6a 00                	push   0x0
10074faa:	83 ec 08             	sub    esp,0x8
10074fad:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074fb4:	3f 
10074fb5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074fbc:	68 10 a9 1b 10       	push   0x101ba910
10074fc1:	6a 04                	push   0x4
10074fc3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074fc9:	e8 22 7a 08 00       	call   0x100fc9f0
10074fce:	c7 86 00 01 00 00 02 	mov    DWORD PTR [esi+0x100],0x2
10074fd5:	00 00 00 
10074fd8:	83 c4 1c             	add    esp,0x1c
10074fdb:	5e                   	pop    esi
10074fdc:	e9 4f f0 ff ff       	jmp    0x10074030
10074fe1:	5e                   	pop    esi
10074fe2:	c3                   	ret
