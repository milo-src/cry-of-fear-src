
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c890 <.text+0x5b890>:
1005c890:	55                   	push   ebp
1005c891:	8b ec                	mov    ebp,esp
1005c893:	56                   	push   esi
1005c894:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1005c897:	8b f1                	mov    esi,ecx
1005c899:	e8 12 21 fb ff       	call   0x1000e9b0
1005c89e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1005c8a1:	83 f8 ff             	cmp    eax,0xffffffff
1005c8a4:	7e 30                	jle    0x1005c8d6
1005c8a6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1005c8ac:	75 09                	jne    0x1005c8b7
1005c8ae:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1005c8b5:	75 0d                	jne    0x1005c8c4
1005c8b7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1005c8be:	00 00 00 
1005c8c1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1005c8c4:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1005c8ca:	8b ce                	mov    ecx,esi
1005c8cc:	e8 0f 21 fb ff       	call   0x1000e9e0
1005c8d1:	5e                   	pop    esi
1005c8d2:	5d                   	pop    ebp
1005c8d3:	c2 04 00             	ret    0x4
1005c8d6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c8db:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1005c8de:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005c8e4:	03 01                	add    eax,DWORD PTR [ecx]
1005c8e6:	50                   	push   eax
1005c8e7:	68 8c 98 1a 10       	push   0x101a988c
1005c8ec:	6a 02                	push   0x2
1005c8ee:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1005c8f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c8f7:	83 c4 10             	add    esp,0x10
1005c8fa:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1005c901:	00 00 00 
1005c904:	5e                   	pop    esi
1005c905:	5d                   	pop    ebp
1005c906:	c2 04 00             	ret    0x4
