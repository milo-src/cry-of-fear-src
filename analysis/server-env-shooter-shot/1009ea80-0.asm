
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ea80 <.text+0x9da80>:
1009ea80:	56                   	push   esi
1009ea81:	8b f1                	mov    esi,ecx
1009ea83:	8b 06                	mov    eax,DWORD PTR [esi]
1009ea85:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009ea88:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ea8b:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ea92:	00 00 00 
1009ea95:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ea98:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009ea9f:	00 00 00 
1009eaa2:	f3 0f 10 86 00 01 00 	movss  xmm0,DWORD PTR [esi+0x100]
1009eaa9:	00 
1009eaaa:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1009eab1:	9f                   	lahf
1009eab2:	f6 c4 44             	test   ah,0x44
1009eab5:	7a 0a                	jp     0x1009eac1
1009eab7:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x41c80000
1009eabe:	00 c8 41 
1009eac1:	ff 76 04             	push   DWORD PTR [esi+0x4]
1009eac4:	e8 b7 40 06 00       	call   0x10102b80
1009eac9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009eacc:	83 c4 04             	add    esp,0x4
1009eacf:	83 b8 14 01 00 00 00 	cmp    DWORD PTR [eax+0x114],0x0
1009ead6:	75 18                	jne    0x1009eaf0
1009ead8:	ff b6 f8 00 00 00    	push   DWORD PTR [esi+0xf8]
1009eade:	ff 15 58 2f 22 10    	call   DWORD PTR ds:0x10222f58
1009eae4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009eae7:	83 c4 04             	add    esp,0x4
1009eaea:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1009eaf0:	5e                   	pop    esi
1009eaf1:	c3                   	ret
