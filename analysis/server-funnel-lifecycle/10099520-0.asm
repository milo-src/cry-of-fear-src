
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099520 <.text+0x98520>:
10099520:	56                   	push   esi
10099521:	8b f1                	mov    esi,ecx
10099523:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099526:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
1009952c:	85 c9                	test   ecx,ecx
1009952e:	74 1e                	je     0x1009954e
10099530:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099535:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009953b:	03 c1                	add    eax,ecx
1009953d:	50                   	push   eax
1009953e:	e8 4d d4 07 00       	call   0x10116990
10099543:	83 c4 04             	add    esp,0x4
10099546:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
1009954c:	5e                   	pop    esi
1009954d:	c3                   	ret
1009954e:	b8 58 1d 1c 10       	mov    eax,0x101c1d58
10099553:	50                   	push   eax
10099554:	e8 37 d4 07 00       	call   0x10116990
10099559:	83 c4 04             	add    esp,0x4
1009955c:	89 86 ec 00 00 00    	mov    DWORD PTR [esi+0xec],eax
10099562:	5e                   	pop    esi
10099563:	c3                   	ret
