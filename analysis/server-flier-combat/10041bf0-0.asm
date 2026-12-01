
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041bf0 <.text+0x40bf0>:
10041bf0:	55                   	push   ebp
10041bf1:	8b ec                	mov    ebp,esp
10041bf3:	56                   	push   esi
10041bf4:	6a 03                	push   0x3
10041bf6:	68 e8 22 21 10       	push   0x102122e8
10041bfb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10041bfe:	8b f1                	mov    esi,ecx
10041c00:	e8 7b b1 04 00       	call   0x1008cd80
10041c05:	85 c0                	test   eax,eax
10041c07:	75 0a                	jne    0x10041c13
10041c09:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10041c0c:	8b ce                	mov    ecx,esi
10041c0e:	e8 4d b1 04 00       	call   0x1008cd60
10041c13:	5e                   	pop    esi
10041c14:	5d                   	pop    ebp
10041c15:	c2 04 00             	ret    0x4
