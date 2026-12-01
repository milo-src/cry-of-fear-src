
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b08c0 <.text+0xaf8c0>:
100b08c0:	56                   	push   esi
100b08c1:	8b f1                	mov    esi,ecx
100b08c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b08c6:	8b 90 b8 00 00 00    	mov    edx,DWORD PTR [eax+0xb8]
100b08cc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b08d1:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100b08d7:	52                   	push   edx
100b08d8:	e8 b3 60 06 00       	call   0x10116990
100b08dd:	8b 8e 74 03 00 00    	mov    ecx,DWORD PTR [esi+0x374]
100b08e3:	83 c4 04             	add    esp,0x4
100b08e6:	5e                   	pop    esi
100b08e7:	85 c9                	test   ecx,ecx
100b08e9:	74 14                	je     0x100b08ff
100b08eb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b08f0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b08f6:	03 c1                	add    eax,ecx
100b08f8:	50                   	push   eax
100b08f9:	e8 92 60 06 00       	call   0x10116990
100b08fe:	59                   	pop    ecx
100b08ff:	c3                   	ret
