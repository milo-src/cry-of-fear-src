
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002aed0 <.text+0x29ed0>:
1002aed0:	56                   	push   esi
1002aed1:	57                   	push   edi
1002aed2:	8b f9                	mov    edi,ecx
1002aed4:	33 f6                	xor    esi,esi
1002aed6:	6a 0a                	push   0xa
1002aed8:	6a f6                	push   0xfffffff6
1002aeda:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002aee0:	83 c4 04             	add    esp,0x4
1002aee3:	8b cf                	mov    ecx,edi
1002aee5:	66 0f 6e c0          	movd   xmm0,eax
1002aee9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1002aeec:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002aef1:	56                   	push   esi
1002aef2:	e8 79 3c fe ff       	call   0x1000eb70
1002aef7:	46                   	inc    esi
1002aef8:	dd d8                	fstp   st(0)
1002aefa:	83 fe 03             	cmp    esi,0x3
1002aefd:	7c d7                	jl     0x1002aed6
1002aeff:	8b cf                	mov    ecx,edi
1002af01:	5f                   	pop    edi
1002af02:	5e                   	pop    esi
1002af03:	e9 28 55 09 00       	jmp    0x100c0430
