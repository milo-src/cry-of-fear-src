
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041cb0 <.text+0x40cb0>:
10041cb0:	56                   	push   esi
10041cb1:	8b f1                	mov    esi,ecx
10041cb3:	8b 06                	mov    eax,DWORD PTR [esi]
10041cb5:	ff 90 9c 00 00 00    	call   DWORD PTR [eax+0x9c]
10041cbb:	f7 d8                	neg    eax
10041cbd:	1b c0                	sbb    eax,eax
10041cbf:	83 e0 88             	and    eax,0xffffff88
10041cc2:	05 b4 00 00 00       	add    eax,0xb4
10041cc7:	66 0f 6e c0          	movd   xmm0,eax
10041ccb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041cce:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10041cd1:	5e                   	pop    esi
10041cd2:	f3 0f 11 80 b0 00 00 	movss  DWORD PTR [eax+0xb0],xmm0
10041cd9:	00 
10041cda:	c3                   	ret
