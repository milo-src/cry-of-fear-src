
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110030 <.text+0x10f030>:
10110030:	55                   	push   ebp
10110031:	8b ec                	mov    ebp,esp
10110033:	56                   	push   esi
10110034:	57                   	push   edi
10110035:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10110038:	8b f1                	mov    esi,ecx
1011003a:	57                   	push   edi
1011003b:	e8 e0 2a ff ff       	call   0x10102b20
10110040:	85 c0                	test   eax,eax
10110042:	75 06                	jne    0x1011004a
10110044:	5f                   	pop    edi
10110045:	5e                   	pop    esi
10110046:	5d                   	pop    ebp
10110047:	c2 04 00             	ret    0x4
1011004a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011004d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110052:	6a 03                	push   0x3
10110054:	68 c0 a1 21 10       	push   0x1021a1c0
10110059:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011005f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10110065:	56                   	push   esi
10110066:	68 64 22 1e 10       	push   0x101e2264
1011006b:	85 d2                	test   edx,edx
1011006d:	74 10                	je     0x1011007f
1011006f:	03 c2                	add    eax,edx
10110071:	8b cf                	mov    ecx,edi
10110073:	50                   	push   eax
10110074:	e8 47 ad 00 00       	call   0x1011adc0
10110079:	5f                   	pop    edi
1011007a:	5e                   	pop    esi
1011007b:	5d                   	pop    ebp
1011007c:	c2 04 00             	ret    0x4
1011007f:	03 01                	add    eax,DWORD PTR [ecx]
10110081:	8b cf                	mov    ecx,edi
10110083:	50                   	push   eax
10110084:	e8 37 ad 00 00       	call   0x1011adc0
10110089:	5f                   	pop    edi
1011008a:	5e                   	pop    esi
1011008b:	5d                   	pop    ebp
1011008c:	c2 04 00             	ret    0x4
