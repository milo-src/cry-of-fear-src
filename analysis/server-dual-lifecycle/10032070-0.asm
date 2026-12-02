
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032070 <.text+0x31070>:
10032070:	55                   	push   ebp
10032071:	8b ec                	mov    ebp,esp
10032073:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10032076:	48                   	dec    eax
10032077:	83 f8 14             	cmp    eax,0x14
1003207a:	0f 87 88 00 00 00    	ja     0x10032108
10032080:	0f b6 80 38 21 03 10 	movzx  eax,BYTE PTR [eax+0x10032138]
10032087:	ff 24 85 10 21 03 10 	jmp    DWORD PTR [eax*4+0x10032110]
1003208e:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
10032092:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10032095:	74 10                	je     0x100320a7
10032097:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
1003209e:	74 39                	je     0x100320d9
100320a0:	b8 0e 00 00 00       	mov    eax,0xe
100320a5:	5d                   	pop    ebp
100320a6:	c3                   	ret
100320a7:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100320ae:	eb ee                	jmp    0x1003209e
100320b0:	b8 06 00 00 00       	mov    eax,0x6
100320b5:	5d                   	pop    ebp
100320b6:	c3                   	ret
100320b7:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
100320bb:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100320be:	74 10                	je     0x100320d0
100320c0:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
100320c7:	74 10                	je     0x100320d9
100320c9:	b8 0c 00 00 00       	mov    eax,0xc
100320ce:	5d                   	pop    ebp
100320cf:	c3                   	ret
100320d0:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100320d7:	75 f0                	jne    0x100320c9
100320d9:	b8 0f 00 00 00       	mov    eax,0xf
100320de:	5d                   	pop    ebp
100320df:	c3                   	ret
100320e0:	b8 07 00 00 00       	mov    eax,0x7
100320e5:	5d                   	pop    ebp
100320e6:	c3                   	ret
100320e7:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
100320ea:	6a 0d                	push   0xd
100320ec:	e8 1f e2 0a 00       	call   0x100e0310
100320f1:	85 c0                	test   eax,eax
100320f3:	74 13                	je     0x10032108
100320f5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100320f8:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
100320ff:	74 9f                	je     0x100320a0
10032101:	b8 0b 00 00 00       	mov    eax,0xb
10032106:	5d                   	pop    ebp
10032107:	c3                   	ret
10032108:	83 c8 ff             	or     eax,0xffffffff
1003210b:	5d                   	pop    ebp
1003210c:	c3                   	ret
