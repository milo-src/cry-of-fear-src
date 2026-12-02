
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025d80 <.text+0x24d80>:
10025d80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025d85:	ba 4c b3 1a 10       	mov    edx,0x101ab34c
10025d8a:	56                   	push   esi
10025d8b:	8b f1                	mov    esi,ecx
10025d8d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10025d93:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025d96:	89 10                	mov    DWORD PTR [eax],edx
10025d98:	8b 06                	mov    eax,DWORD PTR [esi]
10025d9a:	ff 50 30             	call   DWORD PTR [eax+0x30]
10025d9d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10025da3:	c7 86 68 01 00 00 10 	mov    DWORD PTR [esi+0x168],0x10
10025daa:	00 00 00 
10025dad:	85 c9                	test   ecx,ecx
10025daf:	74 10                	je     0x10025dc1
10025db1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025db6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10025dbc:	03 c1                	add    eax,ecx
10025dbe:	50                   	push   eax
10025dbf:	eb 05                	jmp    0x10025dc6
10025dc1:	68 5c b3 1a 10       	push   0x101ab35c
10025dc6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025dc9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025dcf:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10025dd5:	83 c4 08             	add    esp,0x8
10025dd8:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
10025ddf:	ff ff ff 
10025de2:	8b ce                	mov    ecx,esi
10025de4:	e8 67 73 0f 00       	call   0x1011d150
10025de9:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10025df0:	75 26                	jne    0x10025e18
10025df2:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10025df6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
10025dfd:	00 00 00 
10025e00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025e05:	b9 80 b3 1a 10       	mov    ecx,0x101ab380
10025e0a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10025e10:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10025e16:	74 e8                	je     0x10025e00
10025e18:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
10025e1e:	85 c0                	test   eax,eax
10025e20:	74 06                	je     0x10025e28
10025e22:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10025e28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025e2b:	b9 5c b3 1a 10       	mov    ecx,0x101ab35c
10025e30:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
10025e37:	00 00 00 
10025e3a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025e3f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10025e45:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
10025e4b:	5e                   	pop    esi
10025e4c:	c3                   	ret
