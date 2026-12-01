
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10089c80 <.text+0x88c80>:
10089c80:	56                   	push   esi
10089c81:	57                   	push   edi
10089c82:	8b f9                	mov    edi,ecx
10089c84:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10089c87:	83 c0 50             	add    eax,0x50
10089c8a:	50                   	push   eax
10089c8b:	e8 90 f6 08 00       	call   0x10119320
10089c90:	8b 87 1c 02 00 00    	mov    eax,DWORD PTR [edi+0x21c]
10089c96:	83 c4 04             	add    esp,0x4
10089c99:	48                   	dec    eax
10089c9a:	83 f8 12             	cmp    eax,0x12
10089c9d:	77 38                	ja     0x10089cd7
10089c9f:	0f b6 80 2c 9d 08 10 	movzx  eax,BYTE PTR [eax+0x10089d2c]
10089ca6:	ff 24 85 0c 9d 08 10 	jmp    DWORD PTR [eax*4+0x10089d0c]
10089cad:	be 46 00 00 00       	mov    esi,0x46
10089cb2:	eb 28                	jmp    0x10089cdc
10089cb4:	be 48 00 00 00       	mov    esi,0x48
10089cb9:	eb 21                	jmp    0x10089cdc
10089cbb:	be 49 00 00 00       	mov    esi,0x49
10089cc0:	eb 1a                	jmp    0x10089cdc
10089cc2:	be 4a 00 00 00       	mov    esi,0x4a
10089cc7:	eb 13                	jmp    0x10089cdc
10089cc9:	be 4b 00 00 00       	mov    esi,0x4b
10089cce:	eb 0c                	jmp    0x10089cdc
10089cd0:	be 4c 00 00 00       	mov    esi,0x4c
10089cd5:	eb 05                	jmp    0x10089cdc
10089cd7:	be 1a 00 00 00       	mov    esi,0x1a
10089cdc:	56                   	push   esi
10089cdd:	8b cf                	mov    ecx,edi
10089cdf:	e8 6c 4c f8 ff       	call   0x1000e950
10089ce4:	83 f8 ff             	cmp    eax,0xffffffff
10089ce7:	75 13                	jne    0x10089cfc
10089ce9:	6a 1a                	push   0x1a
10089ceb:	8b cf                	mov    ecx,edi
10089ced:	e8 5e 4c f8 ff       	call   0x1000e950
10089cf2:	83 f8 ff             	cmp    eax,0xffffffff
10089cf5:	74 0a                	je     0x10089d01
10089cf7:	be 1a 00 00 00       	mov    esi,0x1a
10089cfc:	5f                   	pop    edi
10089cfd:	8b c6                	mov    eax,esi
10089cff:	5e                   	pop    esi
10089d00:	c3                   	ret
10089d01:	5f                   	pop    edi
10089d02:	b8 3b 00 00 00       	mov    eax,0x3b
10089d07:	5e                   	pop    esi
10089d08:	c3                   	ret
