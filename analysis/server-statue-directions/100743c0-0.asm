
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100743c0 <.text+0x733c0>:
100743c0:	56                   	push   esi
100743c1:	8b f1                	mov    esi,ecx
100743c3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
100743c9:	83 f8 01             	cmp    eax,0x1
100743cc:	0f 84 b0 00 00 00    	je     0x10074482
100743d2:	83 f8 03             	cmp    eax,0x3
100743d5:	0f 84 a7 00 00 00    	je     0x10074482
100743db:	83 f8 04             	cmp    eax,0x4
100743de:	0f 84 9e 00 00 00    	je     0x10074482
100743e4:	83 e8 00             	sub    eax,0x0
100743e7:	74 51                	je     0x1007443a
100743e9:	83 e8 02             	sub    eax,0x2
100743ec:	0f 85 8a 00 00 00    	jne    0x1007447c
100743f2:	68 a0 a9 1b 10       	push   0x101ba9a0
100743f7:	e8 b4 0f 00 00       	call   0x100753b0
100743fc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100743ff:	6a 64                	push   0x64
10074401:	6a 00                	push   0x0
10074403:	83 ec 08             	sub    esp,0x8
10074406:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007440d:	3f 
1007440e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074415:	68 10 a9 1b 10       	push   0x101ba910
1007441a:	6a 04                	push   0x4
1007441c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074422:	e8 c9 85 08 00       	call   0x100fc9f0
10074427:	83 c4 1c             	add    esp,0x1c
1007442a:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074431:	00 00 00 
10074434:	5e                   	pop    esi
10074435:	e9 f6 fb ff ff       	jmp    0x10074030
1007443a:	68 60 a9 1b 10       	push   0x101ba960
1007443f:	e8 6c 0f 00 00       	call   0x100753b0
10074444:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074447:	6a 64                	push   0x64
10074449:	6a 00                	push   0x0
1007444b:	83 ec 08             	sub    esp,0x8
1007444e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074455:	3f 
10074456:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007445d:	68 10 a9 1b 10       	push   0x101ba910
10074462:	6a 04                	push   0x4
10074464:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007446a:	e8 81 85 08 00       	call   0x100fc9f0
1007446f:	c7 86 00 01 00 00 04 	mov    DWORD PTR [esi+0x100],0x4
10074476:	00 00 00 
10074479:	83 c4 1c             	add    esp,0x1c
1007447c:	5e                   	pop    esi
1007447d:	e9 ae fb ff ff       	jmp    0x10074030
10074482:	5e                   	pop    esi
10074483:	c3                   	ret
