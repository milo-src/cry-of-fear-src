
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1f00 <.text+0xa0f00>:
100a1f00:	55                   	push   ebp
100a1f01:	8b ec                	mov    ebp,esp
100a1f03:	56                   	push   esi
100a1f04:	8b f1                	mov    esi,ecx
100a1f06:	ff b6 e8 00 00 00    	push   DWORD PTR [esi+0xe8]
100a1f0c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a1f0f:	e8 8c 64 f7 ff       	call   0x100183a0
100a1f14:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
100a1f1a:	85 c0                	test   eax,eax
100a1f1c:	74 0f                	je     0x100a1f2d
100a1f1e:	33 c0                	xor    eax,eax
100a1f20:	85 c9                	test   ecx,ecx
100a1f22:	0f 94 c0             	sete   al
100a1f25:	89 86 e8 00 00 00    	mov    DWORD PTR [esi+0xe8],eax
100a1f2b:	eb 02                	jmp    0x100a1f2f
100a1f2d:	8b c1                	mov    eax,ecx
100a1f2f:	85 c0                	test   eax,eax
100a1f31:	74 1b                	je     0x100a1f4e
100a1f33:	8b 06                	mov    eax,DWORD PTR [esi]
100a1f35:	51                   	push   ecx
100a1f36:	8b ce                	mov    ecx,esi
100a1f38:	c7 46 78 00 4a 09 10 	mov    DWORD PTR [esi+0x78],0x10094a00
100a1f3f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a1f46:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a1f49:	5e                   	pop    esi
100a1f4a:	5d                   	pop    ebp
100a1f4b:	c2 10 00             	ret    0x10
100a1f4e:	8b ce                	mov    ecx,esi
100a1f50:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
100a1f57:	e8 74 5b f7 ff       	call   0x10017ad0
100a1f5c:	5e                   	pop    esi
100a1f5d:	5d                   	pop    ebp
100a1f5e:	c2 10 00             	ret    0x10
