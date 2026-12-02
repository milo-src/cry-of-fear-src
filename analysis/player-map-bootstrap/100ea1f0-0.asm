
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ea1f0 <.text+0xe91f0>:
100ea1f0:	56                   	push   esi
100ea1f1:	8b f1                	mov    esi,ecx
100ea1f3:	8b 8e ec 05 00 00    	mov    ecx,DWORD PTR [esi+0x5ec]
100ea1f9:	85 c9                	test   ecx,ecx
100ea1fb:	74 41                	je     0x100ea23e
100ea1fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ea202:	6a 64                	push   0x64
100ea204:	6a 00                	push   0x0
100ea206:	83 ec 08             	sub    esp,0x8
100ea209:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ea20f:	03 c1                	add    eax,ecx
100ea211:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ea218:	00 
100ea219:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ea220:	50                   	push   eax
100ea221:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ea224:	6a 00                	push   0x0
100ea226:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ea22c:	e8 bf 27 01 00       	call   0x100fc9f0
100ea231:	83 c4 1c             	add    esp,0x1c
100ea234:	c7 86 ec 05 00 00 00 	mov    DWORD PTR [esi+0x5ec],0x0
100ea23b:	00 00 00 
100ea23e:	5e                   	pop    esi
100ea23f:	c3                   	ret
