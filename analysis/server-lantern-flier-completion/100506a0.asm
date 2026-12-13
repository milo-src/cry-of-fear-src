
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100506a0 <.text+0x4f6a0>:
100506a0:	56                   	push   esi
100506a1:	68 28 de 1a 10       	push   0x101ade28
100506a6:	8b f1                	mov    esi,ecx
100506a8:	e8 e3 62 0c 00       	call   0x10116990
100506ad:	68 0c 22 1b 10       	push   0x101b220c
100506b2:	e8 d9 62 0c 00       	call   0x10116990
100506b7:	68 f4 9a 1a 10       	push   0x101a9af4
100506bc:	e8 cf 62 0c 00       	call   0x10116990
100506c1:	68 3c b5 1a 10       	push   0x101ab53c
100506c6:	e8 65 63 0c 00       	call   0x10116a30
100506cb:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
100506d1:	83 c4 10             	add    esp,0x10
100506d4:	85 c0                	test   eax,eax
100506d6:	74 09                	je     0x100506e1
100506d8:	50                   	push   eax
100506d9:	e8 62 62 0c 00       	call   0x10116940
100506de:	83 c4 04             	add    esp,0x4
100506e1:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
100506e7:	5e                   	pop    esi
100506e8:	85 c0                	test   eax,eax
100506ea:	74 07                	je     0x100506f3
100506ec:	50                   	push   eax
100506ed:	e8 4e 62 0c 00       	call   0x10116940
100506f2:	59                   	pop    ecx
100506f3:	c3                   	ret
