
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100692d0 <.text+0x682d0>:
100692d0:	55                   	push   ebp
100692d1:	8b ec                	mov    ebp,esp
100692d3:	83 ec 0c             	sub    esp,0xc
100692d6:	b9 f8 e5 1b 10       	mov    ecx,0x101be5f8
100692db:	56                   	push   esi
100692dc:	e8 8f a9 fe ff       	call   0x10053c70
100692e1:	85 c0                	test   eax,eax
100692e3:	0f 84 de 00 00 00    	je     0x100693c7
100692e9:	8d 45 fc             	lea    eax,[ebp-0x4]
100692ec:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100692f3:	50                   	push   eax
100692f4:	6a 05                	push   0x5
100692f6:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100692f9:	ff 15 44 27 1b 10    	call   DWORD PTR ds:0x101b2744
100692ff:	8b f0                	mov    esi,eax
10069301:	83 c4 0c             	add    esp,0xc
10069304:	85 f6                	test   esi,esi
10069306:	0f 84 bb 00 00 00    	je     0x100693c7
1006930c:	80 7e 02 02          	cmp    BYTE PTR [esi+0x2],0x2
10069310:	53                   	push   ebx
10069311:	57                   	push   edi
10069312:	0f 85 9c 00 00 00    	jne    0x100693b4
10069318:	80 7e 10 18          	cmp    BYTE PTR [esi+0x10],0x18
1006931c:	0f 85 92 00 00 00    	jne    0x100693b4
10069322:	8d 45 f8             	lea    eax,[ebp-0x8]
10069325:	50                   	push   eax
10069326:	68 33 0d 00 00       	push   0xd33
1006932b:	ff 15 b8 e6 1b 10    	call   DWORD PTR ds:0x101be6b8
10069331:	0f b7 56 0c          	movzx  edx,WORD PTR [esi+0xc]
10069335:	8b 7d f8             	mov    edi,DWORD PTR [ebp-0x8]
10069338:	8b c2                	mov    eax,edx
1006933a:	3b c7                	cmp    eax,edi
1006933c:	7f 76                	jg     0x100693b4
1006933e:	0f b7 4e 0e          	movzx  ecx,WORD PTR [esi+0xe]
10069342:	3b cf                	cmp    ecx,edi
10069344:	7f 6e                	jg     0x100693b4
10069346:	c7 45 f4 80 00 00 00 	mov    DWORD PTR [ebp-0xc],0x80
1006934d:	bb 00 01 00 00       	mov    ebx,0x100
10069352:	bf 00 02 00 00       	mov    edi,0x200
10069357:	b8 00 04 00 00       	mov    eax,0x400
1006935c:	83 fa 10             	cmp    edx,0x10
1006935f:	74 1f                	je     0x10069380
10069361:	83 fa 20             	cmp    edx,0x20
10069364:	74 1a                	je     0x10069380
10069366:	83 fa 40             	cmp    edx,0x40
10069369:	74 15                	je     0x10069380
1006936b:	66 3b 55 f4          	cmp    dx,WORD PTR [ebp-0xc]
1006936f:	74 0f                	je     0x10069380
10069371:	66 3b d3             	cmp    dx,bx
10069374:	74 0a                	je     0x10069380
10069376:	66 3b d7             	cmp    dx,di
10069379:	74 05                	je     0x10069380
1006937b:	66 3b d0             	cmp    dx,ax
1006937e:	75 34                	jne    0x100693b4
10069380:	83 f9 10             	cmp    ecx,0x10
10069383:	74 23                	je     0x100693a8
10069385:	83 f9 20             	cmp    ecx,0x20
10069388:	74 1e                	je     0x100693a8
1006938a:	83 f9 40             	cmp    ecx,0x40
1006938d:	74 19                	je     0x100693a8
1006938f:	ba 80 00 00 00       	mov    edx,0x80
10069394:	66 3b ca             	cmp    cx,dx
10069397:	74 0f                	je     0x100693a8
10069399:	66 3b cb             	cmp    cx,bx
1006939c:	74 0a                	je     0x100693a8
1006939e:	66 3b cf             	cmp    cx,di
100693a1:	74 05                	je     0x100693a8
100693a3:	66 3b c8             	cmp    cx,ax
100693a6:	75 0c                	jne    0x100693b4
100693a8:	5f                   	pop    edi
100693a9:	5b                   	pop    ebx
100693aa:	b8 01 00 00 00       	mov    eax,0x1
100693af:	5e                   	pop    esi
100693b0:	8b e5                	mov    esp,ebp
100693b2:	5d                   	pop    ebp
100693b3:	c3                   	ret
100693b4:	56                   	push   esi
100693b5:	ff 15 4c 27 1b 10    	call   DWORD PTR ds:0x101b274c
100693bb:	83 c4 04             	add    esp,0x4
100693be:	33 c0                	xor    eax,eax
100693c0:	5f                   	pop    edi
100693c1:	5b                   	pop    ebx
100693c2:	5e                   	pop    esi
100693c3:	8b e5                	mov    esp,ebp
100693c5:	5d                   	pop    ebp
100693c6:	c3                   	ret
100693c7:	33 c0                	xor    eax,eax
100693c9:	5e                   	pop    esi
100693ca:	8b e5                	mov    esp,ebp
100693cc:	5d                   	pop    ebp
100693cd:	c3                   	ret
