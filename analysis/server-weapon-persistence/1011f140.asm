
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f140 <.text+0x11e140>:
1011f140:	55                   	push   ebp
1011f141:	8b ec                	mov    ebp,esp
1011f143:	56                   	push   esi
1011f144:	57                   	push   edi
1011f145:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f148:	8b f1                	mov    esi,ecx
1011f14a:	57                   	push   edi
1011f14b:	e8 90 fc ff ff       	call   0x1011ede0
1011f150:	85 c0                	test   eax,eax
1011f152:	75 06                	jne    0x1011f15a
1011f154:	5f                   	pop    edi
1011f155:	5e                   	pop    esi
1011f156:	5d                   	pop    ebp
1011f157:	c2 04 00             	ret    0x4
1011f15a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f15d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f162:	6a 01                	push   0x1
1011f164:	68 10 b8 21 10       	push   0x1021b810
1011f169:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f16f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f175:	56                   	push   esi
1011f176:	68 4c 68 1e 10       	push   0x101e684c
1011f17b:	85 d2                	test   edx,edx
1011f17d:	74 10                	je     0x1011f18f
1011f17f:	03 c2                	add    eax,edx
1011f181:	8b cf                	mov    ecx,edi
1011f183:	50                   	push   eax
1011f184:	e8 37 bc ff ff       	call   0x1011adc0
1011f189:	5f                   	pop    edi
1011f18a:	5e                   	pop    esi
1011f18b:	5d                   	pop    ebp
1011f18c:	c2 04 00             	ret    0x4
1011f18f:	03 01                	add    eax,DWORD PTR [ecx]
1011f191:	8b cf                	mov    ecx,edi
1011f193:	50                   	push   eax
1011f194:	e8 27 bc ff ff       	call   0x1011adc0
1011f199:	5f                   	pop    edi
1011f19a:	5e                   	pop    esi
1011f19b:	5d                   	pop    ebp
1011f19c:	c2 04 00             	ret    0x4
