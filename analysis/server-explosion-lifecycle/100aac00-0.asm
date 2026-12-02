
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aac00 <.text+0xa9c00>:
100aac00:	55                   	push   ebp
100aac01:	8b ec                	mov    ebp,esp
100aac03:	56                   	push   esi
100aac04:	57                   	push   edi
100aac05:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100aac08:	8b f1                	mov    esi,ecx
100aac0a:	57                   	push   edi
100aac0b:	e8 b0 72 01 00       	call   0x100c1ec0
100aac10:	85 c0                	test   eax,eax
100aac12:	75 06                	jne    0x100aac1a
100aac14:	5f                   	pop    edi
100aac15:	5e                   	pop    esi
100aac16:	5d                   	pop    ebp
100aac17:	c2 04 00             	ret    0x4
100aac1a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100aac1d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100aac22:	6a 02                	push   0x2
100aac24:	68 50 44 21 10       	push   0x10214450
100aac29:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100aac2f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100aac35:	56                   	push   esi
100aac36:	68 cc ab 1c 10       	push   0x101cabcc
100aac3b:	85 d2                	test   edx,edx
100aac3d:	74 10                	je     0x100aac4f
100aac3f:	03 c2                	add    eax,edx
100aac41:	8b cf                	mov    ecx,edi
100aac43:	50                   	push   eax
100aac44:	e8 77 01 07 00       	call   0x1011adc0
100aac49:	5f                   	pop    edi
100aac4a:	5e                   	pop    esi
100aac4b:	5d                   	pop    ebp
100aac4c:	c2 04 00             	ret    0x4
100aac4f:	03 01                	add    eax,DWORD PTR [ecx]
100aac51:	8b cf                	mov    ecx,edi
100aac53:	50                   	push   eax
100aac54:	e8 67 01 07 00       	call   0x1011adc0
100aac59:	5f                   	pop    edi
100aac5a:	5e                   	pop    esi
100aac5b:	5d                   	pop    ebp
100aac5c:	c2 04 00             	ret    0x4
