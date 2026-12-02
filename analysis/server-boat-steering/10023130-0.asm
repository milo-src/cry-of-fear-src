
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023130 <.text+0x22130>:
10023130:	55                   	push   ebp
10023131:	8b ec                	mov    ebp,esp
10023133:	56                   	push   esi
10023134:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10023137:	8b f1                	mov    esi,ecx
10023139:	e8 72 b8 fe ff       	call   0x1000e9b0
1002313e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023141:	83 f8 ff             	cmp    eax,0xffffffff
10023144:	7e 30                	jle    0x10023176
10023146:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1002314c:	75 09                	jne    0x10023157
1002314e:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10023155:	75 0d                	jne    0x10023164
10023157:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1002315e:	00 00 00 
10023161:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023164:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1002316a:	8b ce                	mov    ecx,esi
1002316c:	e8 6f b8 fe ff       	call   0x1000e9e0
10023171:	5e                   	pop    esi
10023172:	5d                   	pop    ebp
10023173:	c2 04 00             	ret    0x4
10023176:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002317b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002317e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10023184:	03 01                	add    eax,DWORD PTR [ecx]
10023186:	50                   	push   eax
10023187:	68 8c 98 1a 10       	push   0x101a988c
1002318c:	6a 02                	push   0x2
1002318e:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10023194:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023197:	83 c4 10             	add    esp,0x10
1002319a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100231a1:	00 00 00 
100231a4:	5e                   	pop    esi
100231a5:	5d                   	pop    ebp
100231a6:	c2 04 00             	ret    0x4
