
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100926a0 <.text+0x916a0>:
100926a0:	55                   	push   ebp
100926a1:	8b ec                	mov    ebp,esp
100926a3:	56                   	push   esi
100926a4:	6a 00                	push   0x0
100926a6:	e8 75 cf ff ff       	call   0x1008f620
100926ab:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100926b1:	8b f0                	mov    esi,eax
100926b3:	83 c4 04             	add    esp,0x4
100926b6:	ba 3c 0d 1c 10       	mov    edx,0x101c0d3c
100926bb:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
100926c1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100926c4:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100926c7:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100926ca:	89 11                	mov    DWORD PTR [ecx],edx
100926cc:	8b ce                	mov    ecx,esi
100926ce:	e8 7d 01 00 00       	call   0x10092850
100926d3:	8b c6                	mov    eax,esi
100926d5:	5e                   	pop    esi
100926d6:	5d                   	pop    ebp
100926d7:	c3                   	ret
