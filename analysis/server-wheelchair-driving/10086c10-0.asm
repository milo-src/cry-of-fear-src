
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086c10 <.text+0x85c10>:
10086c10:	55                   	push   ebp
10086c11:	8b ec                	mov    ebp,esp
10086c13:	56                   	push   esi
10086c14:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10086c17:	8b f1                	mov    esi,ecx
10086c19:	e8 92 7d f8 ff       	call   0x1000e9b0
10086c1e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086c21:	83 f8 ff             	cmp    eax,0xffffffff
10086c24:	7e 30                	jle    0x10086c56
10086c26:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10086c2c:	75 09                	jne    0x10086c37
10086c2e:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10086c35:	75 0d                	jne    0x10086c44
10086c37:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
10086c3e:	00 00 00 
10086c41:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086c44:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
10086c4a:	8b ce                	mov    ecx,esi
10086c4c:	e8 8f 7d f8 ff       	call   0x1000e9e0
10086c51:	5e                   	pop    esi
10086c52:	5d                   	pop    ebp
10086c53:	c2 04 00             	ret    0x4
10086c56:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086c5b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10086c5e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10086c64:	03 01                	add    eax,DWORD PTR [ecx]
10086c66:	50                   	push   eax
10086c67:	68 8c 98 1a 10       	push   0x101a988c
10086c6c:	6a 02                	push   0x2
10086c6e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10086c74:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086c77:	83 c4 10             	add    esp,0x10
10086c7a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10086c81:	00 00 00 
10086c84:	5e                   	pop    esi
10086c85:	5d                   	pop    ebp
10086c86:	c2 04 00             	ret    0x4
