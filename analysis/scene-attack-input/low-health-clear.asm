
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100efb00 <.text+0xeeb00>:
100efb00:	80 be 3c 04 00 00 00 	cmp    BYTE PTR [esi+0x43c],0x0
100efb07:	74 38                	je     0x100efb41
100efb09:	c6 86 3c 04 00 00 00 	mov    BYTE PTR [esi+0x43c],0x0
100efb10:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100efb16:	85 c9                	test   ecx,ecx
100efb18:	74 27                	je     0x100efb41
100efb1a:	8b 01                	mov    eax,DWORD PTR [ecx]
100efb1c:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100efb1f:	ff d0                	call   eax
100efb21:	85 c0                	test   eax,eax
100efb23:	75 1c                	jne    0x100efb41
100efb25:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100efb28:	68 34 12 1a 10       	push   0x101a1234
100efb2d:	68 70 14 1a 10       	push   0x101a1470
100efb32:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100efb38:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
100efb3e:	83 c4 0c             	add    esp,0xc
