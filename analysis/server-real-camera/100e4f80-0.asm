
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e4f80 <.text+0xe3f80>:
100e4f80:	56                   	push   esi
100e4f81:	8b f1                	mov    esi,ecx
100e4f83:	8b 8e 10 25 00 00    	mov    ecx,DWORD PTR [esi+0x2510]
100e4f89:	85 c9                	test   ecx,ecx
100e4f8b:	74 08                	je     0x100e4f95
100e4f8d:	8b 01                	mov    eax,DWORD PTR [ecx]
100e4f8f:	ff 90 e0 00 00 00    	call   DWORD PTR [eax+0xe0]
100e4f95:	8d 8e dc 24 00 00    	lea    ecx,[esi+0x24dc]
100e4f9b:	e8 e0 27 f3 ff       	call   0x10017780
100e4fa0:	85 c0                	test   eax,eax
100e4fa2:	75 55                	jne    0x100e4ff9
100e4fa4:	39 86 0c 23 00 00    	cmp    DWORD PTR [esi+0x230c],eax
100e4faa:	75 4d                	jne    0x100e4ff9
100e4fac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e4fb1:	f3 0f 10 86 08 03 00 	movss  xmm0,DWORD PTR [esi+0x308]
100e4fb8:	00 
100e4fb9:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100e4fbc:	77 3b                	ja     0x100e4ff9
100e4fbe:	8b 06                	mov    eax,DWORD PTR [esi]
100e4fc0:	8b ce                	mov    ecx,esi
100e4fc2:	ff 90 5c 02 00 00    	call   DWORD PTR [eax+0x25c]
100e4fc8:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
100e4fce:	85 c9                	test   ecx,ecx
100e4fd0:	74 27                	je     0x100e4ff9
100e4fd2:	83 b9 60 01 00 00 00 	cmp    DWORD PTR [ecx+0x160],0x0
100e4fd9:	75 15                	jne    0x100e4ff0
100e4fdb:	89 b1 60 01 00 00    	mov    DWORD PTR [ecx+0x160],esi
100e4fe1:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
100e4fe7:	83 b9 60 01 00 00 00 	cmp    DWORD PTR [ecx+0x160],0x0
100e4fee:	74 09                	je     0x100e4ff9
100e4ff0:	8b 01                	mov    eax,DWORD PTR [ecx]
100e4ff2:	5e                   	pop    esi
100e4ff3:	ff a0 58 01 00 00    	jmp    DWORD PTR [eax+0x158]
100e4ff9:	5e                   	pop    esi
100e4ffa:	c3                   	ret
