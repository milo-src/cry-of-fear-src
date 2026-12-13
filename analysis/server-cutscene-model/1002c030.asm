
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c030 <.text+0x2b030>:
1002c030:	55                   	push   ebp
1002c031:	8b ec                	mov    ebp,esp
1002c033:	83 ec 18             	sub    esp,0x18
1002c036:	56                   	push   esi
1002c037:	8b f1                	mov    esi,ecx
1002c039:	8b 06                	mov    eax,DWORD PTR [esi]
1002c03b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002c03e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002c041:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1002c047:	85 d2                	test   edx,edx
1002c049:	74 10                	je     0x1002c05b
1002c04b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c050:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002c056:	03 c2                	add    eax,edx
1002c058:	50                   	push   eax
1002c059:	eb 05                	jmp    0x1002c060
1002c05b:	68 f4 9a 1a 10       	push   0x101a9af4
1002c060:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1002c066:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002c06c:	83 c4 08             	add    esp,0x8
1002c06f:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1002c076:	8d 45 f4             	lea    eax,[ebp-0xc]
1002c079:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1002c080:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1002c087:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1002c08e:	50                   	push   eax
1002c08f:	8d 45 e8             	lea    eax,[ebp-0x18]
1002c092:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1002c099:	50                   	push   eax
1002c09a:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002c09d:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1002c0a4:	e8 87 df 0e 00       	call   0x1011a030
1002c0a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c0ac:	83 c4 0c             	add    esp,0xc
1002c0af:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1002c0b6:	00 00 00 
1002c0b9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c0bc:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
1002c0c3:	00 00 00 
1002c0c6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c0c9:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1002c0d0:	74 07                	je     0x1002c0d9
1002c0d2:	83 88 18 01 00 00 20 	or     DWORD PTR [eax+0x118],0x20
1002c0d9:	83 be 8c 01 00 00 01 	cmp    DWORD PTR [esi+0x18c],0x1
1002c0e0:	c7 86 80 00 00 00 b0 	mov    DWORD PTR [esi+0x80],0x1002beb0
1002c0e7:	be 02 10 
1002c0ea:	7d 0a                	jge    0x1002c0f6
1002c0ec:	c7 86 8c 01 00 00 01 	mov    DWORD PTR [esi+0x18c],0x1
1002c0f3:	00 00 00 
1002c0f6:	5e                   	pop    esi
1002c0f7:	8b e5                	mov    esp,ebp
1002c0f9:	5d                   	pop    ebp
1002c0fa:	c3                   	ret
