
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094d30 <.text+0x93d30>:
10094d30:	56                   	push   esi
10094d31:	8b f1                	mov    esi,ecx
10094d33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094d36:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10094d3c:	85 c9                	test   ecx,ecx
10094d3e:	74 2e                	je     0x10094d6e
10094d40:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10094d45:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10094d4b:	03 c1                	add    eax,ecx
10094d4d:	50                   	push   eax
10094d4e:	6a 00                	push   0x0
10094d50:	e8 3b 38 08 00       	call   0x10118590
10094d55:	83 c4 08             	add    esp,0x8
10094d58:	85 c0                	test   eax,eax
10094d5a:	74 12                	je     0x10094d6e
10094d5c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10094d5f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10094d62:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10094d68:	89 81 98 02 00 00    	mov    DWORD PTR [ecx+0x298],eax
10094d6e:	5e                   	pop    esi
10094d6f:	c3                   	ret
