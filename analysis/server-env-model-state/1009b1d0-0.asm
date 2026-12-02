
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b1d0 <.text+0x9a1d0>:
1009b1d0:	55                   	push   ebp
1009b1d1:	8b ec                	mov    ebp,esp
1009b1d3:	56                   	push   esi
1009b1d4:	57                   	push   edi
1009b1d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b1d8:	8b f1                	mov    esi,ecx
1009b1da:	57                   	push   edi
1009b1db:	e8 c0 38 f7 ff       	call   0x1000eaa0
1009b1e0:	85 c0                	test   eax,eax
1009b1e2:	75 06                	jne    0x1009b1ea
1009b1e4:	5f                   	pop    edi
1009b1e5:	5e                   	pop    esi
1009b1e6:	5d                   	pop    ebp
1009b1e7:	c2 04 00             	ret    0x4
1009b1ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b1ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b1f2:	6a 08                	push   0x8
1009b1f4:	68 d8 40 21 10       	push   0x102140d8
1009b1f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b1ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b205:	56                   	push   esi
1009b206:	68 48 11 1c 10       	push   0x101c1148
1009b20b:	85 d2                	test   edx,edx
1009b20d:	74 10                	je     0x1009b21f
1009b20f:	03 c2                	add    eax,edx
1009b211:	8b cf                	mov    ecx,edi
1009b213:	50                   	push   eax
1009b214:	e8 a7 fb 07 00       	call   0x1011adc0
1009b219:	5f                   	pop    edi
1009b21a:	5e                   	pop    esi
1009b21b:	5d                   	pop    ebp
1009b21c:	c2 04 00             	ret    0x4
1009b21f:	03 01                	add    eax,DWORD PTR [ecx]
1009b221:	8b cf                	mov    ecx,edi
1009b223:	50                   	push   eax
1009b224:	e8 97 fb 07 00       	call   0x1011adc0
1009b229:	5f                   	pop    edi
1009b22a:	5e                   	pop    esi
1009b22b:	5d                   	pop    ebp
1009b22c:	c2 04 00             	ret    0x4
