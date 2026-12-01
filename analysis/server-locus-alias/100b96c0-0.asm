
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b96c0 <.text+0xb86c0>:
100b96c0:	56                   	push   esi
100b96c1:	8b f1                	mov    esi,ecx
100b96c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b96c6:	8b 90 d4 01 00 00    	mov    edx,DWORD PTR [eax+0x1d4]
100b96cc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b96d1:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100b96d7:	52                   	push   edx
100b96d8:	6a 00                	push   0x0
100b96da:	e8 b1 ee 05 00       	call   0x10118590
100b96df:	83 c4 08             	add    esp,0x8
100b96e2:	8d 8e e0 00 00 00    	lea    ecx,[esi+0xe0]
100b96e8:	50                   	push   eax
100b96e9:	e8 52 e0 f5 ff       	call   0x10017740
100b96ee:	5e                   	pop    esi
100b96ef:	c3                   	ret
