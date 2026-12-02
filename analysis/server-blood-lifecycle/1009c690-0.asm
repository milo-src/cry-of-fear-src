
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009c690 <.text+0x9b690>:
1009c690:	56                   	push   esi
1009c691:	8b f1                	mov    esi,ecx
1009c693:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c696:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009c69d:	00 00 00 
1009c6a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c6a3:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1009c6aa:	00 00 00 
1009c6ad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c6b0:	c7 80 18 01 00 00 00 	mov    DWORD PTR [eax+0x118],0x0
1009c6b7:	00 00 00 
1009c6ba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c6bd:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1009c6c4:	00 00 00 
1009c6c7:	ff 76 04             	push   DWORD PTR [esi+0x4]
1009c6ca:	e8 b1 64 06 00       	call   0x10102b80
1009c6cf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009c6d2:	83 c4 04             	add    esp,0x4
1009c6d5:	83 b8 88 01 00 00 00 	cmp    DWORD PTR [eax+0x188],0x0
1009c6dc:	5e                   	pop    esi
1009c6dd:	75 0a                	jne    0x1009c6e9
1009c6df:	c7 80 88 01 00 00 f7 	mov    DWORD PTR [eax+0x188],0xf7
1009c6e6:	00 00 00 
1009c6e9:	c3                   	ret
