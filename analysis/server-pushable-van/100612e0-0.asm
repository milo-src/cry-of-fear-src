
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100612e0 <.text+0x602e0>:
100612e0:	53                   	push   ebx
100612e1:	56                   	push   esi
100612e2:	57                   	push   edi
100612e3:	8b f9                	mov    edi,ecx
100612e5:	8b 07                	mov    eax,DWORD PTR [edi]
100612e7:	ff 50 30             	call   DWORD PTR [eax+0x30]
100612ea:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100612ed:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
100612f3:	85 d2                	test   edx,edx
100612f5:	74 20                	je     0x10061317
100612f7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100612fc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10061302:	03 c2                	add    eax,edx
10061304:	50                   	push   eax
10061305:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1006130b:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10061311:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10061314:	83 c4 08             	add    esp,0x8
10061317:	8d 41 08             	lea    eax,[ecx+0x8]
1006131a:	50                   	push   eax
1006131b:	57                   	push   edi
1006131c:	e8 bf 8c 0b 00       	call   0x10119fe0
10061321:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10061324:	83 c4 08             	add    esp,0x8
10061327:	8b cf                	mov    ecx,edi
10061329:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
10061330:	00 00 00 
10061333:	e8 a8 6d fb ff       	call   0x100180e0
10061338:	8b 07                	mov    eax,DWORD PTR [edi]
1006133a:	51                   	push   ecx
1006133b:	8b cf                	mov    ecx,edi
1006133d:	c7 87 80 00 00 00 60 	mov    DWORD PTR [edi+0x80],0x10061860
10061344:	18 06 10 
10061347:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006134e:	ff 50 08             	call   DWORD PTR [eax+0x8]
10061351:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
10061354:	c7 47 78 f0 13 06 10 	mov    DWORD PTR [edi+0x78],0x100613f0
1006135b:	f3 0f 10 83 dc 00 00 	movss  xmm0,DWORD PTR [ebx+0xdc]
10061362:	00 
10061363:	0f 2f 83 e0 00 00 00 	comiss xmm0,DWORD PTR [ebx+0xe0]
1006136a:	76 41                	jbe    0x100613ad
1006136c:	66 c7 87 00 01 00 00 	mov    WORD PTR [edi+0x100],0x1
10061373:	01 00 
10061375:	f3 0f 2c 83 dc 00 00 	cvttss2si eax,DWORD PTR [ebx+0xdc]
1006137c:	00 
1006137d:	f3 0f 2c b3 e8 00 00 	cvttss2si esi,DWORD PTR [ebx+0xe8]
10061384:	00 
10061385:	99                   	cdq
10061386:	8b c8                	mov    ecx,eax
10061388:	33 ca                	xor    ecx,edx
1006138a:	2b ca                	sub    ecx,edx
1006138c:	8b c6                	mov    eax,esi
1006138e:	99                   	cdq
1006138f:	33 c2                	xor    eax,edx
10061391:	2b c2                	sub    eax,edx
10061393:	03 c8                	add    ecx,eax
10061395:	89 8f 04 01 00 00    	mov    DWORD PTR [edi+0x104],ecx
1006139b:	f3 0f 2c 83 ec 00 00 	cvttss2si eax,DWORD PTR [ebx+0xec]
100613a2:	00 
100613a3:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
100613a9:	5f                   	pop    edi
100613aa:	5e                   	pop    esi
100613ab:	5b                   	pop    ebx
100613ac:	c3                   	ret
100613ad:	66 c7 87 00 01 00 00 	mov    WORD PTR [edi+0x100],0x100
100613b4:	00 01 
100613b6:	f3 0f 2c 83 e0 00 00 	cvttss2si eax,DWORD PTR [ebx+0xe0]
100613bd:	00 
100613be:	f3 0f 2c b3 ec 00 00 	cvttss2si esi,DWORD PTR [ebx+0xec]
100613c5:	00 
100613c6:	99                   	cdq
100613c7:	8b c8                	mov    ecx,eax
100613c9:	33 ca                	xor    ecx,edx
100613cb:	2b ca                	sub    ecx,edx
100613cd:	8b c6                	mov    eax,esi
100613cf:	99                   	cdq
100613d0:	33 c2                	xor    eax,edx
100613d2:	2b c2                	sub    eax,edx
100613d4:	03 c8                	add    ecx,eax
100613d6:	89 8f 04 01 00 00    	mov    DWORD PTR [edi+0x104],ecx
100613dc:	f3 0f 2c 83 e8 00 00 	cvttss2si eax,DWORD PTR [ebx+0xe8]
100613e3:	00 
100613e4:	89 87 08 01 00 00    	mov    DWORD PTR [edi+0x108],eax
100613ea:	5f                   	pop    edi
100613eb:	5e                   	pop    esi
100613ec:	5b                   	pop    ebx
100613ed:	c3                   	ret
