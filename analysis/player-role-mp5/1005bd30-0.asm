
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005bd30 <.text+0x5ad30>:
1005bd30:	55                   	push   ebp
1005bd31:	8b ec                	mov    ebp,esp
1005bd33:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1005bd36:	53                   	push   ebx
1005bd37:	56                   	push   esi
1005bd38:	8b f1                	mov    esi,ecx
1005bd3a:	85 c0                	test   eax,eax
1005bd3c:	74 19                	je     0x1005bd57
1005bd3e:	8b 80 c4 00 00 00    	mov    eax,DWORD PTR [eax+0xc4]
1005bd44:	83 f8 02             	cmp    eax,0x2
1005bd47:	74 0e                	je     0x1005bd57
1005bd49:	83 f8 03             	cmp    eax,0x3
1005bd4c:	74 09                	je     0x1005bd57
1005bd4e:	83 f8 04             	cmp    eax,0x4
1005bd51:	74 04                	je     0x1005bd57
1005bd53:	b3 01                	mov    bl,0x1
1005bd55:	eb 02                	jmp    0x1005bd59
1005bd57:	32 db                	xor    bl,bl
1005bd59:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005bd5f:	85 c9                	test   ecx,ecx
1005bd61:	74 09                	je     0x1005bd6c
1005bd63:	e8 78 3a 05 00       	call   0x100af7e0
1005bd68:	84 c0                	test   al,al
1005bd6a:	75 2b                	jne    0x1005bd97
1005bd6c:	84 db                	test   bl,bl
1005bd6e:	74 27                	je     0x1005bd97
1005bd70:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1005bd73:	6a 00                	push   0x0
1005bd75:	8d 41 50             	lea    eax,[ecx+0x50]
1005bd78:	50                   	push   eax
1005bd79:	8d 41 08             	lea    eax,[ecx+0x8]
1005bd7c:	50                   	push   eax
1005bd7d:	68 50 47 1b 10       	push   0x101b4750
1005bd82:	e8 c9 bb fb ff       	call   0x10017950
1005bd87:	83 c4 10             	add    esp,0x10
1005bd8a:	85 c0                	test   eax,eax
1005bd8c:	74 09                	je     0x1005bd97
1005bd8e:	56                   	push   esi
1005bd8f:	e8 6c db 0b 00       	call   0x10119900
1005bd94:	83 c4 04             	add    esp,0x4
1005bd97:	5e                   	pop    esi
1005bd98:	5b                   	pop    ebx
1005bd99:	5d                   	pop    ebp
1005bd9a:	c2 04 00             	ret    0x4
