
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fd90 <.text+0x10ed90>:
1010fd90:	55                   	push   ebp
1010fd91:	8b ec                	mov    ebp,esp
1010fd93:	56                   	push   esi
1010fd94:	57                   	push   edi
1010fd95:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fd98:	8b f1                	mov    esi,ecx
1010fd9a:	57                   	push   edi
1010fd9b:	e8 60 82 f0 ff       	call   0x10018000
1010fda0:	85 c0                	test   eax,eax
1010fda2:	75 06                	jne    0x1010fdaa
1010fda4:	5f                   	pop    edi
1010fda5:	5e                   	pop    esi
1010fda6:	5d                   	pop    ebp
1010fda7:	c2 04 00             	ret    0x4
1010fdaa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fdad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fdb2:	6a 0e                	push   0xe
1010fdb4:	68 00 a6 21 10       	push   0x1021a600
1010fdb9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fdbf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fdc5:	56                   	push   esi
1010fdc6:	68 00 0a 1e 10       	push   0x101e0a00
1010fdcb:	85 d2                	test   edx,edx
1010fdcd:	74 10                	je     0x1010fddf
1010fdcf:	03 c2                	add    eax,edx
1010fdd1:	8b cf                	mov    ecx,edi
1010fdd3:	50                   	push   eax
1010fdd4:	e8 e7 af 00 00       	call   0x1011adc0
1010fdd9:	5f                   	pop    edi
1010fdda:	5e                   	pop    esi
1010fddb:	5d                   	pop    ebp
1010fddc:	c2 04 00             	ret    0x4
1010fddf:	03 01                	add    eax,DWORD PTR [ecx]
1010fde1:	8b cf                	mov    ecx,edi
1010fde3:	50                   	push   eax
1010fde4:	e8 d7 af 00 00       	call   0x1011adc0
1010fde9:	5f                   	pop    edi
1010fdea:	5e                   	pop    esi
1010fdeb:	5d                   	pop    ebp
1010fdec:	c2 04 00             	ret    0x4
