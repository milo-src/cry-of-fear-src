
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a3c80 <.text+0xa2c80>:
100a3c80:	55                   	push   ebp
100a3c81:	8b ec                	mov    ebp,esp
100a3c83:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a3c87:	57                   	push   edi
100a3c88:	8b f9                	mov    edi,ecx
100a3c8a:	74 70                	je     0x100a3cfc
100a3c8c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3c91:	56                   	push   esi
100a3c92:	be 01 00 00 00       	mov    esi,0x1
100a3c97:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
100a3c9d:	7c 5c                	jl     0x100a3cfb
100a3c9f:	90                   	nop
100a3ca0:	56                   	push   esi
100a3ca1:	e8 da 59 07 00       	call   0x10119680
100a3ca6:	83 c4 04             	add    esp,0x4
100a3ca9:	85 c0                	test   eax,eax
100a3cab:	74 40                	je     0x100a3ced
100a3cad:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a3cb0:	e8 2b e9 f6 ff       	call   0x100125e0
100a3cb5:	83 c4 04             	add    esp,0x4
100a3cb8:	85 c0                	test   eax,eax
100a3cba:	74 31                	je     0x100a3ced
100a3cbc:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a3cbf:	8b 89 48 02 00 00    	mov    ecx,DWORD PTR [ecx+0x248]
100a3cc5:	83 e9 00             	sub    ecx,0x0
100a3cc8:	74 1c                	je     0x100a3ce6
100a3cca:	83 e9 01             	sub    ecx,0x1
100a3ccd:	74 0e                	je     0x100a3cdd
100a3ccf:	83 e9 01             	sub    ecx,0x1
100a3cd2:	75 19                	jne    0x100a3ced
100a3cd4:	c6 80 cf 04 00 00 01 	mov    BYTE PTR [eax+0x4cf],0x1
100a3cdb:	eb 10                	jmp    0x100a3ced
100a3cdd:	c6 80 ce 04 00 00 01 	mov    BYTE PTR [eax+0x4ce],0x1
100a3ce4:	eb 07                	jmp    0x100a3ced
100a3ce6:	c6 80 cd 04 00 00 01 	mov    BYTE PTR [eax+0x4cd],0x1
100a3ced:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3cf2:	46                   	inc    esi
100a3cf3:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100a3cf9:	7e a5                	jle    0x100a3ca0
100a3cfb:	5e                   	pop    esi
100a3cfc:	5f                   	pop    edi
100a3cfd:	5d                   	pop    ebp
100a3cfe:	c2 10 00             	ret    0x10
