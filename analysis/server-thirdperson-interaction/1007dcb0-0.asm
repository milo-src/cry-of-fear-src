
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007dcb0 <.text+0x7ccb0>:
1007dcb0:	55                   	push   ebp
1007dcb1:	8b ec                	mov    ebp,esp
1007dcb3:	56                   	push   esi
1007dcb4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1007dcb7:	8b f1                	mov    esi,ecx
1007dcb9:	e8 f2 0c f9 ff       	call   0x1000e9b0
1007dcbe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007dcc1:	83 f8 ff             	cmp    eax,0xffffffff
1007dcc4:	7e 30                	jle    0x1007dcf6
1007dcc6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1007dccc:	75 09                	jne    0x1007dcd7
1007dcce:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1007dcd5:	75 0d                	jne    0x1007dce4
1007dcd7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1007dcde:	00 00 00 
1007dce1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007dce4:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1007dcea:	8b ce                	mov    ecx,esi
1007dcec:	e8 ef 0c f9 ff       	call   0x1000e9e0
1007dcf1:	5e                   	pop    esi
1007dcf2:	5d                   	pop    ebp
1007dcf3:	c2 04 00             	ret    0x4
1007dcf6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007dcfb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1007dcfe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007dd04:	03 01                	add    eax,DWORD PTR [ecx]
1007dd06:	50                   	push   eax
1007dd07:	68 8c 98 1a 10       	push   0x101a988c
1007dd0c:	6a 02                	push   0x2
1007dd0e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1007dd14:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007dd17:	83 c4 10             	add    esp,0x10
1007dd1a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1007dd21:	00 00 00 
1007dd24:	5e                   	pop    esi
1007dd25:	5d                   	pop    ebp
1007dd26:	c2 04 00             	ret    0x4
