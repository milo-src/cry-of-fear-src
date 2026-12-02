
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009aec0 <.text+0x99ec0>:
1009aec0:	55                   	push   ebp
1009aec1:	8b ec                	mov    ebp,esp
1009aec3:	56                   	push   esi
1009aec4:	57                   	push   edi
1009aec5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009aec8:	8b f1                	mov    esi,ecx
1009aeca:	57                   	push   edi
1009aecb:	e8 30 d1 f7 ff       	call   0x10018000
1009aed0:	85 c0                	test   eax,eax
1009aed2:	75 06                	jne    0x1009aeda
1009aed4:	5f                   	pop    edi
1009aed5:	5e                   	pop    esi
1009aed6:	5d                   	pop    ebp
1009aed7:	c2 04 00             	ret    0x4
1009aeda:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009aedd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009aee2:	6a 01                	push   0x1
1009aee4:	68 c8 40 21 10       	push   0x102140c8
1009aee9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009aeef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009aef5:	56                   	push   esi
1009aef6:	68 64 4d 1c 10       	push   0x101c4d64
1009aefb:	85 d2                	test   edx,edx
1009aefd:	74 10                	je     0x1009af0f
1009aeff:	03 c2                	add    eax,edx
1009af01:	8b cf                	mov    ecx,edi
1009af03:	50                   	push   eax
1009af04:	e8 b7 fe 07 00       	call   0x1011adc0
1009af09:	5f                   	pop    edi
1009af0a:	5e                   	pop    esi
1009af0b:	5d                   	pop    ebp
1009af0c:	c2 04 00             	ret    0x4
1009af0f:	03 01                	add    eax,DWORD PTR [ecx]
1009af11:	8b cf                	mov    ecx,edi
1009af13:	50                   	push   eax
1009af14:	e8 a7 fe 07 00       	call   0x1011adc0
1009af19:	5f                   	pop    edi
1009af1a:	5e                   	pop    esi
1009af1b:	5d                   	pop    ebp
1009af1c:	c2 04 00             	ret    0x4
