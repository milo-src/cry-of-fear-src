
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e8ca0 <.text+0xe7ca0>:
100e8ca0:	56                   	push   esi
100e8ca1:	8b f1                	mov    esi,ecx
100e8ca3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8ca6:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
100e8cac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e8cb1:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100e8cb7:	52                   	push   edx
100e8cb8:	e8 13 15 03 00       	call   0x1011a1d0
100e8cbd:	f3 0f 10 86 e0 00 00 	movss  xmm0,DWORD PTR [esi+0xe0]
100e8cc4:	00 
100e8cc5:	83 c4 04             	add    esp,0x4
100e8cc8:	f3 0f 5c 86 dc 00 00 	subss  xmm0,DWORD PTR [esi+0xdc]
100e8ccf:	00 
100e8cd0:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
100e8cd7:	76 16                	jbe    0x100e8cef
100e8cd9:	8b 06                	mov    eax,DWORD PTR [esi]
100e8cdb:	51                   	push   ecx
100e8cdc:	8b ce                	mov    ecx,esi
100e8cde:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e8ce3:	ff 50 08             	call   DWORD PTR [eax+0x8]
100e8ce6:	c7 46 78 f0 6a 0e 10 	mov    DWORD PTR [esi+0x78],0x100e6af0
100e8ced:	5e                   	pop    esi
100e8cee:	c3                   	ret
100e8cef:	8b ce                	mov    ecx,esi
100e8cf1:	5e                   	pop    esi
100e8cf2:	e9 f9 dd ff ff       	jmp    0x100e6af0
