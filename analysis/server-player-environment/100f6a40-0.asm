
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f6a40 <.text+0xf5a40>:
100f6a40:	55                   	push   ebp
100f6a41:	8b ec                	mov    ebp,esp
100f6a43:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100f6a46:	85 c0                	test   eax,eax
100f6a48:	79 07                	jns    0x100f6a51
100f6a4a:	b8 05 00 00 00       	mov    eax,0x5
100f6a4f:	5d                   	pop    ebp
100f6a50:	c3                   	ret
100f6a51:	75 07                	jne    0x100f6a5a
100f6a53:	b8 01 00 00 00       	mov    eax,0x1
100f6a58:	5d                   	pop    ebp
100f6a59:	c3                   	ret
100f6a5a:	66 0f 6e 45 0c       	movd   xmm0,DWORD PTR [ebp+0xc]
100f6a5f:	66 0f 6e c8          	movd   xmm1,eax
100f6a63:	0f 5b c9             	cvtdq2ps xmm1,xmm1
100f6a66:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100f6a69:	f3 0f 5e c8          	divss  xmm1,xmm0
100f6a6d:	f2 0f 10 05 00 99 1a 	movsd  xmm0,QWORD PTR ds:0x101a9900
100f6a74:	10 
100f6a75:	0f 5a c9             	cvtps2pd xmm1,xmm1
100f6a78:	66 0f 2f c1          	comisd xmm0,xmm1
100f6a7c:	76 07                	jbe    0x100f6a85
100f6a7e:	b8 02 00 00 00       	mov    eax,0x2
100f6a83:	5d                   	pop    ebp
100f6a84:	c3                   	ret
100f6a85:	f2 0f 10 05 50 9b 1a 	movsd  xmm0,QWORD PTR ds:0x101a9b50
100f6a8c:	10 
100f6a8d:	33 c0                	xor    eax,eax
100f6a8f:	66 0f 2f c1          	comisd xmm0,xmm1
100f6a93:	0f 96 c0             	setbe  al
100f6a96:	83 c0 03             	add    eax,0x3
100f6a99:	5d                   	pop    ebp
100f6a9a:	c3                   	ret
