
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002edf0 <.text+0x2ddf0>:
1002edf0:	56                   	push   esi
1002edf1:	8b f1                	mov    esi,ecx
1002edf3:	8b 06                	mov    eax,DWORD PTR [esi]
1002edf5:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002edf8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002edfb:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x3f800000
1002ee02:	00 80 3f 
1002ee05:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ee08:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
1002ee0f:	00 00 00 
1002ee12:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ee15:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
1002ee1c:	00 00 00 
1002ee1f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ee22:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1002ee29:	00 00 00 
1002ee2c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ee31:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002ee34:	8b 00                	mov    eax,DWORD PTR [eax]
1002ee36:	89 81 b8 01 00 00    	mov    DWORD PTR [ecx+0x1b8],eax
1002ee3c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1002ee3f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ee44:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
1002ee4a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1002ee50:	51                   	push   ecx
1002ee51:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1002ee57:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002ee5d:	83 c4 08             	add    esp,0x8
1002ee60:	5e                   	pop    esi
1002ee61:	c3                   	ret
