
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057990 <.text+0x56990>:
10057990:	8b 0d 4c f3 1b 10    	mov    ecx,DWORD PTR ds:0x101bf34c
10057996:	81 f9 00 01 00 00    	cmp    ecx,0x100
1005799c:	7d 12                	jge    0x100579b0
1005799e:	8b c1                	mov    eax,ecx
100579a0:	c1 e0 05             	shl    eax,0x5
100579a3:	05 68 f3 1b 10       	add    eax,0x101bf368
100579a8:	41                   	inc    ecx
100579a9:	89 0d 4c f3 1b 10    	mov    DWORD PTR ds:0x101bf34c,ecx
100579af:	c3                   	ret
100579b0:	33 c0                	xor    eax,eax
100579b2:	c3                   	ret
