
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100116d0 <.text+0x106d0>:
100116d0:	56                   	push   esi
100116d1:	57                   	push   edi
100116d2:	8b f9                	mov    edi,ecx
100116d4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100116d7:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100116de:	00 00 00 
100116e1:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100116e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100116e9:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
100116ef:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100116f5:	52                   	push   edx
100116f6:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100116fc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10011702:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10011705:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1001170c:	00 00 00 
1001170f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10011714:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10011717:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001171d:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
10011723:	50                   	push   eax
10011724:	e8 67 52 10 00       	call   0x10116990
10011729:	83 c4 0c             	add    esp,0xc
1001172c:	5f                   	pop    edi
1001172d:	5e                   	pop    esi
1001172e:	c3                   	ret
