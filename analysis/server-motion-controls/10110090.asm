
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110090 <.text+0x10f090>:
10110090:	55                   	push   ebp
10110091:	8b ec                	mov    ebp,esp
10110093:	56                   	push   esi
10110094:	57                   	push   edi
10110095:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10110098:	8b f1                	mov    esi,ecx
1011009a:	57                   	push   edi
1011009b:	e8 60 7f f0 ff       	call   0x10018000
101100a0:	85 c0                	test   eax,eax
101100a2:	75 06                	jne    0x101100aa
101100a4:	5f                   	pop    edi
101100a5:	5e                   	pop    esi
101100a6:	5d                   	pop    ebp
101100a7:	c2 04 00             	ret    0x4
101100aa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101100ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101100b2:	6a 08                	push   0x8
101100b4:	68 80 a2 21 10       	push   0x1021a280
101100b9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
101100bf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101100c5:	56                   	push   esi
101100c6:	68 88 37 1e 10       	push   0x101e3788
101100cb:	85 d2                	test   edx,edx
101100cd:	74 10                	je     0x101100df
101100cf:	03 c2                	add    eax,edx
101100d1:	8b cf                	mov    ecx,edi
101100d3:	50                   	push   eax
101100d4:	e8 e7 ac 00 00       	call   0x1011adc0
101100d9:	5f                   	pop    edi
101100da:	5e                   	pop    esi
101100db:	5d                   	pop    ebp
101100dc:	c2 04 00             	ret    0x4
101100df:	03 01                	add    eax,DWORD PTR [ecx]
101100e1:	8b cf                	mov    ecx,edi
101100e3:	50                   	push   eax
101100e4:	e8 d7 ac 00 00       	call   0x1011adc0
101100e9:	5f                   	pop    edi
101100ea:	5e                   	pop    esi
101100eb:	5d                   	pop    ebp
101100ec:	c2 04 00             	ret    0x4
