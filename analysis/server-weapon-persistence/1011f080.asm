
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f080 <.text+0x11e080>:
1011f080:	55                   	push   ebp
1011f081:	8b ec                	mov    ebp,esp
1011f083:	56                   	push   esi
1011f084:	57                   	push   edi
1011f085:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f088:	8b f1                	mov    esi,ecx
1011f08a:	57                   	push   edi
1011f08b:	e8 50 fd ff ff       	call   0x1011ede0
1011f090:	85 c0                	test   eax,eax
1011f092:	75 06                	jne    0x1011f09a
1011f094:	5f                   	pop    edi
1011f095:	5e                   	pop    esi
1011f096:	5d                   	pop    ebp
1011f097:	c2 04 00             	ret    0x4
1011f09a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f09d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f0a2:	6a 04                	push   0x4
1011f0a4:	68 c0 b7 21 10       	push   0x1021b7c0
1011f0a9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f0af:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f0b5:	56                   	push   esi
1011f0b6:	68 30 68 1e 10       	push   0x101e6830
1011f0bb:	85 d2                	test   edx,edx
1011f0bd:	74 10                	je     0x1011f0cf
1011f0bf:	03 c2                	add    eax,edx
1011f0c1:	8b cf                	mov    ecx,edi
1011f0c3:	50                   	push   eax
1011f0c4:	e8 f7 bc ff ff       	call   0x1011adc0
1011f0c9:	5f                   	pop    edi
1011f0ca:	5e                   	pop    esi
1011f0cb:	5d                   	pop    ebp
1011f0cc:	c2 04 00             	ret    0x4
1011f0cf:	03 01                	add    eax,DWORD PTR [ecx]
1011f0d1:	8b cf                	mov    ecx,edi
1011f0d3:	50                   	push   eax
1011f0d4:	e8 e7 bc ff ff       	call   0x1011adc0
1011f0d9:	5f                   	pop    edi
1011f0da:	5e                   	pop    esi
1011f0db:	5d                   	pop    ebp
1011f0dc:	c2 04 00             	ret    0x4
