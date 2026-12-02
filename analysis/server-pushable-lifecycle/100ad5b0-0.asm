
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad5b0 <.text+0xac5b0>:
100ad5b0:	56                   	push   esi
100ad5b1:	57                   	push   edi
100ad5b2:	8b f9                	mov    edi,ecx
100ad5b4:	be 1c 45 21 10       	mov    esi,0x1021451c
100ad5b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100ad5c0:	ff 36                	push   DWORD PTR [esi]
100ad5c2:	e8 69 94 06 00       	call   0x10116a30
100ad5c7:	83 c6 04             	add    esi,0x4
100ad5ca:	83 c4 04             	add    esp,0x4
100ad5cd:	81 fe 28 45 21 10    	cmp    esi,0x10214528
100ad5d3:	7c eb                	jl     0x100ad5c0
100ad5d5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ad5d8:	f6 80 a4 01 00 00 80 	test   BYTE PTR [eax+0x1a4],0x80
100ad5df:	74 09                	je     0x100ad5ea
100ad5e1:	8b cf                	mov    ecx,edi
100ad5e3:	5f                   	pop    edi
100ad5e4:	5e                   	pop    esi
100ad5e5:	e9 16 fe ff ff       	jmp    0x100ad400
100ad5ea:	5f                   	pop    edi
100ad5eb:	5e                   	pop    esi
100ad5ec:	c3                   	ret
