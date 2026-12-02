
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d240 <.text+0x7c240>:
1007d240:	55                   	push   ebp
1007d241:	8b ec                	mov    ebp,esp
1007d243:	56                   	push   esi
1007d244:	57                   	push   edi
1007d245:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1007d248:	8b f1                	mov    esi,ecx
1007d24a:	57                   	push   edi
1007d24b:	e8 b0 ad f9 ff       	call   0x10018000
1007d250:	85 c0                	test   eax,eax
1007d252:	75 06                	jne    0x1007d25a
1007d254:	5f                   	pop    edi
1007d255:	5e                   	pop    esi
1007d256:	5d                   	pop    ebp
1007d257:	c2 04 00             	ret    0x4
1007d25a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007d25d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007d262:	6a 03                	push   0x3
1007d264:	68 60 2f 21 10       	push   0x10212f60
1007d269:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1007d26f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007d275:	56                   	push   esi
1007d276:	68 7c c7 1b 10       	push   0x101bc77c
1007d27b:	85 d2                	test   edx,edx
1007d27d:	74 10                	je     0x1007d28f
1007d27f:	03 c2                	add    eax,edx
1007d281:	8b cf                	mov    ecx,edi
1007d283:	50                   	push   eax
1007d284:	e8 37 db 09 00       	call   0x1011adc0
1007d289:	5f                   	pop    edi
1007d28a:	5e                   	pop    esi
1007d28b:	5d                   	pop    ebp
1007d28c:	c2 04 00             	ret    0x4
1007d28f:	03 01                	add    eax,DWORD PTR [ecx]
1007d291:	8b cf                	mov    ecx,edi
1007d293:	50                   	push   eax
1007d294:	e8 27 db 09 00       	call   0x1011adc0
1007d299:	5f                   	pop    edi
1007d29a:	5e                   	pop    esi
1007d29b:	5d                   	pop    ebp
1007d29c:	c2 04 00             	ret    0x4
