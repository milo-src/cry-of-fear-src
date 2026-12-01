
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10100ce0 <.text+0xffce0>:
10100ce0:	56                   	push   esi
10100ce1:	8b f1                	mov    esi,ecx
10100ce3:	e8 18 a3 f0 ff       	call   0x1000b000
10100ce8:	8b 86 24 02 00 00    	mov    eax,DWORD PTR [esi+0x224]
10100cee:	83 e8 01             	sub    eax,0x1
10100cf1:	74 05                	je     0x10100cf8
10100cf3:	83 e8 02             	sub    eax,0x2
10100cf6:	75 2e                	jne    0x10100d26
10100cf8:	f7 86 80 01 00 00 00 	test   DWORD PTR [esi+0x180],0x10000
10100cff:	00 01 00 
10100d02:	74 22                	je     0x10100d26
10100d04:	8d 8e 68 03 00 00    	lea    ecx,[esi+0x368]
10100d0a:	e8 71 6a f1 ff       	call   0x10017780
10100d0f:	85 c0                	test   eax,eax
10100d11:	74 13                	je     0x10100d26
10100d13:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
10100d19:	e8 72 6a f1 ff       	call   0x10017790
10100d1e:	50                   	push   eax
10100d1f:	8b ce                	mov    ecx,esi
10100d21:	e8 5a 06 00 00       	call   0x10101380
10100d26:	8b ce                	mov    ecx,esi
10100d28:	5e                   	pop    esi
10100d29:	e9 92 1a fc ff       	jmp    0x100c27c0
