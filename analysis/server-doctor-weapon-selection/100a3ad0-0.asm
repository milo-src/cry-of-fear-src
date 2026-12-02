
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a3ad0 <.text+0xa2ad0>:
100a3ad0:	55                   	push   ebp
100a3ad1:	8b ec                	mov    ebp,esp
100a3ad3:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a3ad7:	56                   	push   esi
100a3ad8:	8b f1                	mov    esi,ecx
100a3ada:	74 2f                	je     0x100a3b0b
100a3adc:	68 30 21 1a 10       	push   0x101a2130
100a3ae1:	6a 00                	push   0x0
100a3ae3:	e8 78 49 07 00       	call   0x10118460
100a3ae8:	83 c4 08             	add    esp,0x8
100a3aeb:	85 c0                	test   eax,eax
100a3aed:	74 1c                	je     0x100a3b0b
100a3aef:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a3af2:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
100a3af5:	e8 e6 ea f6 ff       	call   0x100125e0
100a3afa:	83 c4 04             	add    esp,0x4
100a3afd:	8d 88 b0 05 00 00    	lea    ecx,[eax+0x5b0]
100a3b03:	8b 86 48 02 00 00    	mov    eax,DWORD PTR [esi+0x248]
100a3b09:	89 01                	mov    DWORD PTR [ecx],eax
100a3b0b:	5e                   	pop    esi
100a3b0c:	5d                   	pop    ebp
100a3b0d:	c2 10 00             	ret    0x10
