
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f1ec0 <.text+0xf0ec0>:
100f1ec0:	53                   	push   ebx
100f1ec1:	8b d9                	mov    ebx,ecx
100f1ec3:	56                   	push   esi
100f1ec4:	57                   	push   edi
100f1ec5:	33 ff                	xor    edi,edi
100f1ec7:	8d b3 40 25 00 00    	lea    esi,[ebx+0x2540]
100f1ecd:	0f 1f 00             	nop    DWORD PTR [eax]
100f1ed0:	8b 06                	mov    eax,DWORD PTR [esi]
100f1ed2:	3b 86 80 00 00 00    	cmp    eax,DWORD PTR [esi+0x80]
100f1ed8:	74 41                	je     0x100f1f1b
100f1eda:	89 86 80 00 00 00    	mov    DWORD PTR [esi+0x80],eax
100f1ee0:	85 c0                	test   eax,eax
100f1ee2:	79 06                	jns    0x100f1eea
100f1ee4:	c7 06 00 00 00 00    	mov    DWORD PTR [esi],0x0
100f1eea:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100f1eed:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f1ef3:	6a 00                	push   0x0
100f1ef5:	ff 35 e8 64 22 10    	push   DWORD PTR ds:0x102264e8
100f1efb:	6a 01                	push   0x1
100f1efd:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f1f03:	57                   	push   edi
100f1f04:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f1f0a:	ff 36                	push   DWORD PTR [esi]
100f1f0c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f1f12:	83 c4 18             	add    esp,0x18
100f1f15:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f1f1b:	47                   	inc    edi
100f1f1c:	83 c6 04             	add    esi,0x4
100f1f1f:	83 ff 20             	cmp    edi,0x20
100f1f22:	7c ac                	jl     0x100f1ed0
100f1f24:	5f                   	pop    edi
100f1f25:	5e                   	pop    esi
100f1f26:	5b                   	pop    ebx
100f1f27:	c3                   	ret
