
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110f80 <.text+0x10ff80>:
10110f80:	56                   	push   esi
10110f81:	8b f1                	mov    esi,ecx
10110f83:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110f86:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
10110f8d:	75 15                	jne    0x10110fa4
10110f8f:	83 b8 ec 01 00 00 00 	cmp    DWORD PTR [eax+0x1ec],0x0
10110f96:	75 0c                	jne    0x10110fa4
10110f98:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x10000
10110f9f:	00 01 00 
10110fa2:	eb 0d                	jmp    0x10110fb1
10110fa4:	8b 06                	mov    eax,DWORD PTR [esi]
10110fa6:	51                   	push   ecx
10110fa7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10110fae:	ff 50 08             	call   DWORD PTR [eax+0x8]
10110fb1:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
10110fb4:	f3 0f 10 86 b4 01 00 	movss  xmm0,DWORD PTR [esi+0x1b4]
10110fbb:	00 
10110fbc:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10110fc3:	76 2c                	jbe    0x10110ff1
10110fc5:	f3 0f 59 05 d8 1d 1a 	mulss  xmm0,DWORD PTR ds:0x101a1dd8
10110fcc:	10 
10110fcd:	0f 5a c0             	cvtps2pd xmm0,xmm0
10110fd0:	f2 0f 59 05 a0 13 1a 	mulsd  xmm0,QWORD PTR ds:0x101a13a0
10110fd7:	10 
10110fd8:	f2 0f 5e 05 a8 13 1a 	divsd  xmm0,QWORD PTR ds:0x101a13a8
10110fdf:	10 
10110fe0:	e8 1b ab 05 00       	call   0x1016bb00
10110fe5:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10110fe9:	f3 0f 11 86 64 01 00 	movss  DWORD PTR [esi+0x164],xmm0
10110ff0:	00 
10110ff1:	5e                   	pop    esi
10110ff2:	c3                   	ret
