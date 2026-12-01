
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10013fb0 <.text+0x12fb0>:
10013fb0:	56                   	push   esi
10013fb1:	8b f1                	mov    esi,ecx
10013fb3:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
10013fb6:	85 c9                	test   ecx,ecx
10013fb8:	74 05                	je     0x10013fbf
10013fba:	8b 01                	mov    eax,DWORD PTR [ecx]
10013fbc:	ff 50 40             	call   DWORD PTR [eax+0x40]
10013fbf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10013fc2:	5e                   	pop    esi
10013fc3:	0f b6 80 a4 01 00 00 	movzx  eax,BYTE PTR [eax+0x1a4]
10013fca:	83 f0 ff             	xor    eax,0xffffffff
10013fcd:	83 e0 01             	and    eax,0x1
10013fd0:	c1 e0 04             	shl    eax,0x4
10013fd3:	c3                   	ret
