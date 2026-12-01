
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100946a0 <.text+0x936a0>:
100946a0:	55                   	push   ebp
100946a1:	8b ec                	mov    ebp,esp
100946a3:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100946a8:	56                   	push   esi
100946a9:	8b f1                	mov    esi,ecx
100946ab:	51                   	push   ecx
100946ac:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100946b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100946b6:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
100946bd:	00 
100946be:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100946c1:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100946c6:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
100946cd:	00 
100946ce:	8b 06                	mov    eax,DWORD PTR [esi]
100946d0:	c7 46 78 f0 46 09 10 	mov    DWORD PTR [esi+0x78],0x100946f0
100946d7:	ff 50 08             	call   DWORD PTR [eax+0x8]
100946da:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100946df:	8b 00                	mov    eax,DWORD PTR [eax]
100946e1:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
100946e7:	5e                   	pop    esi
100946e8:	5d                   	pop    ebp
100946e9:	c2 08 00             	ret    0x8
