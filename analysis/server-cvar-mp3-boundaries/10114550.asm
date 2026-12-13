
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10114550 <.text+0x113550>:
10114550:	55                   	push   ebp
10114551:	8b ec                	mov    ebp,esp
10114553:	81 ec 04 01 00 00    	sub    esp,0x104
10114559:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1011455e:	33 c5                	xor    eax,ebp
10114560:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10114563:	56                   	push   esi
10114564:	8b f1                	mov    esi,ecx
10114566:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114569:	83 b8 d4 01 00 00 00 	cmp    DWORD PTR [eax+0x1d4],0x0
10114570:	0f 84 f1 00 00 00    	je     0x10114667
10114576:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
1011457c:	25 00 00 08 00       	and    eax,0x80000
10114581:	50                   	push   eax
10114582:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10114585:	e8 16 3e f0 ff       	call   0x100183a0
1011458a:	85 c0                	test   eax,eax
1011458c:	0f 84 d5 00 00 00    	je     0x10114667
10114592:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114597:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011459a:	57                   	push   edi
1011459b:	8d be dc 00 00 00    	lea    edi,[esi+0xdc]
101145a1:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101145a7:	03 81 d4 01 00 00    	add    eax,DWORD PTR [ecx+0x1d4]
101145ad:	f7 81 a4 01 00 00 00 	test   DWORD PTR [ecx+0x1a4],0x80000
101145b4:	00 08 00 
101145b7:	74 25                	je     0x101145de
101145b9:	57                   	push   edi
101145ba:	50                   	push   eax
101145bb:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
101145c1:	68 58 41 1e 10       	push   0x101e4158
101145c6:	50                   	push   eax
101145c7:	e8 94 ab f0 ff       	call   0x1001f160
101145cc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101145cf:	83 c4 10             	add    esp,0x10
101145d2:	81 a0 a4 01 00 00 ff 	and    DWORD PTR [eax+0x1a4],0xfff7ffff
101145d9:	ff f7 ff 
101145dc:	eb 78                	jmp    0x10114656
101145de:	68 00 01 00 00       	push   0x100
101145e3:	50                   	push   eax
101145e4:	ff 15 30 30 22 10    	call   DWORD PTR ds:0x10223030
101145ea:	83 c4 04             	add    esp,0x4
101145ed:	50                   	push   eax
101145ee:	57                   	push   edi
101145ef:	e8 0c b1 05 00       	call   0x1016f700
101145f4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101145f9:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
101145fc:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
10114602:	8b 82 d8 01 00 00    	mov    eax,DWORD PTR [edx+0x1d8]
10114608:	03 c1                	add    eax,ecx
1011460a:	50                   	push   eax
1011460b:	8b 82 d4 01 00 00    	mov    eax,DWORD PTR [edx+0x1d4]
10114611:	03 c1                	add    eax,ecx
10114613:	50                   	push   eax
10114614:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1011461a:	68 58 41 1e 10       	push   0x101e4158
1011461f:	50                   	push   eax
10114620:	e8 3b ab f0 ff       	call   0x1001f160
10114625:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114628:	83 c4 1c             	add    esp,0x1c
1011462b:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x80000
10114632:	00 08 00 
10114635:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114638:	f3 0f 10 80 c0 01 00 	movss  xmm0,DWORD PTR [eax+0x1c0]
1011463f:	00 
10114640:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10114647:	72 0d                	jb     0x10114656
10114649:	8b 06                	mov    eax,DWORD PTR [esi]
1011464b:	51                   	push   ecx
1011464c:	8b ce                	mov    ecx,esi
1011464e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10114653:	ff 50 08             	call   DWORD PTR [eax+0x8]
10114656:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1011465c:	50                   	push   eax
1011465d:	ff 15 e4 2f 22 10    	call   DWORD PTR ds:0x10222fe4
10114663:	83 c4 04             	add    esp,0x4
10114666:	5f                   	pop    edi
10114667:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011466a:	33 cd                	xor    ecx,ebp
1011466c:	5e                   	pop    esi
1011466d:	e8 41 95 02 00       	call   0x1013dbb3
10114672:	8b e5                	mov    esp,ebp
10114674:	5d                   	pop    ebp
10114675:	c2 10 00             	ret    0x10
