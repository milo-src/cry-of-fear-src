
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100a8f80 <.text+0xa7f80>:
100a8f80:	53                   	push   ebx
100a8f81:	56                   	push   esi
100a8f82:	57                   	push   edi
100a8f83:	8b d9                	mov    ebx,ecx
100a8f85:	bf 01 00 00 00       	mov    edi,0x1
100a8f8a:	be ca 6c 55 10       	mov    esi,0x10556cca
100a8f8f:	90                   	nop
100a8f90:	8d 46 fa             	lea    eax,[esi-0x6]
100a8f93:	50                   	push   eax
100a8f94:	57                   	push   edi
100a8f95:	ff 15 5c 26 1b 10    	call   DWORD PTR ds:0x101b265c
100a8f9b:	83 c4 08             	add    esp,0x8
100a8f9e:	80 3e 00             	cmp    BYTE PTR [esi],0x0
100a8fa1:	74 0c                	je     0x100a8faf
100a8fa3:	8b 83 e0 13 00 00    	mov    eax,DWORD PTR [ebx+0x13e0]
100a8fa9:	89 b8 50 68 02 00    	mov    DWORD PTR [eax+0x26850],edi
100a8faf:	83 c6 14             	add    esi,0x14
100a8fb2:	47                   	inc    edi
100a8fb3:	81 fe b6 71 55 10    	cmp    esi,0x105571b6
100a8fb9:	7c d5                	jl     0x100a8f90
100a8fbb:	5f                   	pop    edi
100a8fbc:	5e                   	pop    esi
100a8fbd:	5b                   	pop    ebx
100a8fbe:	c3                   	ret
