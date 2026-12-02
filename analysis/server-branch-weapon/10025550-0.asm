
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025550 <.text+0x24550>:
10025550:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025555:	56                   	push   esi
10025556:	8b f1                	mov    esi,ecx
10025558:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002555c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10025563:	00 
10025564:	0f 2f c1             	comiss xmm0,xmm1
10025567:	0f 87 94 00 00 00    	ja     0x10025601
1002556d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10025574:	00 
10025575:	0f 2f c1             	comiss xmm0,xmm1
10025578:	0f 87 83 00 00 00    	ja     0x10025601
1002557e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10025585:	00 
10025586:	0f 2f c1             	comiss xmm0,xmm1
10025589:	77 76                	ja     0x10025601
1002558b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10025592:	75 6d                	jne    0x10025601
10025594:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1002559b:	75 64                	jne    0x10025601
1002559d:	68 57 02 00 00       	push   0x257
100255a2:	6a 00                	push   0x0
100255a4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100255aa:	83 c4 08             	add    esp,0x8
100255ad:	83 f8 32             	cmp    eax,0x32
100255b0:	75 4f                	jne    0x10025601
100255b2:	6a 02                	push   0x2
100255b4:	6a 00                	push   0x0
100255b6:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100255bc:	83 c4 08             	add    esp,0x8
100255bf:	83 e8 00             	sub    eax,0x0
100255c2:	74 2d                	je     0x100255f1
100255c4:	83 e8 01             	sub    eax,0x1
100255c7:	74 16                	je     0x100255df
100255c9:	83 e8 01             	sub    eax,0x1
100255cc:	75 33                	jne    0x10025601
100255ce:	50                   	push   eax
100255cf:	8b 06                	mov    eax,DWORD PTR [esi]
100255d1:	8b ce                	mov    ecx,esi
100255d3:	6a 01                	push   0x1
100255d5:	6a 0b                	push   0xb
100255d7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100255dd:	5e                   	pop    esi
100255de:	c3                   	ret
100255df:	8b 06                	mov    eax,DWORD PTR [esi]
100255e1:	8b ce                	mov    ecx,esi
100255e3:	6a 00                	push   0x0
100255e5:	6a 01                	push   0x1
100255e7:	6a 0a                	push   0xa
100255e9:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100255ef:	5e                   	pop    esi
100255f0:	c3                   	ret
100255f1:	8b 06                	mov    eax,DWORD PTR [esi]
100255f3:	8b ce                	mov    ecx,esi
100255f5:	6a 00                	push   0x0
100255f7:	6a 01                	push   0x1
100255f9:	6a 09                	push   0x9
100255fb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025601:	5e                   	pop    esi
10025602:	c3                   	ret
