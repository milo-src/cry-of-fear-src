
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b7d0 <.text+0x4a7d0>:
1004b7d0:	55                   	push   ebp
1004b7d1:	8b ec                	mov    ebp,esp
1004b7d3:	56                   	push   esi
1004b7d4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004b7d7:	8b f1                	mov    esi,ecx
1004b7d9:	e8 d2 31 fc ff       	call   0x1000e9b0
1004b7de:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004b7e1:	83 f8 ff             	cmp    eax,0xffffffff
1004b7e4:	7e 30                	jle    0x1004b816
1004b7e6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1004b7ec:	75 09                	jne    0x1004b7f7
1004b7ee:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1004b7f5:	75 0d                	jne    0x1004b804
1004b7f7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1004b7fe:	00 00 00 
1004b801:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004b804:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1004b80a:	8b ce                	mov    ecx,esi
1004b80c:	e8 cf 31 fc ff       	call   0x1000e9e0
1004b811:	5e                   	pop    esi
1004b812:	5d                   	pop    ebp
1004b813:	c2 04 00             	ret    0x4
1004b816:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b81b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004b81e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004b824:	03 01                	add    eax,DWORD PTR [ecx]
1004b826:	50                   	push   eax
1004b827:	68 8c 98 1a 10       	push   0x101a988c
1004b82c:	6a 02                	push   0x2
1004b82e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1004b834:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004b837:	83 c4 10             	add    esp,0x10
1004b83a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1004b841:	00 00 00 
1004b844:	5e                   	pop    esi
1004b845:	5d                   	pop    ebp
1004b846:	c2 04 00             	ret    0x4
