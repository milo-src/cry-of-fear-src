
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e08b0 <.text+0xdf8b0>:
100e08b0:	55                   	push   ebp
100e08b1:	8b ec                	mov    ebp,esp
100e08b3:	51                   	push   ecx
100e08b4:	53                   	push   ebx
100e08b5:	56                   	push   esi
100e08b6:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100e08b9:	8b d9                	mov    ebx,ecx
100e08bb:	57                   	push   edi
100e08bc:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100e08bf:	90                   	nop
100e08c0:	83 fe 0d             	cmp    esi,0xd
100e08c3:	75 0d                	jne    0x100e08d2
100e08c5:	3b fe                	cmp    edi,esi
100e08c7:	74 09                	je     0x100e08d2
100e08c9:	8b f7                	mov    esi,edi
100e08cb:	bf 0d 00 00 00       	mov    edi,0xd
100e08d0:	eb ee                	jmp    0x100e08c0
100e08d2:	56                   	push   esi
100e08d3:	8b cb                	mov    ecx,ebx
100e08d5:	e8 16 43 00 00       	call   0x100e4bf0
100e08da:	84 c0                	test   al,al
100e08dc:	74 14                	je     0x100e08f2
100e08de:	57                   	push   edi
100e08df:	8b cb                	mov    ecx,ebx
100e08e1:	e8 0a 43 00 00       	call   0x100e4bf0
100e08e6:	84 c0                	test   al,al
100e08e8:	75 08                	jne    0x100e08f2
100e08ea:	8b c6                	mov    eax,esi
100e08ec:	8b f7                	mov    esi,edi
100e08ee:	8b f8                	mov    edi,eax
100e08f0:	eb ce                	jmp    0x100e08c0
100e08f2:	68 b8 dc 1a 10       	push   0x101adcb8
