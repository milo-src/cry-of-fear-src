
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024c70 <.text+0x23c70>:
10024c70:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10024c73:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10024c79:	85 c9                	test   ecx,ecx
10024c7b:	74 15                	je     0x10024c92
10024c7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024c82:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10024c88:	03 c1                	add    eax,ecx
10024c8a:	50                   	push   eax
10024c8b:	e8 00 1d 0f 00       	call   0x10116990
10024c90:	59                   	pop    ecx
10024c91:	c3                   	ret
10024c92:	b8 68 af 1a 10       	mov    eax,0x101aaf68
10024c97:	50                   	push   eax
10024c98:	e8 f3 1c 0f 00       	call   0x10116990
10024c9d:	59                   	pop    ecx
10024c9e:	c3                   	ret
