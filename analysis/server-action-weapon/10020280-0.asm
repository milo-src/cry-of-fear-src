
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10020280 <.text+0x1f280>:
10020280:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10020285:	ba e4 9a 1a 10       	mov    edx,0x101a9ae4
1002028a:	56                   	push   esi
1002028b:	8b f1                	mov    esi,ecx
1002028d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10020293:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10020296:	89 10                	mov    DWORD PTR [eax],edx
10020298:	8b 06                	mov    eax,DWORD PTR [esi]
1002029a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002029d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100202a0:	c7 86 68 01 00 00 11 	mov    DWORD PTR [esi+0x168],0x11
100202a7:	00 00 00 
100202aa:	68 f4 9a 1a 10       	push   0x101a9af4
100202af:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100202b5:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100202bb:	83 c4 08             	add    esp,0x8
100202be:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
100202c5:	ff ff ff 
100202c8:	8b ce                	mov    ecx,esi
100202ca:	e8 81 ce 0f 00       	call   0x1011d150
100202cf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100202d2:	5e                   	pop    esi
100202d3:	c7 80 b4 01 00 00 00 	mov    DWORD PTR [eax+0x1b4],0x3f800000
100202da:	00 80 3f 
100202dd:	c3                   	ret
