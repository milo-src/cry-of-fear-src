
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f020 <.text+0x11e020>:
1011f020:	55                   	push   ebp
1011f021:	8b ec                	mov    ebp,esp
1011f023:	56                   	push   esi
1011f024:	57                   	push   edi
1011f025:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f028:	8b f1                	mov    esi,ecx
1011f02a:	57                   	push   edi
1011f02b:	e8 b0 fd ff ff       	call   0x1011ede0
1011f030:	85 c0                	test   eax,eax
1011f032:	75 06                	jne    0x1011f03a
1011f034:	5f                   	pop    edi
1011f035:	5e                   	pop    esi
1011f036:	5d                   	pop    ebp
1011f037:	c2 04 00             	ret    0x4
1011f03a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f03d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f042:	6a 02                	push   0x2
1011f044:	68 a0 b7 21 10       	push   0x1021b7a0
1011f049:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f04f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f055:	56                   	push   esi
1011f056:	68 24 68 1e 10       	push   0x101e6824
1011f05b:	85 d2                	test   edx,edx
1011f05d:	74 10                	je     0x1011f06f
1011f05f:	03 c2                	add    eax,edx
1011f061:	8b cf                	mov    ecx,edi
1011f063:	50                   	push   eax
1011f064:	e8 57 bd ff ff       	call   0x1011adc0
1011f069:	5f                   	pop    edi
1011f06a:	5e                   	pop    esi
1011f06b:	5d                   	pop    ebp
1011f06c:	c2 04 00             	ret    0x4
1011f06f:	03 01                	add    eax,DWORD PTR [ecx]
1011f071:	8b cf                	mov    ecx,edi
1011f073:	50                   	push   eax
1011f074:	e8 47 bd ff ff       	call   0x1011adc0
1011f079:	5f                   	pop    edi
1011f07a:	5e                   	pop    esi
1011f07b:	5d                   	pop    ebp
1011f07c:	c2 04 00             	ret    0x4
