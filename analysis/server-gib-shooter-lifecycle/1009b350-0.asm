
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b350 <.text+0x9a350>:
1009b350:	55                   	push   ebp
1009b351:	8b ec                	mov    ebp,esp
1009b353:	56                   	push   esi
1009b354:	57                   	push   edi
1009b355:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b358:	8b f1                	mov    esi,ecx
1009b35a:	57                   	push   edi
1009b35b:	e8 60 77 06 00       	call   0x10102ac0
1009b360:	85 c0                	test   eax,eax
1009b362:	75 06                	jne    0x1009b36a
1009b364:	5f                   	pop    edi
1009b365:	5e                   	pop    esi
1009b366:	5d                   	pop    ebp
1009b367:	c2 04 00             	ret    0x4
1009b36a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b36d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b372:	6a 0c                	push   0xc
1009b374:	68 a0 3b 21 10       	push   0x10213ba0
1009b379:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b37f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b385:	56                   	push   esi
1009b386:	68 04 13 1c 10       	push   0x101c1304
1009b38b:	85 d2                	test   edx,edx
1009b38d:	74 10                	je     0x1009b39f
1009b38f:	03 c2                	add    eax,edx
1009b391:	8b cf                	mov    ecx,edi
1009b393:	50                   	push   eax
1009b394:	e8 27 fa 07 00       	call   0x1011adc0
1009b399:	5f                   	pop    edi
1009b39a:	5e                   	pop    esi
1009b39b:	5d                   	pop    ebp
1009b39c:	c2 04 00             	ret    0x4
1009b39f:	03 01                	add    eax,DWORD PTR [ecx]
1009b3a1:	8b cf                	mov    ecx,edi
1009b3a3:	50                   	push   eax
1009b3a4:	e8 17 fa 07 00       	call   0x1011adc0
1009b3a9:	5f                   	pop    edi
1009b3aa:	5e                   	pop    esi
1009b3ab:	5d                   	pop    ebp
1009b3ac:	c2 04 00             	ret    0x4
