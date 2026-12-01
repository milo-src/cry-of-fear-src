
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b2f0 <.text+0x9a2f0>:
1009b2f0:	55                   	push   ebp
1009b2f1:	8b ec                	mov    ebp,esp
1009b2f3:	56                   	push   esi
1009b2f4:	57                   	push   edi
1009b2f5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b2f8:	8b f1                	mov    esi,ecx
1009b2fa:	57                   	push   edi
1009b2fb:	e8 50 00 00 00       	call   0x1009b350
1009b300:	85 c0                	test   eax,eax
1009b302:	75 06                	jne    0x1009b30a
1009b304:	5f                   	pop    edi
1009b305:	5e                   	pop    esi
1009b306:	5d                   	pop    ebp
1009b307:	c2 04 00             	ret    0x4
1009b30a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b30d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b312:	6a 05                	push   0x5
1009b314:	68 70 3c 21 10       	push   0x10213c70
1009b319:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b31f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b325:	56                   	push   esi
1009b326:	68 f0 15 1c 10       	push   0x101c15f0
1009b32b:	85 d2                	test   edx,edx
1009b32d:	74 10                	je     0x1009b33f
1009b32f:	03 c2                	add    eax,edx
1009b331:	8b cf                	mov    ecx,edi
1009b333:	50                   	push   eax
1009b334:	e8 87 fa 07 00       	call   0x1011adc0
1009b339:	5f                   	pop    edi
1009b33a:	5e                   	pop    esi
1009b33b:	5d                   	pop    ebp
1009b33c:	c2 04 00             	ret    0x4
1009b33f:	03 01                	add    eax,DWORD PTR [ecx]
1009b341:	8b cf                	mov    ecx,edi
1009b343:	50                   	push   eax
1009b344:	e8 77 fa 07 00       	call   0x1011adc0
1009b349:	5f                   	pop    edi
1009b34a:	5e                   	pop    esi
1009b34b:	5d                   	pop    ebp
1009b34c:	c2 04 00             	ret    0x4
