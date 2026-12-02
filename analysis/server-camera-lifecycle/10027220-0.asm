
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027220 <.text+0x26220>:
10027220:	56                   	push   esi
10027221:	68 b4 b8 1a 10       	push   0x101ab8b4
10027226:	8b f1                	mov    esi,ecx
10027228:	e8 63 f7 0e 00       	call   0x10116990
1002722d:	68 64 b8 1a 10       	push   0x101ab864
10027232:	e8 59 f7 0e 00       	call   0x10116990
10027237:	68 f4 9a 1a 10       	push   0x101a9af4
1002723c:	e8 4f f7 0e 00       	call   0x10116990
10027241:	68 d8 b8 1a 10       	push   0x101ab8d8
10027246:	e8 e5 f7 0e 00       	call   0x10116a30
1002724b:	68 f8 b8 1a 10       	push   0x101ab8f8
10027250:	e8 db f7 0e 00       	call   0x10116a30
10027255:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1002725b:	83 c4 14             	add    esp,0x14
1002725e:	85 c0                	test   eax,eax
10027260:	74 09                	je     0x1002726b
10027262:	50                   	push   eax
10027263:	e8 d8 f6 0e 00       	call   0x10116940
10027268:	83 c4 04             	add    esp,0x4
1002726b:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10027271:	5e                   	pop    esi
10027272:	85 c0                	test   eax,eax
10027274:	74 07                	je     0x1002727d
10027276:	50                   	push   eax
10027277:	e8 c4 f6 0e 00       	call   0x10116940
1002727c:	59                   	pop    ecx
1002727d:	c3                   	ret
