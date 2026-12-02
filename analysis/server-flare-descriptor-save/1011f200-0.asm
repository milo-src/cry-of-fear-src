
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f200 <.text+0x11e200>:
1011f200:	55                   	push   ebp
1011f201:	8b ec                	mov    ebp,esp
1011f203:	56                   	push   esi
1011f204:	57                   	push   edi
1011f205:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f208:	8b f1                	mov    esi,ecx
1011f20a:	57                   	push   edi
1011f20b:	e8 d0 fb ff ff       	call   0x1011ede0
1011f210:	85 c0                	test   eax,eax
1011f212:	75 06                	jne    0x1011f21a
1011f214:	5f                   	pop    edi
1011f215:	5e                   	pop    esi
1011f216:	5d                   	pop    ebp
1011f217:	c2 04 00             	ret    0x4
1011f21a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f21d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f222:	6a 03                	push   0x3
1011f224:	68 20 b8 21 10       	push   0x1021b820
1011f229:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f22f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f235:	56                   	push   esi
1011f236:	68 ec 67 1e 10       	push   0x101e67ec
1011f23b:	85 d2                	test   edx,edx
1011f23d:	74 10                	je     0x1011f24f
1011f23f:	03 c2                	add    eax,edx
1011f241:	8b cf                	mov    ecx,edi
1011f243:	50                   	push   eax
1011f244:	e8 77 bb ff ff       	call   0x1011adc0
1011f249:	5f                   	pop    edi
1011f24a:	5e                   	pop    esi
1011f24b:	5d                   	pop    ebp
1011f24c:	c2 04 00             	ret    0x4
1011f24f:	03 01                	add    eax,DWORD PTR [ecx]
1011f251:	8b cf                	mov    ecx,edi
1011f253:	50                   	push   eax
1011f254:	e8 67 bb ff ff       	call   0x1011adc0
1011f259:	5f                   	pop    edi
1011f25a:	5e                   	pop    esi
1011f25b:	5d                   	pop    ebp
1011f25c:	c2 04 00             	ret    0x4
