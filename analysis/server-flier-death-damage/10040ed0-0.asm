
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040ed0 <.text+0x3fed0>:
10040ed0:	55                   	push   ebp
10040ed1:	8b ec                	mov    ebp,esp
10040ed3:	56                   	push   esi
10040ed4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10040ed7:	57                   	push   edi
10040ed8:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10040edb:	8b f9                	mov    edi,ecx
10040edd:	56                   	push   esi
10040ede:	e8 6d fe 0b 00       	call   0x10100d50
10040ee3:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
10040ee9:	85 c0                	test   eax,eax
10040eeb:	75 0e                	jne    0x10040efb
10040eed:	50                   	push   eax
10040eee:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10040ef4:	83 c4 04             	add    esp,0x4
10040ef7:	85 c0                	test   eax,eax
10040ef9:	74 48                	je     0x10040f43
10040efb:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
10040efe:	85 f6                	test   esi,esi
10040f00:	74 41                	je     0x10040f43
10040f02:	8b 06                	mov    eax,DWORD PTR [esi]
10040f04:	8b ce                	mov    ecx,esi
10040f06:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10040f0c:	85 c0                	test   eax,eax
10040f0e:	74 33                	je     0x10040f43
10040f10:	f7 87 00 02 00 00 00 	test   DWORD PTR [edi+0x200],0x4000000
10040f17:	00 00 04 
10040f1a:	74 08                	je     0x10040f24
10040f1c:	ff 86 70 06 00 00    	inc    DWORD PTR [esi+0x670]
10040f22:	eb 06                	jmp    0x10040f2a
10040f24:	ff 86 74 06 00 00    	inc    DWORD PTR [esi+0x674]
10040f2a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10040f2d:	56                   	push   esi
10040f2e:	8b 08                	mov    ecx,DWORD PTR [eax]
10040f30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040f35:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10040f3b:	51                   	push   ecx
10040f3c:	8b cf                	mov    ecx,edi
10040f3e:	e8 7d e0 07 00       	call   0x100befc0
10040f43:	5f                   	pop    edi
10040f44:	5e                   	pop    esi
10040f45:	5d                   	pop    ebp
10040f46:	c2 08 00             	ret    0x8
