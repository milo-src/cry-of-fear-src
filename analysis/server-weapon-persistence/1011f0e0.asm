
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f0e0 <.text+0x11e0e0>:
1011f0e0:	55                   	push   ebp
1011f0e1:	8b ec                	mov    ebp,esp
1011f0e3:	56                   	push   esi
1011f0e4:	57                   	push   edi
1011f0e5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f0e8:	8b f1                	mov    esi,ecx
1011f0ea:	57                   	push   edi
1011f0eb:	e8 f0 fc ff ff       	call   0x1011ede0
1011f0f0:	85 c0                	test   eax,eax
1011f0f2:	75 06                	jne    0x1011f0fa
1011f0f4:	5f                   	pop    edi
1011f0f5:	5e                   	pop    esi
1011f0f6:	5d                   	pop    ebp
1011f0f7:	c2 04 00             	ret    0x4
1011f0fa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f0fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f102:	6a 01                	push   0x1
1011f104:	68 00 b8 21 10       	push   0x1021b800
1011f109:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f10f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f115:	56                   	push   esi
1011f116:	68 40 68 1e 10       	push   0x101e6840
1011f11b:	85 d2                	test   edx,edx
1011f11d:	74 10                	je     0x1011f12f
1011f11f:	03 c2                	add    eax,edx
1011f121:	8b cf                	mov    ecx,edi
1011f123:	50                   	push   eax
1011f124:	e8 97 bc ff ff       	call   0x1011adc0
1011f129:	5f                   	pop    edi
1011f12a:	5e                   	pop    esi
1011f12b:	5d                   	pop    ebp
1011f12c:	c2 04 00             	ret    0x4
1011f12f:	03 01                	add    eax,DWORD PTR [ecx]
1011f131:	8b cf                	mov    ecx,edi
1011f133:	50                   	push   eax
1011f134:	e8 87 bc ff ff       	call   0x1011adc0
1011f139:	5f                   	pop    edi
1011f13a:	5e                   	pop    esi
1011f13b:	5d                   	pop    ebp
1011f13c:	c2 04 00             	ret    0x4
