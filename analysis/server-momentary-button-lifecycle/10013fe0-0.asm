
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10013fe0 <.text+0x12fe0>:
10013fe0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10013fe7:	10 
10013fe8:	56                   	push   esi
10013fe9:	8b f1                	mov    esi,ecx
10013feb:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10013fee:	66 0f d6 42 5c       	movq   QWORD PTR [edx+0x5c],xmm0
10013ff3:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10013ff8:	89 42 64             	mov    DWORD PTR [edx+0x64],eax
10013ffb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10013ffe:	c7 86 80 01 00 00 00 	mov    DWORD PTR [esi+0x180],0x0
10014005:	00 00 00 
10014008:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
1001400f:	74 31                	je     0x10014042
10014011:	f3 0f 10 86 88 01 00 	movss  xmm0,DWORD PTR [esi+0x188]
10014018:	00 
10014019:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10014020:	76 20                	jbe    0x10014042
10014022:	8b 06                	mov    eax,DWORD PTR [esi]
10014024:	51                   	push   ecx
10014025:	c7 46 78 70 48 01 10 	mov    DWORD PTR [esi+0x78],0x10014870
1001402c:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10014033:	ff 50 08             	call   DWORD PTR [eax+0x8]
10014036:	c7 86 84 01 00 00 ff 	mov    DWORD PTR [esi+0x184],0xffffffff
1001403d:	ff ff ff 
10014040:	5e                   	pop    esi
10014041:	c3                   	ret
10014042:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10014049:	5e                   	pop    esi
1001404a:	c3                   	ret
