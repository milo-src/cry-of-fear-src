
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10017d80 <.text+0x16d80>:
10017d80:	55                   	push   ebp
10017d81:	8b ec                	mov    ebp,esp
10017d83:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10017d86:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10017d89:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10017d8c:	f3 0f 10 80 c4 00 00 	movss  xmm0,DWORD PTR [eax+0xc4]
10017d93:	00 
10017d94:	0f 2f 81 d0 00 00 00 	comiss xmm0,DWORD PTR [ecx+0xd0]
10017d9b:	77 5e                	ja     0x10017dfb
10017d9d:	f3 0f 10 80 c8 00 00 	movss  xmm0,DWORD PTR [eax+0xc8]
10017da4:	00 
10017da5:	0f 2f 81 d4 00 00 00 	comiss xmm0,DWORD PTR [ecx+0xd4]
10017dac:	77 4d                	ja     0x10017dfb
10017dae:	f3 0f 10 80 cc 00 00 	movss  xmm0,DWORD PTR [eax+0xcc]
10017db5:	00 
10017db6:	0f 2f 81 d8 00 00 00 	comiss xmm0,DWORD PTR [ecx+0xd8]
10017dbd:	77 3c                	ja     0x10017dfb
10017dbf:	f3 0f 10 81 c4 00 00 	movss  xmm0,DWORD PTR [ecx+0xc4]
10017dc6:	00 
10017dc7:	0f 2f 80 d0 00 00 00 	comiss xmm0,DWORD PTR [eax+0xd0]
10017dce:	77 2b                	ja     0x10017dfb
10017dd0:	f3 0f 10 81 c8 00 00 	movss  xmm0,DWORD PTR [ecx+0xc8]
10017dd7:	00 
10017dd8:	0f 2f 80 d4 00 00 00 	comiss xmm0,DWORD PTR [eax+0xd4]
10017ddf:	77 1a                	ja     0x10017dfb
10017de1:	f3 0f 10 81 cc 00 00 	movss  xmm0,DWORD PTR [ecx+0xcc]
10017de8:	00 
10017de9:	0f 2f 80 d8 00 00 00 	comiss xmm0,DWORD PTR [eax+0xd8]
10017df0:	77 09                	ja     0x10017dfb
10017df2:	b8 01 00 00 00       	mov    eax,0x1
10017df7:	5d                   	pop    ebp
10017df8:	c2 04 00             	ret    0x4
10017dfb:	33 c0                	xor    eax,eax
10017dfd:	5d                   	pop    ebp
10017dfe:	c2 04 00             	ret    0x4
