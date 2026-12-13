
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f800 <.text+0x3e800>:
1003f800:	56                   	push   esi
1003f801:	8b f1                	mov    esi,ecx
1003f803:	6a 00                	push   0x0
1003f805:	6a 01                	push   0x1
1003f807:	6a 02                	push   0x2
1003f809:	8b 06                	mov    eax,DWORD PTR [esi]
1003f80b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f811:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f816:	51                   	push   ecx
1003f817:	8b ce                	mov    ecx,esi
1003f819:	c7 04 24 00 00 80 3e 	mov    DWORD PTR [esp],0x3e800000
1003f820:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003f824:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003f82b:	10 
1003f82c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f832:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1003f839:	00 
1003f83a:	8b 06                	mov    eax,DWORD PTR [esi]
1003f83c:	c7 46 78 10 01 04 10 	mov    DWORD PTR [esi+0x78],0x10040110
1003f843:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003f846:	5e                   	pop    esi
1003f847:	c3                   	ret
