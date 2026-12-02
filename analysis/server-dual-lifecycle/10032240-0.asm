
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032240 <.text+0x31240>:
10032240:	55                   	push   ebp
10032241:	8b ec                	mov    ebp,esp
10032243:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10032246:	48                   	dec    eax
10032247:	83 f8 14             	cmp    eax,0x14
1003224a:	0f 87 96 00 00 00    	ja     0x100322e6
10032250:	0f b6 80 14 23 03 10 	movzx  eax,BYTE PTR [eax+0x10032314]
10032257:	ff 24 85 ec 22 03 10 	jmp    DWORD PTR [eax*4+0x100322ec]
1003225e:	b8 04 00 00 00       	mov    eax,0x4
10032263:	5d                   	pop    ebp
10032264:	c3                   	ret
10032265:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
10032269:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1003226c:	74 10                	je     0x1003227e
1003226e:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
10032275:	74 10                	je     0x10032287
10032277:	b8 0a 00 00 00       	mov    eax,0xa
1003227c:	5d                   	pop    ebp
1003227d:	c3                   	ret
1003227e:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
10032285:	75 f0                	jne    0x10032277
10032287:	b8 0b 00 00 00       	mov    eax,0xb
1003228c:	5d                   	pop    ebp
1003228d:	c3                   	ret
1003228e:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
10032292:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10032295:	74 10                	je     0x100322a7
10032297:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
1003229e:	74 10                	je     0x100322b0
100322a0:	b8 0a 00 00 00       	mov    eax,0xa
100322a5:	5d                   	pop    ebp
100322a6:	c3                   	ret
100322a7:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100322ae:	75 c7                	jne    0x10032277
100322b0:	b8 0d 00 00 00       	mov    eax,0xd
100322b5:	5d                   	pop    ebp
100322b6:	c3                   	ret
100322b7:	b8 05 00 00 00       	mov    eax,0x5
100322bc:	5d                   	pop    ebp
100322bd:	c3                   	ret
100322be:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
100322c1:	6a 0d                	push   0xd
100322c3:	e8 48 e0 0a 00       	call   0x100e0310
100322c8:	85 c0                	test   eax,eax
100322ca:	74 1a                	je     0x100322e6
100322cc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100322cf:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
100322d6:	74 07                	je     0x100322df
100322d8:	b8 09 00 00 00       	mov    eax,0x9
100322dd:	5d                   	pop    ebp
100322de:	c3                   	ret
100322df:	b8 0c 00 00 00       	mov    eax,0xc
100322e4:	5d                   	pop    ebp
100322e5:	c3                   	ret
100322e6:	83 c8 ff             	or     eax,0xffffffff
100322e9:	5d                   	pop    ebp
100322ea:	c3                   	ret
