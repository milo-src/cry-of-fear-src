
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011250 <.text+0x10250>:
10011250:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10011253:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1001125a:	10 
1001125b:	66 0f d6 42 50       	movq   QWORD PTR [edx+0x50],xmm0
10011260:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10011265:	89 42 58             	mov    DWORD PTR [edx+0x58],eax
10011268:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1001126b:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10011272:	00 00 00 
10011275:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10011278:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
1001127f:	00 00 00 
10011282:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10011285:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001128a:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10011290:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10011296:	51                   	push   ecx
10011297:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1001129d:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100112a3:	83 c4 08             	add    esp,0x8
100112a6:	c3                   	ret
