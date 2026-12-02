
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac1e0 <.text+0xab1e0>:
100ac1e0:	55                   	push   ebp
100ac1e1:	8b ec                	mov    ebp,esp
100ac1e3:	56                   	push   esi
100ac1e4:	8b f1                	mov    esi,ecx
100ac1e6:	83 be 04 01 00 00 00 	cmp    DWORD PTR [esi+0x104],0x0
100ac1ed:	74 06                	je     0x100ac1f5
100ac1ef:	83 7d 10 01          	cmp    DWORD PTR [ebp+0x10],0x1
100ac1f3:	74 45                	je     0x100ac23a
100ac1f5:	e8 86 09 00 00       	call   0x100acb80
100ac1fa:	85 c0                	test   eax,eax
100ac1fc:	74 3c                	je     0x100ac23a
100ac1fe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ac201:	8b 86 f8 00 00 00    	mov    eax,DWORD PTR [esi+0xf8]
100ac207:	89 41 54             	mov    DWORD PTR [ecx+0x54],eax
100ac20a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac20d:	83 c0 50             	add    eax,0x50
100ac210:	50                   	push   eax
100ac211:	e8 0a d1 06 00       	call   0x10119320
100ac216:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ac21b:	83 c4 04             	add    esp,0x4
100ac21e:	8b ce                	mov    ecx,esi
100ac220:	f3 0f 7e 40 28       	movq   xmm0,QWORD PTR [eax+0x28]
100ac225:	66 0f d6 05 28 2f 22 	movq   QWORD PTR ds:0x10222f28,xmm0
100ac22c:	10 
100ac22d:	8b 40 30             	mov    eax,DWORD PTR [eax+0x30]
100ac230:	a3 30 2f 22 10       	mov    ds:0x10222f30,eax
100ac235:	e8 06 02 00 00       	call   0x100ac440
100ac23a:	5e                   	pop    esi
100ac23b:	5d                   	pop    ebp
100ac23c:	c2 10 00             	ret    0x10
