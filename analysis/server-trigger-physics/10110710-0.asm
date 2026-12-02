
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110710 <.text+0x10f710>:
10110710:	56                   	push   esi
10110711:	57                   	push   edi
10110712:	8b f9                	mov    edi,ecx
10110714:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10110717:	c7 80 0c 01 00 00 01 	mov    DWORD PTR [eax+0x10c],0x1
1011071e:	00 00 00 
10110721:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10110724:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110729:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
1011072f:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10110735:	52                   	push   edx
10110736:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
1011073c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10110742:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10110745:	83 c4 08             	add    esp,0x8
10110748:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1011074f:	00 00 00 
10110752:	c7 47 7c 10 9d 10 10 	mov    DWORD PTR [edi+0x7c],0x10109d10
10110759:	5f                   	pop    edi
1011075a:	5e                   	pop    esi
1011075b:	c3                   	ret
