
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100219b0 <.text+0x209b0>:
100219b0:	56                   	push   esi
100219b1:	8b f1                	mov    esi,ecx
100219b3:	8b 06                	mov    eax,DWORD PTR [esi]
100219b5:	ff 50 30             	call   DWORD PTR [eax+0x30]
100219b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100219bb:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x3f800000
100219c2:	00 80 3f 
100219c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100219c8:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
100219cf:	00 00 00 
100219d2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100219d5:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
100219dc:	00 00 00 
100219df:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100219e4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100219e7:	8b 00                	mov    eax,DWORD PTR [eax]
100219e9:	89 81 b8 01 00 00    	mov    DWORD PTR [ecx+0x1b8],eax
100219ef:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100219f2:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0xbf800000
100219f9:	00 80 bf 
100219fc:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100219ff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021a04:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10021a0a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10021a10:	51                   	push   ecx
10021a11:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10021a17:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10021a1d:	83 c4 08             	add    esp,0x8
10021a20:	5e                   	pop    esi
10021a21:	c3                   	ret
