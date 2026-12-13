
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f320 <.text+0x11e320>:
1011f320:	55                   	push   ebp
1011f321:	8b ec                	mov    ebp,esp
1011f323:	56                   	push   esi
1011f324:	57                   	push   edi
1011f325:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f328:	8b f1                	mov    esi,ecx
1011f32a:	57                   	push   edi
1011f32b:	e8 b0 fa ff ff       	call   0x1011ede0
1011f330:	85 c0                	test   eax,eax
1011f332:	75 06                	jne    0x1011f33a
1011f334:	5f                   	pop    edi
1011f335:	5e                   	pop    esi
1011f336:	5d                   	pop    ebp
1011f337:	c2 04 00             	ret    0x4
1011f33a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f33d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f342:	6a 03                	push   0x3
1011f344:	68 40 b5 21 10       	push   0x1021b540
1011f349:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f34f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f355:	56                   	push   esi
1011f356:	68 84 67 1e 10       	push   0x101e6784
1011f35b:	85 d2                	test   edx,edx
1011f35d:	74 10                	je     0x1011f36f
1011f35f:	03 c2                	add    eax,edx
1011f361:	8b cf                	mov    ecx,edi
1011f363:	50                   	push   eax
1011f364:	e8 57 ba ff ff       	call   0x1011adc0
1011f369:	5f                   	pop    edi
1011f36a:	5e                   	pop    esi
1011f36b:	5d                   	pop    ebp
1011f36c:	c2 04 00             	ret    0x4
1011f36f:	03 01                	add    eax,DWORD PTR [ecx]
1011f371:	8b cf                	mov    ecx,edi
1011f373:	50                   	push   eax
1011f374:	e8 47 ba ff ff       	call   0x1011adc0
1011f379:	5f                   	pop    edi
1011f37a:	5e                   	pop    esi
1011f37b:	5d                   	pop    ebp
1011f37c:	c2 04 00             	ret    0x4
