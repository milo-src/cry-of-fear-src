
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075ce0 <.text+0x74ce0>:
10075ce0:	56                   	push   esi
10075ce1:	8b f1                	mov    esi,ecx
10075ce3:	8b 06                	mov    eax,DWORD PTR [esi]
10075ce5:	ff 50 30             	call   DWORD PTR [eax+0x30]
10075ce8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075ceb:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
10075cf2:	00 00 00 
10075cf5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075cf8:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10075cff:	00 00 00 
10075d02:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075d05:	83 c0 08             	add    eax,0x8
10075d08:	50                   	push   eax
10075d09:	56                   	push   esi
10075d0a:	e8 d1 42 0a 00       	call   0x10119fe0
10075d0f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075d12:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
10075d18:	50                   	push   eax
10075d19:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
10075d1f:	50                   	push   eax
10075d20:	51                   	push   ecx
10075d21:	e8 0a 43 0a 00       	call   0x1011a030
10075d26:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10075d29:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075d2e:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10075d34:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10075d3a:	51                   	push   ecx
10075d3b:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10075d41:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10075d47:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075d4a:	83 c4 1c             	add    esp,0x1c
10075d4d:	c7 86 80 01 00 00 00 	mov    DWORD PTR [esi+0x180],0x0
10075d54:	00 00 00 
10075d57:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10075d5e:	00 00 00 
10075d61:	5e                   	pop    esi
10075d62:	c3                   	ret
