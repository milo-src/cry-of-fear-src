
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a70a0 <.text+0xa60a0>:
100a70a0:	55                   	push   ebp
100a70a1:	8b ec                	mov    ebp,esp
100a70a3:	56                   	push   esi
100a70a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a70a7:	8b ce                	mov    ecx,esi
100a70a9:	8b 06                	mov    eax,DWORD PTR [esi]
100a70ab:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a70b1:	85 c0                	test   eax,eax
100a70b3:	74 59                	je     0x100a710e
100a70b5:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a70b8:	e8 23 b5 f6 ff       	call   0x100125e0
100a70bd:	8b f0                	mov    esi,eax
100a70bf:	83 c4 04             	add    esp,0x4
100a70c2:	85 f6                	test   esi,esi
100a70c4:	74 48                	je     0x100a710e
100a70c6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a70c9:	c7 86 44 20 00 00 02 	mov    DWORD PTR [esi+0x2044],0x2
100a70d0:	00 00 00 
100a70d3:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100a70d9:	6a 00                	push   0x0
100a70db:	ff 35 8c 65 22 10    	push   DWORD PTR ds:0x1022658c
100a70e1:	6a 01                	push   0x1
100a70e3:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a70e9:	ff b6 44 20 00 00    	push   DWORD PTR [esi+0x2044]
100a70ef:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a70f5:	6a 00                	push   0x0
100a70f7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a70fd:	6a 00                	push   0x0
100a70ff:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a7105:	83 c4 1c             	add    esp,0x1c
100a7108:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a710e:	5e                   	pop    esi
100a710f:	5d                   	pop    ebp
100a7110:	c2 10 00             	ret    0x10
