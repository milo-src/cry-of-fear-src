
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fcd0 <.text+0x10ecd0>:
1010fcd0:	55                   	push   ebp
1010fcd1:	8b ec                	mov    ebp,esp
1010fcd3:	56                   	push   esi
1010fcd4:	57                   	push   edi
1010fcd5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fcd8:	8b f1                	mov    esi,ecx
1010fcda:	57                   	push   edi
1010fcdb:	e8 20 83 f0 ff       	call   0x10018000
1010fce0:	85 c0                	test   eax,eax
1010fce2:	75 06                	jne    0x1010fcea
1010fce4:	5f                   	pop    edi
1010fce5:	5e                   	pop    esi
1010fce6:	5d                   	pop    ebp
1010fce7:	c2 04 00             	ret    0x4
1010fcea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fced:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fcf2:	6a 04                	push   0x4
1010fcf4:	68 60 a3 21 10       	push   0x1021a360
1010fcf9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fcff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fd05:	56                   	push   esi
1010fd06:	68 f0 3b 1e 10       	push   0x101e3bf0
1010fd0b:	85 d2                	test   edx,edx
1010fd0d:	74 10                	je     0x1010fd1f
1010fd0f:	03 c2                	add    eax,edx
1010fd11:	8b cf                	mov    ecx,edi
1010fd13:	50                   	push   eax
1010fd14:	e8 a7 b0 00 00       	call   0x1011adc0
1010fd19:	5f                   	pop    edi
1010fd1a:	5e                   	pop    esi
1010fd1b:	5d                   	pop    ebp
1010fd1c:	c2 04 00             	ret    0x4
1010fd1f:	03 01                	add    eax,DWORD PTR [ecx]
1010fd21:	8b cf                	mov    ecx,edi
1010fd23:	50                   	push   eax
1010fd24:	e8 97 b0 00 00       	call   0x1011adc0
1010fd29:	5f                   	pop    edi
1010fd2a:	5e                   	pop    esi
1010fd2b:	5d                   	pop    ebp
1010fd2c:	c2 04 00             	ret    0x4
