
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100995f0 <.text+0x985f0>:
100995f0:	56                   	push   esi
100995f1:	8b f1                	mov    esi,ecx
100995f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100995f6:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100995fc:	85 c9                	test   ecx,ecx
100995fe:	74 1c                	je     0x1009961c
10099600:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099605:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009960b:	03 c1                	add    eax,ecx
1009960d:	50                   	push   eax
1009960e:	e8 7d d3 07 00       	call   0x10116990
10099613:	83 c4 04             	add    esp,0x4
10099616:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
1009961c:	ff b6 f4 00 00 00    	push   DWORD PTR [esi+0xf4]
10099622:	e8 89 3a 01 00       	call   0x100ad0b0
10099627:	83 c4 04             	add    esp,0x4
1009962a:	5e                   	pop    esi
1009962b:	c3                   	ret
