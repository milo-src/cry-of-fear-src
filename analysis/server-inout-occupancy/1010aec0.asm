
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010aec0 <.text+0x109ec0>:
1010aec0:	55                   	push   ebp
1010aec1:	8b ec                	mov    ebp,esp
1010aec3:	56                   	push   esi
1010aec4:	57                   	push   edi
1010aec5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010aec8:	8b f1                	mov    esi,ecx
1010aeca:	57                   	push   edi
1010aecb:	ff b6 7c 01 00 00    	push   DWORD PTR [esi+0x17c]
1010aed1:	e8 8a e1 00 00       	call   0x10119060
1010aed6:	83 c4 08             	add    esp,0x8
1010aed9:	85 c0                	test   eax,eax
1010aedb:	74 4b                	je     0x1010af28
1010aedd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010aee2:	51                   	push   ecx
1010aee3:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010aeea:	6a 00                	push   0x0
1010aeec:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010aef2:	03 86 84 01 00 00    	add    eax,DWORD PTR [esi+0x184]
1010aef8:	56                   	push   esi
1010aef9:	57                   	push   edi
1010aefa:	50                   	push   eax
1010aefb:	e8 f0 70 ff ff       	call   0x10101ff0
1010af00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010af05:	83 c4 10             	add    esp,0x10
1010af08:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010af0e:	03 86 80 01 00 00    	add    eax,DWORD PTR [esi+0x180]
1010af14:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010af1b:	6a 03                	push   0x3
1010af1d:	56                   	push   esi
1010af1e:	57                   	push   edi
1010af1f:	50                   	push   eax
1010af20:	e8 cb 70 ff ff       	call   0x10101ff0
1010af25:	83 c4 14             	add    esp,0x14
1010af28:	5f                   	pop    edi
1010af29:	5e                   	pop    esi
1010af2a:	5d                   	pop    ebp
1010af2b:	c2 04 00             	ret    0x4
