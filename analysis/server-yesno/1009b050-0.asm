
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b050 <.text+0x9a050>:
1009b050:	55                   	push   ebp
1009b051:	8b ec                	mov    ebp,esp
1009b053:	56                   	push   esi
1009b054:	57                   	push   edi
1009b055:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b058:	8b f1                	mov    esi,ecx
1009b05a:	57                   	push   edi
1009b05b:	e8 a0 cf f7 ff       	call   0x10018000
1009b060:	85 c0                	test   eax,eax
1009b062:	75 06                	jne    0x1009b06a
1009b064:	5f                   	pop    edi
1009b065:	5e                   	pop    esi
1009b066:	5d                   	pop    ebp
1009b067:	c2 04 00             	ret    0x4
1009b06a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b06d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b072:	6a 08                	push   0x8
1009b074:	68 58 41 21 10       	push   0x10214158
1009b079:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b07f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b085:	56                   	push   esi
1009b086:	68 08 61 1c 10       	push   0x101c6108
1009b08b:	85 d2                	test   edx,edx
1009b08d:	74 10                	je     0x1009b09f
1009b08f:	03 c2                	add    eax,edx
1009b091:	8b cf                	mov    ecx,edi
1009b093:	50                   	push   eax
1009b094:	e8 27 fd 07 00       	call   0x1011adc0
1009b099:	5f                   	pop    edi
1009b09a:	5e                   	pop    esi
1009b09b:	5d                   	pop    ebp
1009b09c:	c2 04 00             	ret    0x4
1009b09f:	03 01                	add    eax,DWORD PTR [ecx]
1009b0a1:	8b cf                	mov    ecx,edi
1009b0a3:	50                   	push   eax
1009b0a4:	e8 17 fd 07 00       	call   0x1011adc0
1009b0a9:	5f                   	pop    edi
1009b0aa:	5e                   	pop    esi
1009b0ab:	5d                   	pop    ebp
1009b0ac:	c2 04 00             	ret    0x4
