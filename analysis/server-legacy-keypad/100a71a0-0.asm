
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a71a0 <.text+0xa61a0>:
100a71a0:	55                   	push   ebp
100a71a1:	8b ec                	mov    ebp,esp
100a71a3:	80 b9 dc 00 00 00 00 	cmp    BYTE PTR [ecx+0xdc],0x0
100a71aa:	75 66                	jne    0x100a7212
100a71ac:	56                   	push   esi
100a71ad:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a71b0:	85 f6                	test   esi,esi
100a71b2:	74 5d                	je     0x100a7211
100a71b4:	8b 06                	mov    eax,DWORD PTR [esi]
100a71b6:	8b ce                	mov    ecx,esi
100a71b8:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a71be:	85 c0                	test   eax,eax
100a71c0:	74 4f                	je     0x100a7211
100a71c2:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a71c5:	e8 16 b4 f6 ff       	call   0x100125e0
100a71ca:	8b f0                	mov    esi,eax
100a71cc:	83 c4 04             	add    esp,0x4
100a71cf:	85 f6                	test   esi,esi
100a71d1:	74 3e                	je     0x100a7211
100a71d3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a71d6:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100a71dc:	6a 00                	push   0x0
100a71de:	ff 35 8c 65 22 10    	push   DWORD PTR ds:0x1022658c
100a71e4:	6a 01                	push   0x1
100a71e6:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a71ec:	ff b6 44 20 00 00    	push   DWORD PTR [esi+0x2044]
100a71f2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a71f8:	6a 00                	push   0x0
100a71fa:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a7200:	6a 01                	push   0x1
100a7202:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a7208:	83 c4 1c             	add    esp,0x1c
100a720b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a7211:	5e                   	pop    esi
100a7212:	5d                   	pop    ebp
100a7213:	c2 10 00             	ret    0x10
