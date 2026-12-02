
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006fa50 <.text+0x6ea50>:
1006fa50:	55                   	push   ebp
1006fa51:	8b ec                	mov    ebp,esp
1006fa53:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1006fa56:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1006fa59:	e8 f2 0d 01 00       	call   0x10080850
1006fa5e:	83 c4 08             	add    esp,0x8
1006fa61:	e8 aa 0f 01 00       	call   0x10080a10
1006fa66:	85 c0                	test   eax,eax
1006fa68:	7f 11                	jg     0x1006fa7b
1006fa6a:	c7 05 bc 2b 54 10 00 	mov    DWORD PTR ds:0x10542bbc,0x0
1006fa71:	00 00 00 
1006fa74:	b8 01 00 00 00       	mov    eax,0x1
1006fa79:	5d                   	pop    ebp
1006fa7a:	c3                   	ret
1006fa7b:	50                   	push   eax
1006fa7c:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
1006fa82:	a3 bc 2b 54 10       	mov    ds:0x10542bbc,eax
1006fa87:	83 c4 04             	add    esp,0x4
1006fa8a:	b8 01 00 00 00       	mov    eax,0x1
1006fa8f:	5d                   	pop    ebp
1006fa90:	c3                   	ret
