
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005bda0 <.text+0x5ada0>:
1005bda0:	55                   	push   ebp
1005bda1:	8b ec                	mov    ebp,esp
1005bda3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1005bda6:	56                   	push   esi
1005bda7:	8b f1                	mov    esi,ecx
1005bda9:	85 c0                	test   eax,eax
1005bdab:	74 3d                	je     0x1005bdea
1005bdad:	8b 80 c4 00 00 00    	mov    eax,DWORD PTR [eax+0xc4]
1005bdb3:	53                   	push   ebx
1005bdb4:	83 f8 02             	cmp    eax,0x2
1005bdb7:	74 0e                	je     0x1005bdc7
1005bdb9:	83 f8 03             	cmp    eax,0x3
1005bdbc:	74 09                	je     0x1005bdc7
1005bdbe:	83 f8 04             	cmp    eax,0x4
1005bdc1:	74 04                	je     0x1005bdc7
1005bdc3:	b3 01                	mov    bl,0x1
1005bdc5:	eb 02                	jmp    0x1005bdc9
1005bdc7:	32 db                	xor    bl,bl
1005bdc9:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005bdcf:	85 c9                	test   ecx,ecx
1005bdd1:	74 09                	je     0x1005bddc
1005bdd3:	e8 08 3a 05 00       	call   0x100af7e0
1005bdd8:	84 c0                	test   al,al
1005bdda:	75 0d                	jne    0x1005bde9
1005bddc:	84 db                	test   bl,bl
1005bdde:	74 09                	je     0x1005bde9
1005bde0:	56                   	push   esi
1005bde1:	e8 1a db 0b 00       	call   0x10119900
1005bde6:	83 c4 04             	add    esp,0x4
1005bde9:	5b                   	pop    ebx
1005bdea:	5e                   	pop    esi
1005bdeb:	5d                   	pop    ebp
1005bdec:	c2 04 00             	ret    0x4
