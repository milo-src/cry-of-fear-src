
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fa90 <.text+0x10ea90>:
1010fa90:	55                   	push   ebp
1010fa91:	8b ec                	mov    ebp,esp
1010fa93:	56                   	push   esi
1010fa94:	57                   	push   edi
1010fa95:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fa98:	8b f1                	mov    esi,ecx
1010fa9a:	57                   	push   edi
1010fa9b:	e8 60 85 f0 ff       	call   0x10018000
1010faa0:	85 c0                	test   eax,eax
1010faa2:	75 06                	jne    0x1010faaa
1010faa4:	5f                   	pop    edi
1010faa5:	5e                   	pop    esi
1010faa6:	5d                   	pop    ebp
1010faa7:	c2 04 00             	ret    0x4
1010faaa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010faad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fab2:	6a 10                	push   0x10
1010fab4:	68 90 a0 21 10       	push   0x1021a090
1010fab9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fabf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fac5:	56                   	push   esi
1010fac6:	68 ec 13 1e 10       	push   0x101e13ec
1010facb:	85 d2                	test   edx,edx
1010facd:	74 10                	je     0x1010fadf
1010facf:	03 c2                	add    eax,edx
1010fad1:	8b cf                	mov    ecx,edi
1010fad3:	50                   	push   eax
1010fad4:	e8 e7 b2 00 00       	call   0x1011adc0
1010fad9:	5f                   	pop    edi
1010fada:	5e                   	pop    esi
1010fadb:	5d                   	pop    ebp
1010fadc:	c2 04 00             	ret    0x4
1010fadf:	03 01                	add    eax,DWORD PTR [ecx]
1010fae1:	8b cf                	mov    ecx,edi
1010fae3:	50                   	push   eax
1010fae4:	e8 d7 b2 00 00       	call   0x1011adc0
1010fae9:	5f                   	pop    edi
1010faea:	5e                   	pop    esi
1010faeb:	5d                   	pop    ebp
1010faec:	c2 04 00             	ret    0x4
