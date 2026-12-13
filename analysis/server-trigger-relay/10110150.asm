
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110150 <.text+0x10f150>:
10110150:	55                   	push   ebp
10110151:	8b ec                	mov    ebp,esp
10110153:	56                   	push   esi
10110154:	57                   	push   edi
10110155:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10110158:	8b f1                	mov    esi,ecx
1011015a:	57                   	push   edi
1011015b:	e8 60 29 ff ff       	call   0x10102ac0
10110160:	85 c0                	test   eax,eax
10110162:	75 06                	jne    0x1011016a
10110164:	5f                   	pop    edi
10110165:	5e                   	pop    esi
10110166:	5d                   	pop    ebp
10110167:	c2 04 00             	ret    0x4
1011016a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011016d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110172:	6a 02                	push   0x2
10110174:	68 a0 a5 21 10       	push   0x1021a5a0
10110179:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011017f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10110185:	56                   	push   esi
10110186:	68 f0 05 1e 10       	push   0x101e05f0
1011018b:	85 d2                	test   edx,edx
1011018d:	74 10                	je     0x1011019f
1011018f:	03 c2                	add    eax,edx
10110191:	8b cf                	mov    ecx,edi
10110193:	50                   	push   eax
10110194:	e8 27 ac 00 00       	call   0x1011adc0
10110199:	5f                   	pop    edi
1011019a:	5e                   	pop    esi
1011019b:	5d                   	pop    ebp
1011019c:	c2 04 00             	ret    0x4
1011019f:	03 01                	add    eax,DWORD PTR [ecx]
101101a1:	8b cf                	mov    ecx,edi
101101a3:	50                   	push   eax
101101a4:	e8 17 ac 00 00       	call   0x1011adc0
101101a9:	5f                   	pop    edi
101101aa:	5e                   	pop    esi
101101ab:	5d                   	pop    ebp
101101ac:	c2 04 00             	ret    0x4
