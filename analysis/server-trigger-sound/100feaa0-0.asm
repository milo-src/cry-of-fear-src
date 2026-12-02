
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100feaa0 <.text+0xfdaa0>:
100feaa0:	56                   	push   esi
100feaa1:	57                   	push   edi
100feaa2:	8b f9                	mov    edi,ecx
100feaa4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100feaa7:	c7 80 0c 01 00 00 01 	mov    DWORD PTR [eax+0x10c],0x1
100feaae:	00 00 00 
100feab1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100feab4:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
100feabb:	00 00 00 
100feabe:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100feac1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100feac6:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
100feacc:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
100fead2:	52                   	push   edx
100fead3:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100fead9:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100feadf:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100feae2:	83 c4 08             	add    esp,0x8
100feae5:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100feaec:	00 00 00 
100feaef:	5f                   	pop    edi
100feaf0:	5e                   	pop    esi
100feaf1:	c3                   	ret
