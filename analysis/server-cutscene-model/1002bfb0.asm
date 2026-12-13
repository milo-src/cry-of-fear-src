
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002bfb0 <.text+0x2afb0>:
1002bfb0:	55                   	push   ebp
1002bfb1:	8b ec                	mov    ebp,esp
1002bfb3:	56                   	push   esi
1002bfb4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002bfb7:	8b f1                	mov    esi,ecx
1002bfb9:	e8 f2 29 fe ff       	call   0x1000e9b0
1002bfbe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002bfc1:	83 f8 ff             	cmp    eax,0xffffffff
1002bfc4:	7e 30                	jle    0x1002bff6
1002bfc6:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1002bfcc:	75 09                	jne    0x1002bfd7
1002bfce:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1002bfd5:	75 0d                	jne    0x1002bfe4
1002bfd7:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1002bfde:	00 00 00 
1002bfe1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002bfe4:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1002bfea:	8b ce                	mov    ecx,esi
1002bfec:	e8 ef 29 fe ff       	call   0x1000e9e0
1002bff1:	5e                   	pop    esi
1002bff2:	5d                   	pop    ebp
1002bff3:	c2 04 00             	ret    0x4
1002bff6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002bffb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002bffe:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002c004:	03 01                	add    eax,DWORD PTR [ecx]
1002c006:	50                   	push   eax
1002c007:	68 8c 98 1a 10       	push   0x101a988c
1002c00c:	6a 02                	push   0x2
1002c00e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1002c014:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c017:	83 c4 10             	add    esp,0x10
1002c01a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1002c021:	00 00 00 
1002c024:	5e                   	pop    esi
1002c025:	5d                   	pop    ebp
1002c026:	c2 04 00             	ret    0x4
