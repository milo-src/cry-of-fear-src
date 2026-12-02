
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10053750 <.text+0x52750>:
10053750:	55                   	push   ebp
10053751:	8b ec                	mov    ebp,esp
10053753:	56                   	push   esi
10053754:	ff 15 d4 57 54 10    	call   DWORD PTR ds:0x105457d4
1005375a:	8b f0                	mov    esi,eax
1005375c:	ff 15 c8 57 54 10    	call   DWORD PTR ds:0x105457c8
10053762:	3b c6                	cmp    eax,esi
10053764:	5e                   	pop    esi
10053765:	74 17                	je     0x1005377e
10053767:	ff 15 c8 57 54 10    	call   DWORD PTR ds:0x105457c8
1005376d:	81 b8 04 03 00 00 a1 	cmp    DWORD PTR [eax+0x304],0xa1
10053774:	00 00 00 
10053777:	74 05                	je     0x1005377e
10053779:	e8 d2 c7 00 00       	call   0x1005ff50
1005377e:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10053781:	b9 40 a5 1b 10       	mov    ecx,0x101ba540
10053786:	e8 55 97 03 00       	call   0x1008cee0
1005378b:	5d                   	pop    ebp
1005378c:	c3                   	ret
